import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/media_file.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../models/incident.dart';
import '../models/planning.dart';
import '../services/odoo_service_clean.dart';
import '../database/database.dart';
import '../models/reservation.dart';
import '../services/sync_service.dart';
import 'package:drift/drift.dart';
// Drift helpers not needed directly here after refactor
// LocationService import removed from provider since it was unused here.

class AppProvider extends ChangeNotifier {
  final OdooService _odooService = OdooService();
  final Connectivity _connectivity = Connectivity();

  Voyage? _selectedVoyage; // C'est ici que le voyage complet sera stocké

  // Ce "getter" permet à l'interface (UI) de lire le voyage sans le modifier
  Voyage? get selectedVoyage => _selectedVoyage;

  // État de l'application
  bool _isAuthenticated =
      false; // Sera mis à true après vérification de la session
  bool _isLoading = false;
  bool _isConnected = false;
  String? _lastError;

  // Données utilisateur
  Map<String, dynamic> _user = {
    'id': 1,
    'name': 'Jean Dupont',
    'email': 'jean.dupont@sorepco.com',
    'phone': '+237 6XX XXX XXX',
    'vehicle_id': 1, // ID du véhicule par défaut du chauffeur
  };

  // Données de l'application
  List<Voyage> _voyages = [];
  List<Reservation> _reservations = []; // Réservations (plannings simples)
  List<Depense> _expenses = [];
  List<Incident> _incidents = [];
  Voyage? _currentVoyage;
  DateTime? _lastSyncAt; // Horodatage de la dernière synchronisation réussie
  // Metrics tableau de bord
  int _expiredDocCount = 0;
  int _expiringDocCount = 0;
  int _pendingSyncCount = 0;

  // File d'attente hors ligne
  List<Map<String, dynamic>> _offlineQueue = [];
  List<Planning> _plannings = [];

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  @Deprecated('Utiliser isOnline à la place, qui vérifie aussi la session Odoo')
  bool get isConnected => _isConnected;
  bool get isOnline => _isConnected;
  String? get lastError => _lastError;
  String? get errorMessage => _lastError;
  Map<String, dynamic> get user => _user;

  /// Username affiché dans l'UI. Priorité: nom complet Odoo, ensuite fallback local, puis username brut.
  String get displayUsername =>
      _odooService.fullName ??
      _user['name']?.toString() ??
      _odooService.username ??
      'Utilisateur';

  /// Expose OdooService for advanced operations (read-only preferred usage)
  OdooService get odooService => _odooService;
  List<Voyage> get voyages => _voyages;
  List<Reservation> get reservations => _reservations;
  List<Depense> get expenses => _expenses;
  List<Incident> get incidents => _incidents;
  Voyage? get currentVoyage => _currentVoyage;
  List<Map<String, dynamic>> get offlineQueue => _offlineQueue;
  List<Planning> get plannings => _plannings;
  DateTime? get lastSyncAt => _lastSyncAt;
  int get expiredDocCount => _expiredDocCount;
  int get expiringDocCount => _expiringDocCount;
  int get pendingSyncCount => _pendingSyncCount;

  // Expose sync metadata for UI (freshness badges, sorting, etc.)
  int? get currentVoyageServerId => _currentVoyage?.serverId;
  DateTime? get currentVoyageWriteDate => _currentVoyage?.writeDate;
  DateTime? get latestVoyageWriteDate => _voyages
      .map((v) => v.writeDate)
      .whereType<DateTime>()
      .fold<DateTime?>(
        null,
        (max, d) => max == null || d.isAfter(max) ? d : max,
      );
  List<Voyage> get voyagesByFreshness {
    final list = List<Voyage>.from(_voyages);
    list.sort((a, b) {
      final aw = a.writeDate;
      final bw = b.writeDate;
      if (aw == null && bw == null) return 0;
      if (aw == null) return 1;
      if (bw == null) return -1;
      return bw.compareTo(aw);
    });
    return list;
  }

  // Dans charger les details cargaison

  Future<void> chargerDetailsCargaison(int voyageId) async {
    _isLoading = true;
    notifyListeners(); // On affiche le loader sur l'écran

    try {
      // 1. On s'assure d'avoir les infos de base du voyage
      // (Si tu ne l'as pas déjà dans ton _selectedVoyage)
      final voyageBase = await _odooService.getVoyageDetails(voyageId);


      if (voyageBase != null && voyageBase.cargaison.id > 0) {
        // 2. L'APPEL CLÉ : On utilise la nouvelle méthode qu'on a créée dans OdooServices
        // Celle qui récupère les familles, les quantités et les types.
        Cargaison? cargaisonComplete = await _odooService.getCargaisonDetails(
            voyageBase.cargaison.id
        );

        if (cargaisonComplete != null) {
          // 3. MISE À JOUR : On remplace la cargaison vide par la complète
          // On utilise copyWith pour ne pas perdre les autres infos du voyage
          _selectedVoyage = voyageBase.copyWith(cargaison: cargaisonComplete);
        }


      }
    } catch (e) {
      _lastError = "Erreur lors du chargement de la cargaison: $e";
      debugPrint(_lastError);
    } finally {
      _isLoading = false;
      notifyListeners(); // On dit à l'UI : "C'est bon, redessine-toi avec les produits !"
    }
  }

  Future<void> chargerVoyageComplet(int voyageId) async {
    print("🚀 [DEBUG] Démarrage du chargement complet pour le voyage: $voyageId");
    _isLoading = true;
    notifyListeners();

    try {
      final voyageBase = await _odooService.getVoyageById(voyageId);
      if (voyageBase != null) {
        print("📦 [DEBUG] Voyage trouvé, cargaison ID: ${voyageBase.cargaison.id}");

        if (voyageBase.cargaison.id > 0) {
          final cargaisonDetailed = await _odooService.getCargaisonDetails(voyageBase.cargaison.id);

          if (cargaisonDetailed != null) {
            print("✅ [DEBUG] Produits récupérés: ${cargaisonDetailed.produits.length}");
            _selectedVoyage = voyageBase.copyWith(cargaison: cargaisonDetailed);
          } else {
            print("❌ [DEBUG] La méthode getCargaisonDetails a renvoyé NULL");
          }
        }
      }
    } catch (e) {
      print("⚠️ [DEBUG] Erreur: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Retourne l'ID du chauffeur (utilisateur) si disponible
  int? get driverId => _odooService.userId ?? _user['id'];

  AppProvider() {
    _initializeApp();
    _setupConnectivityAndSyncListeners();
  }

  // Constructeur de test: n'initialise pas la connectivité ni le chargement automatique.
  AppProvider.test({
    List<Reservation>? initialReservations,
    List<Voyage>? initialVoyages,
  }) {
    if (initialReservations != null) {
      _reservations = initialReservations;
    }
    if (initialVoyages != null) {
      _voyages = initialVoyages;
    }
  }

  /// Méthode utilitaire pour injecter des réservations en test sans déclencher réseau.
  @visibleForTesting
  void setTestReservations(List<Reservation> items) {
    _reservations = items;
    notifyListeners();
  }

  // Subscriptions
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  StreamSubscription<SyncEvent>? _syncEventSubscription;

  void _setupConnectivityAndSyncListeners() {
    // Listen to connectivity changes and trigger sync when back online
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      result,
    ) async {
      final wasConnected = _isConnected;
      _isConnected = result != ConnectivityResult.none;

      if (_isConnected) {
        // On vient de se reconnecter, vérifier la session Odoo (avec reconnexion auto)
        final sessionOk = await _odooService.checkSession(autoReconnect: true);
        if (sessionOk) {
          _isAuthenticated = true;
          if (!wasConnected) {
            // Si on vient juste de regagner la connexion, lancer une synchro automatique
            // La synchronisation va envoyer toutes les données créées en offline
            debugPrint(
              '🔄 [CONNECTIVITY] Reconnexion détectée, synchronisation automatique...',
            );
            try {
              // Utiliser unawaited pour ne pas bloquer l'UI
              unawaited(SyncService().performFullSync());
            } catch (e) {
              debugPrint(
                '❌ [CONNECTIVITY] Erreur lors de la synchronisation automatique: $e',
              );
              _setError(e.toString());
            }
          }
        } else {
          _isAuthenticated = false;
        }
      } else {
        // Pas de connexion internet
        _isAuthenticated = false;
        debugPrint('📵 [CONNECTIVITY] Connexion perdue, mode hors ligne');
      }
      notifyListeners();
    });

    // Listen to sync events to reflect sync status in provider
    _syncEventSubscription = SyncService().syncEventStream.listen((event) {
      if (event.type == SyncEventType.started) {
        _isConnected = true; // sync started implies online
        notifyListeners();
      } else if (event.type == SyncEventType.failed) {
        // Si la synchro échoue, on peut supposer un problème de connexion ou de session
        _checkOnlineStatus();
      } else if (event.type == SyncEventType.completed) {
        _isConnected = true;
        _isAuthenticated = true;
        _lastSyncAt = DateTime.now();
        // Recharger les données locales impactées par la sync incrémentale.
        // On ne bloque pas le flux d'événements (unawaited) pour éviter les retards UI.
        // Les listeners seront notifiés à la fin de chaque chargement.
        unawaited(loadReservations());
        unawaited(
          _loadVoyages(),
        ); // Rafraîchir la liste des voyages depuis Odoo après sync.
        unawaited(refreshDashboardMetrics());
        unawaited(_loadPlannings());
        unawaited(_loadIncidents()); // Rafraîchir les incidents après sync
        // Dump rapide des stats DB après sync pour debug
        unawaited(() async {
          try {
            final stats = await SyncService().database.getDatabaseStatistics();
            debugPrint('📊 [SYNC COMPLETED] DB stats: $stats');
          } catch (e) {
            debugPrint('⚠️ Stats DB indisponibles: $e');
          }
        }());
        notifyListeners();
      }
    });
  }

  // Cancel subscriptions when provider is disposed
  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    _syncEventSubscription?.cancel();
    super.dispose();
  }

  // Méthodes publiques pour recharger les données
  Future<void> loadVoyages() async {
    await _loadVoyages();
  }

  Future<void> loadPlannings() async {
    await _loadPlannings();
  }

  Future<void> loadReservations() async {
    try {
      final db = SyncService().database;
      final rows = await db.select(db.reservations).get();
      _reservations = rows
          .map(
            (r) => Reservation(
              id: r.id,
              name: r.name,
              status: r.status.isEmpty ? null : r.status,
              localUuid: r.localUuid,
              serverId: r.serverId,
              writeDate: r.writeDate,
              notes: r.notes,
              notesPlanification: r.notesPlanification,
              active: r.active,
              synchronise: r.synchronise,
              voyageId: r.voyageId ?? 0,
            ),
          )
          .toList();
      debugPrint('📥 [DB LOAD] Réservations chargées: ${_reservations.length}');
      // Unification: construire la vue "plannings" à partir des réservations (même dataset)
      _plannings = rows.map(_mapPlanningFromReservationRow).toList()
        ..sort((a, b) => a.dateDebut.compareTo(b.dateDebut));
      debugPrint(
        '📦 [UNIFIED] Plannings dérivés des réservations: ${_plannings.length}',
      );
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Erreur chargement réservations locales: $e');
    }
  }

  // Initialisation de l'application
  Future<void> _initializeApp() async {
    debugPrint('🚀 [initializeApp] Début de l\'initialisation...');
    _setLoading(true);
    notifyListeners(); // Notifier immédiatement pour le SplashScreen

    try {
      // Vérifier le statut de connectivité initial et la session
      // Cette méthode restaure la session et vérifie sa validité
      debugPrint('🔄 [initializeApp] Vérification du statut en ligne...');
      await _checkOnlineStatus();

      // Notifier les listeners pour que le SplashScreen puisse réagir
      debugPrint(
        '📢 [initializeApp] Statut vérifié: isAuthenticated=$_isAuthenticated, isConnected=$_isConnected',
      );
      notifyListeners();

      // Charger les données locales si une session existe (même hors ligne)
      // Cela permet d'afficher les données en mode hors ligne
      final hasLocalSession =
          _odooService.sessionId != null && _odooService.userId != null;
      if (_isAuthenticated || hasLocalSession) {
        debugPrint(
          '📥 [initializeApp] Chargement des données (locale: $hasLocalSession, authentifié: $_isAuthenticated)...',
        );
        await _loadVoyages();
        await _loadExpenses();
        await _loadIncidents();
        await loadReservations(); // Ajout pour précharger le planning simple
        await _loadPlannings(); // Ajout pour précharger les plannings complexes
        debugPrint('✅ [initializeApp] Données chargées');
      } else {
        debugPrint(
          '⚠️ [initializeApp] Pas de session locale, pas de chargement de données',
        );
      }

      // Démarrer le suivi GPS
      // await _locationService.startTracking();

      debugPrint('✅ [initializeApp] Initialisation terminée');
      _setLoading(false);
      notifyListeners(); // Notifier une dernière fois pour le SplashScreen
    } catch (e, stackTrace) {
      debugPrint('❌ [initializeApp] Erreur lors de l\'initialisation: $e');
      debugPrint('Stack trace: $stackTrace');
      _setError(e.toString());
      _setLoading(false);
      notifyListeners();
    }
  }

  /// Vérifie la connectivité internet ET la validité de la session Odoo
  Future<void> _checkOnlineStatus() async {
    try {
      debugPrint('🔄 [checkOnlineStatus] Début de la vérification...');

      // D'abord, essayer de restaurer la session même sans internet
      // (pour permettre l'accès aux données locales)
      debugPrint(
        '🔄 [checkOnlineStatus] Tentative de restauration de session (hors ligne d\'abord)...',
      );
      try {
        await _odooService.restoreSession().timeout(
          Duration(seconds: 3),
          onTimeout: () {
            debugPrint(
              '⚠️ [checkOnlineStatus] Timeout restauration session (hors ligne)',
            );
          },
        );
      } catch (e) {
        debugPrint(
          '⚠️ [checkOnlineStatus] Erreur restauration session (hors ligne): $e',
        );
      }

      // Si une session existe, on considère l'utilisateur comme authentifié pour l'instant
      // (même si on n'a pas encore vérifié avec le serveur)
      if (_odooService.sessionId != null && _odooService.userId != null) {
        debugPrint(
          '✅ [checkOnlineStatus] Session trouvée localement, authentification temporaire',
        );
        _isAuthenticated = true; // Temporaire, sera vérifié après
      }

      final connectivityResult = await _connectivity
          .checkConnectivity()
          .timeout(
            Duration(seconds: 5),
            onTimeout: () {
              debugPrint(
                '⚠️ [checkOnlineStatus] Timeout vérification connectivité',
              );
              return ConnectivityResult.none;
            },
          );

      if (connectivityResult == ConnectivityResult.none) {
        _isConnected = false;
        // En mode hors ligne, on garde l'authentification si une session existe
        // (pour permettre l'accès aux données locales)
        if (_odooService.sessionId == null || _odooService.userId == null) {
          _isAuthenticated = false;
          debugPrint(
            '📴 [checkOnlineStatus] Pas de connexion et pas de session locale',
          );
        } else {
          _isAuthenticated = true; // Forcer l'authentification pour accès local
          debugPrint(
            '📴 [checkOnlineStatus] Pas de connexion mais session locale trouvée - authentification activée pour accès local',
          );
        }
      } else {
        _isConnected = true;
        // Si on a internet, vérifier la session (avec reconnexion auto)
        debugPrint(
          '🔄 [checkOnlineStatus] Connexion internet disponible, vérification de la session...',
        );

        try {
          // Vérifier si une session a été restaurée
          if (_odooService.sessionId != null) {
            debugPrint(
              '🔄 [checkOnlineStatus] Session restaurée, vérification...',
            );
            final sessionOk = await _odooService
                .checkSession(autoReconnect: true)
                .timeout(
                  Duration(
                    seconds: 10,
                  ), // Augmenter le timeout pour la reconnexion
                  onTimeout: () {
                    debugPrint(
                      '⚠️ [checkOnlineStatus] Timeout vérification session',
                    );
                    return false;
                  },
                );
            _isAuthenticated = sessionOk;

            if (sessionOk) {
              debugPrint(
                '✅ [checkOnlineStatus] Session valide ou reconnexion réussie',
              );
            } else {
              debugPrint(
                '⚠️ [checkOnlineStatus] Session invalide et reconnexion impossible',
              );
              // Même si la vérification échoue, garder l'authentification si une session locale existe
              // (pour permettre l'accès aux données locales)
              if (_odooService.sessionId != null &&
                  _odooService.userId != null) {
                debugPrint(
                  '⚠️ [checkOnlineStatus] Session locale conservée pour accès hors ligne',
                );
                _isAuthenticated = true;
              }
            }
          } else {
            debugPrint('⚠️ [checkOnlineStatus] Aucune session à restaurer');
            _isAuthenticated = false;
          }
        } catch (e) {
          debugPrint(
            '❌ [checkOnlineStatus] Erreur lors de la vérification: $e',
          );
          // En cas d'erreur, garder l'authentification si une session locale existe
          if (_odooService.sessionId != null) {
            debugPrint(
              '⚠️ [checkOnlineStatus] Erreur mais session locale conservée',
            );
            _isAuthenticated =
                true; // Garder l'authentification pour accès local
          } else {
            _isAuthenticated = false;
          }
        }
      }
    } catch (e) {
      debugPrint('❌ [checkOnlineStatus] Erreur globale: $e');
      _isConnected = false;
      // En cas d'erreur globale, garder l'authentification si une session locale existe
      if (_odooService.sessionId != null) {
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
      }
    } finally {
      debugPrint(
        '✅ [checkOnlineStatus] Vérification terminée: isAuthenticated=$_isAuthenticated, sessionId=${_odooService.sessionId != null ? "présent" : "absent"}',
      );
      notifyListeners();
    }
  }

  // Chargement des voyages
  Future<void> _loadVoyages() async {
    try {
      // Charger depuis la base locale (source de vérité après sync)
      final db = SyncService().database;
      final q = db.select(db.voyages);
      final did = driverId;
      List<VoyageData> rows = [];

      // Essayer d'abord avec le filtre chauffeurId (userId)
      if (did != null) {
        final qFiltered = db.select(db.voyages)
          ..where((tbl) => tbl.chauffeurId.equals(did));
        rows = await qFiltered.get();
        debugPrint(
          '🔍 [loadVoyages] Recherche avec chauffeurId (userId)=$did: ${rows.length} voyage(s) trouvé(s)',
        );
      }

      // Si aucun résultat, essayer avec le partnerId (dans Odoo, chauffeur_id est souvent le partner_id)
      // Utiliser le partnerId stocké localement dans OdooService (pas besoin de connexion)
      if (rows.isEmpty) {
        final partnerId = _odooService.partnerId;
        if (partnerId != null && partnerId != did) {
          final qPartner = db.select(db.voyages)
            ..where((tbl) => tbl.chauffeurId.equals(partnerId));
          rows = await qPartner.get();
          debugPrint(
            '🔍 [loadVoyages] Recherche avec chauffeurId (partnerId)=$partnerId: ${rows.length} voyage(s) trouvé(s)',
          );
        }
      }

      // Si toujours aucun résultat, essayer sans filtre (pour debug et fallback hors ligne)
      if (rows.isEmpty) {
        rows = await q.get();
        debugPrint(
          '🔍 [loadVoyages] Recherche sans filtre: ${rows.length} voyage(s) trouvé(s) dans la DB',
        );
        // Si on trouve des voyages sans filtre, peut-être que le chauffeurId ne correspond pas
        if (rows.isNotEmpty) {
          debugPrint(
            '⚠️ [loadVoyages] Voyages trouvés mais chauffeurId ne correspond pas. Exemples de chauffeurId: ${rows.take(3).map((r) => r.chauffeurId).join(', ')}',
          );
          // En mode hors ligne, utiliser tous les voyages trouvés
          if (!_isConnected) {
            debugPrint(
              '📴 [loadVoyages] Mode hors ligne: utilisation de tous les voyages trouvés',
            );
          }
        }
      }
      if (rows.isNotEmpty) {
        // Récupérer les véhicules associés pour enrichir les objets
        final vehicleIds = rows.map((r) => r.vehicleId).toSet().toList();
        final vehicleRows = await (db.select(
          db.vehicles,
        )..where((tbl) => tbl.id.isIn(vehicleIds))).get();
        final vehicleMap = {for (final v in vehicleRows) v.id: v};
        _voyages =
            rows
                .map((r) => _mapVoyageRowToModel(r, vehicleMap[r.vehicleId]))
                .toList()
              ..sort(
                (a, b) => a.dateDepartPrevue.compareTo(b.dateDepartPrevue),
              );
      } else if (_isAuthenticated && _isConnected) {
        // Fallback bootstrap: si aucune donnée locale ET en ligne, récupérer une première snapshot depuis Odoo
        // Ne pas essayer d'appeler Odoo si on est hors ligne
        try {
          final remoteVoyages = await _odooService.getVoyages();
          _voyages = remoteVoyages;
          // Sauvegarder dans la DB pour cohérence future
          for (final v in remoteVoyages) {
            try {
              await db.upsertVoyageByServerId(v.toCompanion());
            } catch (_) {}
          }
        } catch (e) {
          debugPrint(
            '⚠️ [loadVoyages] Erreur lors de la récupération depuis Odoo (hors ligne?): $e',
          );
          // En cas d'erreur (hors ligne), garder la liste vide plutôt que d'essayer _getOfflineVoyages()
          _voyages = [];
        }
      } else {
        // Mode hors ligne ou non authentifié : utiliser les données offline ou liste vide
        _voyages = _getOfflineVoyages();
      }
      if (_voyages.isNotEmpty) {
        _setCurrentVoyage(_voyages.first);
      }
      debugPrint(
        '📥 [DB LOAD] Voyages chargés: ${_voyages.length} (ex: ${_voyages.take(3).map((v) => v.name).join(', ')})',
      );
      notifyListeners();
      // rafraîchir les métriques liées au véhicule courant
      unawaited(refreshDashboardMetrics());
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Chargement des dépenses
  Future<void> _loadExpenses() async {
    try {
      // Charger depuis la base locale (source de vérité après sync)
      final db = SyncService().database;
      final rows = await db.select(db.depenses)
        ..where((t) => t.active.equals(true))
        ..orderBy([(t) => OrderingTerm.desc(t.dateDepense)]);
      final depensesList = await rows.get();

      _expenses = depensesList.map((row) {
        // Convertir la chaîne typeDepense en enum
        final typeStr = row.typeDepense;
        final typeDepense = TypesDepense.values.firstWhere(
          (e) => e.name == typeStr,
          orElse: () => TypesDepense.autre,
        );

        return Depense(
          id: row.id,
          voyageId: row.voyageId,
          vehicleId: row.vehicleId,
          typeDepense: typeDepense,
          dateDepense: row.dateDepense,
          montantHt: row.montantHt,
          description: row.description,
          status: row.status,
          createdAt: row.createdAt,
          updatedAt: row.updatedAt,
          litreCarburant: row.litreCarburant,
          odometreCarburant: row.odometreCarburant,
          observations: row.observations,
          synchronisee: row.synchronisee,
          photoPath: row.photoPath,
          active: row.active,
        );
      }).toList();

      debugPrint('📥 [DB LOAD] Dépenses chargées: ${_expenses.length}');
      notifyListeners();
    } catch (e) {
      debugPrint(
        'Erreur lors du chargement des dépenses pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Méthode publique pour recharger les dépenses
  Future<void> loadExpenses() async {
    await _loadExpenses();
  }

  // Chargement des incidents
  Future<void> _loadIncidents() async {
    try {
      // Charger depuis la base locale (source de vérité après sync)
      final db = SyncService().database;
      final rows = await db.select(db.incidents)
        ..where((t) => t.active.equals(true))
        ..orderBy([(t) => OrderingTerm.desc(t.dateIncident)]);
      final incidentsList = await rows.get();

      _incidents = incidentsList.map((row) {
        // Convertir les strings en enums
        final typeStr = row.typeIncident;
        final typeIncident = TypesIncident.values.firstWhere(
          (e) => e.name == typeStr,
          orElse: () => TypesIncident.autre,
        );

        final graviteStr = row.gravite;
        final gravite = GraviteIncident.values.firstWhere(
          (e) => e.name == graviteStr,
          orElse: () => GraviteIncident.modere,
        );

        return Incident(
          id: row.id,
          localUuid: row.localUuid,
          serverId: row.serverId,
          writeDate: row.writeDate,
          voyageId: row.voyageId,
          vehicleId: row.vehicleId,
          typeIncident: typeIncident,
          gravite: gravite,
          dateIncident: row.dateIncident,
          latitude: row.latitude,
          longitude: row.longitude,
          description: row.description,
          fichierPath: row.fichierPath,
          fichierUrl: row.fichierUrl,
          status: row.status,
          createdAt: row.createdAt,
          updatedAt: row.updatedAt,
          lieuIncident: row.lieuIncident,
          observations: row.observations,
          notificationEnvoyee: row.notificationEnvoyee,
          synchronise: row.synchronise,
          photoPath: row.photoPath,
          videoPath: row.videoPath,
          active: row.active,
        );
      }).toList();

      debugPrint('📥 [DB LOAD] Incidents chargés: ${_incidents.length}');
      notifyListeners();
    } catch (e) {
      debugPrint(
        'Erreur lors du chargement des incidents pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Méthode publique pour recharger les incidents
  Future<void> loadIncidents() async {
    await _loadIncidents();
  }

  // Démarrage d'un voyage
  Future<void> startVoyage(int voyageId, int odometreDepart) async {
    try {
      if (_isConnected) {
        final success = await _odooService.startVoyage(
          voyageId,
          odometreDepart,
        );
        if (success == true) {
          // Mettre à jour le voyage local
          final index = _voyages.indexWhere((v) => v.id == voyageId);
          if (index != -1) {
            _voyages[index] = _voyages[index].copyWith(
              status: 'en_cours',
              dateDepartReelle: DateTime.now(),
              compteurDepart: odometreDepart,
            );
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'start_voyage',
          'voyageId': voyageId,
          'odometreDepart': odometreDepart,
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      debugPrint(
        'Erreur lors du démarrage du voyage pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Fin d'un voyage
  Future<void> finishVoyage(int voyageId, int odometreRetour) async {
    try {
      // Local d'abord
      final index = _voyages.indexWhere((v) => v.id == voyageId);
      if (index != -1) {
        final now = DateTime.now();
        _voyages[index] = _voyages[index].copyWith(
          status: 'termine',
          dateArriveeReelle: now,
          compteurRetour: odometreRetour,
        );
        notifyListeners();
        try {
          final db = SyncService().database;
          await db.customUpdate(
            'UPDATE voyages SET status = ?, date_arrivee_reelle = ?, compteur_retour = ? WHERE id = ?',
            variables: [
              const Variable<String>('termine'),
              Variable<DateTime>(now),
              Variable<int>(odometreRetour),
              Variable<int>(voyageId),
            ],
            updates: {db.voyages},
          );
        } catch (_) {}
      }
      // Serveur en arrière-plan
      if (_isConnected) {
        unawaited(_odooService.finishVoyage(voyageId, odometreRetour));
        unawaited(SyncService().syncVoyage(voyageId));
      } else {
        _offlineQueue.add({
          'action': 'finish_voyage',
          'voyageId': voyageId,
          'odometreRetour': odometreRetour,
          'timestamp': DateTime.now(),
        });
      }
    } catch (e) {
      debugPrint(
        'Erreur lors de la fin du voyage pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Arrivée d'un voyage
  Future<void> arriveeVoyage(int voyageId, int odometreArrivee) async {
    try {
      // Local d'abord
      final index = _voyages.indexWhere((v) => v.id == voyageId);
      if (index != -1) {
        final now = DateTime.now();
        _voyages[index] = _voyages[index].copyWith(
          status: 'arrivee',
          dateArriveeReelle: now,
          compteurRetour: odometreArrivee,
        );
        notifyListeners();
        // DB locale
        try {
          final db = SyncService().database;
          await db.customUpdate(
            'UPDATE voyages SET status = ?, date_arrivee_reelle = ?, compteur_retour = ? WHERE id = ?',
            variables: [
              const Variable<String>('arrivee'),
              Variable<DateTime>(now),
              Variable<int>(odometreArrivee),
              Variable<int>(voyageId),
            ],
            updates: {db.voyages},
          );
        } catch (_) {}
      }
      // Serveur ensuite (best effort)
      if (_isConnected) {
        unawaited(_odooService.arriveeVoyage(voyageId, odometreArrivee));
        unawaited(SyncService().syncVoyage(voyageId));
      }
    } catch (e) {
      debugPrint(
        'Erreur lors de l\'arrivée du voyage pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Retour d'un voyage
  Future<void> retourVoyage(int voyageId) async {
    try {
      // Local d'abord
      final index = _voyages.indexWhere((v) => v.id == voyageId);
      if (index != -1) {
        _voyages[index] = _voyages[index].copyWith(status: 'retour');
        notifyListeners();
        try {
          final db = SyncService().database;
          await db.customUpdate(
            'UPDATE voyages SET status = ? WHERE id = ?',
            variables: [
              const Variable<String>('retour'),
              Variable<int>(voyageId),
            ],
            updates: {db.voyages},
          );
        } catch (_) {}
      }
      // Serveur ensuite (best effort)
      if (_isConnected) {
        unawaited(_odooService.retourVoyage(voyageId));
        unawaited(SyncService().syncVoyage(voyageId));
      }
    } catch (e) {
      debugPrint(
        'Erreur lors du retour du voyage pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Création d'une dépense
  Future<void> createExpense(Map<String, dynamic> expenseData) async {
    try {
      // Convertir la chaîne typeDepense en enum
      TypesDepense? typeDepense;
      final typeDepenseStr =
          expenseData['type_depense'] ?? expenseData['typeDepense'];
      if (typeDepenseStr != null) {
        try {
          typeDepense = TypesDepense.values.firstWhere(
            (e) => e.name == typeDepenseStr.toString(),
            orElse: () => TypesDepense.autre,
          );
        } catch (e) {
          debugPrint(
            '⚠️ Type de dépense invalide: $typeDepenseStr, utilisation de "autre"',
          );
          typeDepense = TypesDepense.autre;
        }
      } else {
        throw Exception('type_depense est requis');
      }

      // DEBUG: Afficher toutes les clés reçues
      print("DEBUG: Clés reçues dans expenseData: ${expenseData.keys.toList()}");
      print("DEBUG: Valeur de date_depense: ${expenseData['date_depense']}");
      print("DEBUG: Valeur de dateDepense: ${expenseData['dateDepense']}");

      // Convertir la date si c'est une chaîne

      DateTime dateDepense;
      final dynamic rawDate = expenseData['date_depense'] ?? expenseData['dateDepense'] ?? expenseData['date'];

      if (rawDate != null) {
        try {
          if (rawDate is String) {
            dateDepense = DateTime.parse(rawDate);
          } else if (rawDate is DateTime) {
            dateDepense = rawDate;
          } else if (rawDate is int) {
            // Gérer les timestamps (vérifier si c'est en millisecondes ou secondes)
            dateDepense = DateTime.fromMillisecondsSinceEpoch(
                rawDate > 10000000000 ? rawDate : rawDate * 1000
            );
          } else {
            throw FormatException('Format de date non reconnu');
          }
          print("✅ Date parsée avec succès: ${dateDepense.toIso8601String()}");
        } catch (e) {
          print("⚠️ Erreur parsing date, utilisation de DateTime.now(): $e");
          dateDepense = DateTime.now();
        }
      } else {
        print("⚠️ Aucune date trouvée, utilisation de DateTime.now()");
        dateDepense = DateTime.now();
      }


      final depense = Depense(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: expenseData['voyage_id'] ?? expenseData['voyageId'],
        vehicleId: expenseData['vehicle_id'] ?? expenseData['vehicleId'],
        typeDepense: typeDepense,
        dateDepense: dateDepense,
        //petite modification
        montantHt: double.parse((expenseData['montant_ht'] ?? expenseData['montantHt']).toString()),
        description: expenseData['description'] as String,
        litreCarburant:
            expenseData['litre_carburant'] ?? expenseData['litreCarburant'],
        odometreCarburant:
            expenseData['odometre_carburant'] ??
            expenseData['odometreCarburant'],
        observations: expenseData['observations'],
        status: 'a_valider', // Statut par défaut selon le backend
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Sauvegarder localement d'abord (principe local-first)
      final db = SyncService().database;
      // Construire la requête SQL avec gestion des NULL
      final voyageIdValue = depense.voyageId != null ? '?' : 'NULL';
      final vehicleIdValue = depense.vehicleId != null ? '?' : 'NULL';
      final litreValue = depense.litreCarburant != null ? '?' : 'NULL';
      final odometreValue = depense.odometreCarburant != null ? '?' : 'NULL';
      final observationsValue = depense.observations != null ? '?' : 'NULL';

      final sql =
          '''
        INSERT INTO depenses (
          id, voyage_id, vehicle_id, type_depense, date_depense, 
          montant_ht, description, status, litre_carburant, 
          odometre_carburant, observations, synchronisee, active, 
          created_at, updated_at
        ) VALUES (?, $voyageIdValue, $vehicleIdValue, ?, ?, ?, ?, ?, $litreValue, $odometreValue, $observationsValue, ?, ?, ?, ?)
      ''';


      final variables = <Variable<Object>>[
        Variable<int>(depense.id),
        if (depense.voyageId != null) Variable<Object>(depense.voyageId!),
        if (depense.vehicleId != null) Variable<Object>(depense.vehicleId!),
        Variable<String>(depense.typeDepense.name),
        Variable<int>(depense.dateDepense.millisecondsSinceEpoch ~/ 1000),
        Variable<double>(depense.montantHt),
        Variable<String>(depense.description),
        Variable<String>(depense.status),
        if (depense.litreCarburant != null)
          Variable<Object>(depense.litreCarburant!),
        if (depense.odometreCarburant != null)
          Variable<Object>(depense.odometreCarburant!),
        if (depense.observations != null)
          Variable<Object>(depense.observations!),
        Variable<bool>(false), // Pas encore synchronisé
        Variable<bool>(true),
        Variable<int>(depense.createdAt.millisecondsSinceEpoch ~/ 1000),
        Variable<int>(depense.updatedAt.millisecondsSinceEpoch ~/ 1000),
      ];

      await db.customInsert(sql, variables: variables);

      debugPrint(
        '✅ [LOCAL-FIRST] Dépense sauvegardée localement: ${depense.id}',
      );

      // Ajouter à la liste locale
      _expenses.add(depense);
      notifyListeners();
      await _loadExpenses();

      print("DEBUG: Nombre total de dépenses en mémoire: ${_expenses.length}");
      if (_expenses.isNotEmpty) {
        print("DEBUG: ID du voyage de la dernière dépense: ${_expenses.first.voyageId}");
      }

      // Ajouter à la file de synchronisation
      await SyncService().addToSyncQueue(
        modelName: 'depense',
        recordId: depense.id,
        operation: 'create',
        data: depense.toJson(),
      );

      debugPrint('✅ Dépense ajoutée à la file de synchronisation');

      // Si connecté, synchroniser immédiatement
      if (_isConnected) {
        unawaited(SyncService().performFullSync());
      }
    } catch (e) {
      debugPrint(
        'Erreur lors de la création de la dépense pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Création d'un incident
  Future<void> createIncident(Map<String, dynamic> incidentData, {
    List<MediaFile>? photos,
    List<MediaFile>? videos,
  }) async {
    try {
      // Convertir les chaînes en enums
      TypesIncident? typeIncident;
      if (incidentData['type_incident'] != null) {
        final typeStr = incidentData['type_incident'] as String;
        typeIncident = TypesIncident.values.firstWhere(
          (e) => e.name == typeStr,
          orElse: () => TypesIncident.autre,
        );
      }

      GraviteIncident? gravite;
      if (incidentData['gravite'] != null) {
        final graviteStr = incidentData['gravite'] as String;
        gravite = GraviteIncident.values.firstWhere(
          (e) => e.name == graviteStr,
          orElse: () => GraviteIncident.modere,
        );
      }

      // Parser la date
      DateTime? dateIncident;
      if (incidentData['date_incident'] != null) {
        if (incidentData['date_incident'] is String) {
          dateIncident = DateTime.parse(
            incidentData['date_incident'] as String,
          );
        } else if (incidentData['date_incident'] is DateTime) {
          dateIncident = incidentData['date_incident'] as DateTime;
        }
      }

      final incident = Incident(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: incidentData['voyage_id'] ?? incidentData['voyageId'],
        vehicleId: incidentData['vehicle_id'] ?? incidentData['vehicleId'],
        typeIncident: typeIncident ?? TypesIncident.autre,
        gravite: gravite ?? GraviteIncident.modere,
        dateIncident: dateIncident ?? DateTime.now(),
        latitude: incidentData['latitude'] ?? 0.0,
        longitude: incidentData['longitude'] ?? 0.0,
        description: incidentData['description'] ?? '',
        lieuIncident:
            incidentData['lieu_incident'] ?? incidentData['lieuIncident'],
        observations: incidentData['observations'],
        status: 'signale',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // 1. SAUVEGARDER EN LOCAL D'ABORD (principe local-first)
      try {
        final db = SyncService().database;
        // Construire la requête SQL avec gestion des NULL
        final voyageIdValue = incident.voyageId != null ? '?' : 'NULL';
        final vehicleIdValue = incident.vehicleId != null ? '?' : 'NULL';
        final lieuValue = incident.lieuIncident != null ? '?' : 'NULL';
        final observationsValue = incident.observations != null ? '?' : 'NULL';
        final photoValue = incident.photoPath != null ? '?' : 'NULL';
        final videoValue = incident.videoPath != null ? '?' : 'NULL';

        final sql =
            'INSERT INTO incidents (id, voyage_id, vehicle_id, type_incident, gravite, date_incident, latitude, longitude, description, lieu_incident, observations, status, created_at, updated_at, notification_envoyee, synchronise, photo_path, video_path, active) VALUES (?, $voyageIdValue, $vehicleIdValue, ?, ?, ?, ?, ?, ?, $lieuValue, $observationsValue, ?, ?, ?, ?, ?, $photoValue, $videoValue, ?)';

        final variables = <Variable<Object>>[
          Variable<int>(incident.id),
          if (incident.voyageId != null) Variable<Object>(incident.voyageId!),
          if (incident.vehicleId != null) Variable<Object>(incident.vehicleId!),
          Variable<String>(incident.typeIncident.name),
          Variable<String>(incident.gravite.name),
          Variable<DateTime>(incident.dateIncident),
          Variable<double>(incident.latitude),
          Variable<double>(incident.longitude),
          Variable<String>(incident.description),
          if (incident.lieuIncident != null)
            Variable<Object>(incident.lieuIncident!),
          if (incident.observations != null)
            Variable<Object>(incident.observations!),
          Variable<String>(incident.status),
          Variable<DateTime>(incident.createdAt),
          Variable<DateTime>(incident.updatedAt),
          Variable<bool>(incident.notificationEnvoyee),
          Variable<bool>(incident.synchronise),
          if (incident.photoPath != null) Variable<Object>(incident.photoPath!),
          if (incident.videoPath != null) Variable<Object>(incident.videoPath!),
          Variable<bool>(incident.active),
        ];

        await db.customInsert(sql, variables: variables);
        debugPrint(
          '✅ [LOCAL-FIRST] Incident sauvegardé localement: ${incident.id}',
        );
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde incident local: $e');
        throw Exception('Impossible de sauvegarder en local');
      }

      // Ajouter à la liste locale
      _incidents.add(incident);
      notifyListeners();

      // 2️⃣ UPLOAD IMMÉDIAT AUX SERVICES ODOO si connecté et photos/vidéos disponibles
      try {
        if (_isConnected && (photos?.isNotEmpty == true || videos?.isNotEmpty == true)) {
          debugPrint(
            '📤 [INCIDENT] Envoi immédiat photos/vidéos à Odoo (${photos?.length ?? 0} photos, ${videos?.length ?? 0} vidéos)',
          );
          final uploadSuccess = await _odooService.createIncident(
            incident,
            photos: photos,
            videos: videos,
          );
          if (uploadSuccess) {
            debugPrint('✅ Photos/vidéos uploadées sur Odoo');
          } else {
            debugPrint('⚠️ Upload photos/vidéos échoué, en attente de sync');
          }
        }
      } catch (e) {
        debugPrint('⚠️ Erreur upload photos/vidéos: $e');
      }

      // 3️⃣ AJOUTER À LA FILE DE SYNCHRONISATION (pour envoi ultérieur à Odoo)
      try {
        // Préparer les données pour la queue en supprimant vehicleId si null
        // (Odoo n'accepte pas null pour les champs Many2one, et vehicle_id est un champ related)
        final jsonData = incident.toJson();
        // Supprimer vehicleId si null (on ne l'envoie pas à Odoo de toute façon)
        if (jsonData['vehicleId'] == null) {
          jsonData.remove('vehicleId');
        }
        // Supprimer tous les autres champs null pour éviter les problèmes
        jsonData.removeWhere((key, value) => value == null);

        await SyncService().addToSyncQueue(
          modelName: 'incident',
          recordId: incident.id,
          operation: 'create',
          data: jsonData,
        );
        debugPrint('✅ Incident ajouté à la file de synchronisation');

        // Si connecté, synchroniser immédiatement
        if (_isConnected) {
          unawaited(SyncService().performFullSync());
        }
      } catch (e) {
        debugPrint('❌ Erreur ajout incident à la file: $e');
      }
    } catch (e) {
      debugPrint(
        'Erreur lors de la création de l\'incident pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Actions sur les incidents
  Future<void> traiterIncident(int incidentId) async {
    try {
      // Trouver l'incident pour obtenir son serverId
      final incident = _incidents.firstWhere(
        (i) => i.id == incidentId,
        orElse: () => throw Exception('Incident introuvable'),
      );

      // Utiliser serverId si disponible, sinon id local
      final idToUse = incident.serverId ?? incidentId;

      // 1. SAUVEGARDER EN LOCAL D'ABORD (principe local-first)
      final updatedIncident = incident.copyWith(
        status: 'en_cours',
        updatedAt: DateTime.now(),
      );

      // Mettre à jour dans la DB locale
      try {
        final db = SyncService().database;
        await db.customUpdate(
          'UPDATE incidents SET status = ?, updated_at = ? WHERE id = ?',
          variables: [
            const Variable<String>('en_cours'),
            Variable<DateTime>(DateTime.now()),
            Variable<int>(incidentId),
          ],
          updates: {db.incidents},
        );
        debugPrint(
          '✅ [LOCAL-FIRST] Statut incident mis à jour en local: $incidentId',
        );
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde locale incident: $e');
        throw Exception('Impossible de sauvegarder en local');
      }

      // Mettre à jour dans la liste locale
      final index = _incidents.indexWhere((i) => i.id == incidentId);
      if (index != -1) {
        _incidents[index] = updatedIncident;
      }
      notifyListeners();

      // 2. PUIS ENVOYER À ODOO (si connecté)
      if (_isConnected) {
        try {
          final success = await _odooService.traiterIncident(idToUse);
          if (success) {
            debugPrint(
              '✅ [SYNC] Action traiter envoyée à Odoo pour incident: $idToUse',
            );
          } else {
            debugPrint(
              '⚠️ [SYNC] Échec envoi action traiter à Odoo, mais sauvegardé en local',
            );
          }
        } catch (e) {
          debugPrint(
            '⚠️ [SYNC] Erreur envoi action traiter à Odoo: $e (mais sauvegardé en local)',
          );
          // Ne pas lever d'exception, car c'est déjà sauvegardé en local
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente pour sync ultérieure
        _offlineQueue.add({
          'action': 'traiter_incident',
          'incidentId': incidentId,
          'timestamp': DateTime.now(),
        });
        debugPrint('📦 [OFFLINE] Action traiter ajoutée à la file d\'attente');
      }
    } catch (e) {
      debugPrint('Erreur lors du traitement de l\'incident: $e');
      _setError(e.toString());
    }
  }

  Future<void> resoudreIncident(int incidentId) async {
    try {
      // Trouver l'incident pour obtenir son serverId
      final incident = _incidents.firstWhere(
        (i) => i.id == incidentId,
        orElse: () => throw Exception('Incident introuvable'),
      );

      // Utiliser serverId si disponible, sinon id local
      final idToUse = incident.serverId ?? incidentId;

      // 1. SAUVEGARDER EN LOCAL D'ABORD (principe local-first)
      final updatedIncident = incident.copyWith(
        status: 'resolu',
        updatedAt: DateTime.now(),
      );

      // Mettre à jour dans la DB locale
      try {
        final db = SyncService().database;
        await db.customUpdate(
          'UPDATE incidents SET status = ?, updated_at = ? WHERE id = ?',
          variables: [
            const Variable<String>('resolu'),
            Variable<DateTime>(DateTime.now()),
            Variable<int>(incidentId),
          ],
          updates: {db.incidents},
        );
        debugPrint(
          '✅ [LOCAL-FIRST] Statut incident mis à jour en local: $incidentId',
        );
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde locale incident: $e');
        throw Exception('Impossible de sauvegarder en local');
      }

      // Mettre à jour dans la liste locale
      final index = _incidents.indexWhere((i) => i.id == incidentId);
      if (index != -1) {
        _incidents[index] = updatedIncident;
      }
      notifyListeners();

      // 2. PUIS ENVOYER À ODOO (si connecté)
      if (_isConnected) {
        try {
          final success = await _odooService.resoudreIncident(idToUse);
          if (success) {
            debugPrint(
              '✅ [SYNC] Action résoudre envoyée à Odoo pour incident: $idToUse',
            );
          } else {
            debugPrint(
              '⚠️ [SYNC] Échec envoi action résoudre à Odoo, mais sauvegardé en local',
            );
          }
        } catch (e) {
          debugPrint(
            '⚠️ [SYNC] Erreur envoi action résoudre à Odoo: $e (mais sauvegardé en local)',
          );
          // Ne pas lever d'exception, car c'est déjà sauvegardé en local
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente pour sync ultérieure
        _offlineQueue.add({
          'action': 'resoudre_incident',
          'incidentId': incidentId,
          'timestamp': DateTime.now(),
        });
        debugPrint('📦 [OFFLINE] Action résoudre ajoutée à la file d\'attente');
      }
    } catch (e) {
      debugPrint('Erreur lors de la résolution de l\'incident: $e');
      _setError(e.toString());
    }
  }

  Future<void> fermerIncident(int incidentId) async {
    try {
      // Trouver l'incident pour obtenir son serverId
      final incident = _incidents.firstWhere(
        (i) => i.id == incidentId,
        orElse: () => throw Exception('Incident introuvable'),
      );

      // Utiliser serverId si disponible, sinon id local
      final idToUse = incident.serverId ?? incidentId;

      // 1. SAUVEGARDER EN LOCAL D'ABORD (principe local-first)
      final updatedIncident = incident.copyWith(
        status: 'ferme',
        updatedAt: DateTime.now(),
      );

      // Mettre à jour dans la DB locale
      try {
        final db = SyncService().database;
        await db.customUpdate(
          'UPDATE incidents SET status = ?, updated_at = ? WHERE id = ?',
          variables: [
            const Variable<String>('ferme'),
            Variable<DateTime>(DateTime.now()),
            Variable<int>(incidentId),
          ],
          updates: {db.incidents},
        );
        debugPrint(
          '✅ [LOCAL-FIRST] Statut incident mis à jour en local: $incidentId',
        );
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde locale incident: $e');
        throw Exception('Impossible de sauvegarder en local');
      }

      // Mettre à jour dans la liste locale
      final index = _incidents.indexWhere((i) => i.id == incidentId);
      if (index != -1) {
        _incidents[index] = updatedIncident;
      }
      notifyListeners();

      // 2. PUIS ENVOYER À ODOO (si connecté)
      if (_isConnected) {
        try {
          final success = await _odooService.fermerIncident(idToUse);
          if (success) {
            debugPrint(
              '✅ [SYNC] Action fermer envoyée à Odoo pour incident: $idToUse',
            );
          } else {
            debugPrint(
              '⚠️ [SYNC] Échec envoi action fermer à Odoo, mais sauvegardé en local',
            );
          }
        } catch (e) {
          debugPrint(
            '⚠️ [SYNC] Erreur envoi action fermer à Odoo: $e (mais sauvegardé en local)',
          );
          // Ne pas lever d'exception, car c'est déjà sauvegardé en local
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente pour sync ultérieure
        _offlineQueue.add({
          'action': 'fermer_incident',
          'incidentId': incidentId,
          'timestamp': DateTime.now(),
        });
        debugPrint('📦 [OFFLINE] Action fermer ajoutée à la file d\'attente');
      }
    } catch (e) {
      debugPrint('Erreur lors de la fermeture de l\'incident: $e');
      _setError(e.toString());
    }
  }

  // Synchronisation des données hors ligne
  Future<void> syncOfflineData() async {
    if (!_isConnected || _offlineQueue.isEmpty) return;

    _setLoading(true);

    try {
      final queueCopy = List<Map<String, dynamic>>.from(_offlineQueue);

      for (final action in queueCopy) {
        try {
          switch (action['action']) {
            case 'start_voyage':
              await _odooService.startVoyage(
                action['voyageId'],
                action['odometreDepart'],
              );
              break;
            case 'finish_voyage':
              await _odooService.finishVoyage(
                action['voyageId'],
                action['odometreRetour'],
              );
              break;
            case 'create_expense':
              final depense = Depense.fromJson(action['expense']);
              await _odooService.createDepense(depense);
              break;
            case 'create_incident':
              final incident = Incident.fromJson(action['incident']);
              await _odooService.createIncident(incident);
              break;
            case 'traiter_incident':
              final incidentId = action['incidentId'];
              final incident = _incidents.firstWhere(
                (i) => i.id == incidentId,
                orElse: () => throw Exception('Incident introuvable'),
              );
              final idToUse = incident.serverId ?? incidentId;
              await _odooService.traiterIncident(idToUse);
              break;
            case 'resoudre_incident':
              final incidentId2 = action['incidentId'];
              final incident2 = _incidents.firstWhere(
                (i) => i.id == incidentId2,
                orElse: () => throw Exception('Incident introuvable'),
              );
              final idToUse2 = incident2.serverId ?? incidentId2;
              await _odooService.resoudreIncident(idToUse2);
              break;
            case 'fermer_incident':
              final incidentId3 = action['incidentId'];
              final incident3 = _incidents.firstWhere(
                (i) => i.id == incidentId3,
                orElse: () => throw Exception('Incident introuvable'),
              );
              final idToUse3 = incident3.serverId ?? incidentId3;
              await _odooService.fermerIncident(idToUse3);
              break;
          }

          // Retirer de la file d'attente
          _offlineQueue.remove(action);
        } catch (e) {
          // Garder l'action dans la file d'attente pour réessayer plus tard
          print(
            'Erreur lors de la synchronisation de l\'action ${action['action']}: $e',
          );
        }
      }

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Test de connexion
  Future<bool> testConnection(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      return await _odooService.testConnection(
        server,
        port,
        database,
        username,
        password,
        authMethod,
      );
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  /// Appliquer des paramètres de connexion en mémoire (sans persister),
  /// utile pour que la connexion utilise bien les champs saisis à l'écran.
  Future<void> setConnectionInMemory({
    required String server,
    required int port,
    required String database,
    required String username,
  }) async {
    try {
      await _odooService.setConnection(
        server: server,
        port: port,
        database: database,
        username: username,
        persist: false,
      );
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Chargement des paramètres de connexion
  Future<Map<String, dynamic>?> loadConnectionSettings() async {
    try {
      return await _odooService.loadConnectionSettings();
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  // Sauvegarde des paramètres de connexion
  Future<void> saveConnectionSettings(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      await _odooService.saveConnectionSettings(
        server,
        port,
        database,
        username,
        password,
        authMethod,
      );

      // Recharger la configuration en mémoire pour que les appels suivants
      // utilisent immédiatement les nouvelles valeurs (sans redémarrage).
      await _odooService.configureFromPrefs();
    } catch (e) {
      print(
        'Erreur lors de la sauvegarde des paramètres pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.'
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Méthode de connexion
  Future<bool> login(String username, String password) async {
    _setLoading(true);
    try {
      final result = await _odooService.authenticate(username, password);
      if (result) {
        _isAuthenticated = true;
        _isConnected = true;
        _clearError();

        // Sauvegarder automatiquement le mot de passe pour permettre la reconnexion auto
        // (nécessaire pour la reconnexion automatique en cas d'expiration de session)
        try {
          final prefs = await SharedPreferences.getInstance();
          // Récupérer les paramètres de connexion existants
          final server = prefs.getString('odoo_server');
          final port = prefs.getInt('odoo_port');
          final database = prefs.getString('odoo_database');
          final authMethod = prefs.getString('odoo_auth_method') ?? 'json_rpc';

          // Si les paramètres existent, sauvegarder aussi le mot de passe
          if (server != null && port != null && database != null) {
            await _odooService.saveConnectionSettings(
              server,
              port,
              database,
              username,
              password, // Sauvegarder le mot de passe pour reconnexion auto
              authMethod,
            );
            debugPrint(
              '✅ Mot de passe sauvegardé pour reconnexion automatique',
            );
          }
        } catch (e) {
          debugPrint('⚠️ Erreur lors de la sauvegarde du mot de passe: $e');
          // Ne pas bloquer la connexion si la sauvegarde échoue
        }

        // Charger les données après connexion réussie
        await _loadVoyages();
        print(
          'Connexion réussie pour l\'utilisateur ${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.',
        );
        await _loadExpenses();
        await _loadIncidents();
        await _loadPlannings();
        await loadReservations();

        // Lancer une synchronisation complète pour s'assurer que toutes
        // les données côté serveur sont téléchargées et la base locale est
        // à jour. SyncService effectue d'abord l'upload des opérations
        // en attente puis télécharge les données.
        unawaited(SyncService().performFullSync());

        notifyListeners();
        return true;
      } else {
        _isAuthenticated = false;
        _isConnected = false;
        _setError(
          "Échec de l'authentification: Le nom d'utilisateur ou le mot de passe est incorrect.",
        );
        notifyListeners();
        return false;
      }
    } catch (e) {
      print(
        'Erreur lors de la connexion pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.'
        'Erreur: $e',
      );
      _isAuthenticated = false;
      _isConnected = false;
      _setError(e.toString());
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Méthode de déconnexion
  Future<void> logout() async {
    try {
      await _odooService.clearAllCredentials();
      _isAuthenticated = false;
      _isConnected = false;
      _user = {};
      _voyages = [];
      _expenses = [];
      _incidents = [];
      _plannings = [];
      _reservations = [];
      _lastSyncAt = null;
      _currentVoyage = null;
      _clearError();
      notifyListeners();
    } catch (e) {
      print('Erreur lors de la déconnexion: $e');
      _setError(e.toString());
    }
  }

  // Signaler un problème de maintenance
  Future reportMaintenanceIssue(
    int vehicleId,
    String description,
    String typeMaintenance,
    int kilometrage,
  ) async {
    try {
      if (_isConnected) {
        final success = await _odooService.reportMaintenanceIssue(
          vehicleId: vehicleId,
          description: description,
          typeMaintenance: typeMaintenance,
          kilometrage: kilometrage.toString(),
        );
        if (!success) {
          throw Exception('Échec de la création du rapport de maintenance');
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'report_maintenance',
          'vehicleId': vehicleId,
          'description': description,
          'typeMaintenance': typeMaintenance,
          'kilometrage': kilometrage,
          'timestamp': DateTime.now(),
        });
      }
      notifyListeners();
    } catch (e) {
      print('Erreur lors du démarrage du planning. Erreur: $e');
      _setError(e.toString());
    }
  }

  // Démarrer un planning
  Future startPlanning(int planningId) async {
    try {
      if (_isConnected) {
        final success = await _odooService.startPlanning(planningId);
        if (success) {
          // Unification: recharger les réservations pour refléter le nouveau statut
          await loadReservations();
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'start_planning',
          'planningId': planningId,
          'timestamp': DateTime.now(),
        });
        // Mettre à jour l'état local en attendant la sync
        final idx = _reservations.indexWhere((r) => r.id == planningId);
        if (idx != -1) {
          final r = _reservations[idx];
          _reservations[idx] = Reservation(
            id: r.id,
            name: r.name,
            status: 'en_cours',
            localUuid: r.localUuid,
            serverId: r.serverId,
            writeDate: DateTime.now(),
            notes: r.notes,
            notesPlanification: r.notesPlanification,
            active: r.active,
            synchronise: r.synchronise,
            voyageId: r.voyageId,
          );
          // Recalculer la vue planning
          _plannings = _plannings
              .map(
                (p) => p.id == planningId
                    ? p.copyWith(
                        status: StatusPlanning.enCours,
                        dateDebut: DateTime.now(),
                      )
                    : p,
              )
              .toList();
          notifyListeners();
        }
      }
    } catch (e) {
      print(
        'Erreur lors du démarrage du planning pour l\'utilisateur '
        '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
        'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.'
        'Erreur: $e',
      );
      _setError(e.toString());
    }
  }

  // Chargement des plannings (alias des réservations)
  Future<void> _loadPlannings() async {
    // Les plannings et réservations sont identiques côté données.
    // On recharge les réservations et on dérive la vue planning.
    await loadReservations();
  }

  // Méthodes utilitaires
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _lastError = error;
    notifyListeners();
  }

  void _clearError() {
    _lastError = null;
    notifyListeners();
  }

  void _setCurrentVoyage(Voyage voyage) {
    _currentVoyage = voyage;
    notifyListeners();
  }

  // Rafraîchit les métriques du tableau de bord (documents & queue)
  Future<void> refreshDashboardMetrics() async {
    try {
      final db = SyncService().database;
      final vehicleId = _currentVoyage?.vehicle.id ?? _user['vehicle_id'];
      if (vehicleId == null) {
        _expiredDocCount = 0;
        _expiringDocCount = 0;
      } else {
        final now = DateTime.now();
        final soon = now.add(const Duration(days: 30));
        final allDocs =
            await (db.select(db.documents)
                  ..where((d) => d.active.equals(true))
                  ..where((d) => d.vehicleId.equals(vehicleId)))
                .get();
        _expiredDocCount = allDocs
            .where((d) => d.dateExpiration.isBefore(now))
            .length;
        _expiringDocCount = allDocs
            .where(
              (d) =>
                  !d.dateExpiration.isBefore(now) &&
                  d.dateExpiration.isBefore(soon),
            )
            .length;
      }

      // Pending sync items via SyncService statistics
      try {
        final stats = await SyncService().getSyncStatistics();
        _pendingSyncCount = stats.pendingSyncItems;
      } catch (_) {
        // laisser la valeur précédente si indisponible
      }
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Erreur refreshDashboardMetrics: $e');
    }
  }

  Voyage _mapVoyageRowToModel(VoyageData r, VehicleData? v) {
    final vehicle = Vehicle(
      id: r.vehicleId,
      name: r.vehicleName ?? 'Véhicule ${r.vehicleId}',
      licensePlate: v?.licensePlate ?? '—',
      documents: const [],
      createdAt: v?.createdAt ?? r.createdAt,
      updatedAt: v?.updatedAt ?? r.updatedAt,
    );
    final chauffeur = Chauffeur(
      id: r.chauffeurId,
      name: r.chauffeurName ?? 'Chauffeur ${r.chauffeurId}',
      documents: const [],
    );
    final cargaison = Cargaison(
      id: r.cargaisonId,
      name: r.cargaisonName ?? 'Cargaison ${r.cargaisonId}',
      description: r.cargaisonName ?? '',
      poidsTotal: 0.0,
      volumeTotal: 0.0,
      produits: const [],
    );

    // Fonction pour parser les listes d'agences depuis la BD
    List<Agence> _parseAgencesFromDatabase(String? jsonString, {
      String? singleAgenceName, // Gardé pour rétrocompatibilité
    }) {
      final agences = <Agence>[];

      if (jsonString == null || jsonString.isEmpty) {
        // Si pas de JSON, vérifier si on a une agence unique (rétrocompatibilité)
        if (singleAgenceName != null && r.agenceDepartId != null) {
          agences.add(Agence(
            id: r.agenceDepartId!,
            name: singleAgenceName,
            adresse: '',
          ));
        }
        return agences;
      }

      try {
        final jsonData = jsonDecode(jsonString) as List<dynamic>;

        for (var item in jsonData) {
          if (item is Map<String, dynamic>) {
            // NOUVEAU: Cas où l'agence est stockée avec son nom
            agences.add(Agence(
              id: item['id'] as int? ?? 0,
              name: item['name'] as String? ?? 'Agence ${item['id']}', // Récupère le nom du JSON
              adresse: '',
              latitude: (item['latitude'] as num?)?.toDouble(),
              longitude: (item['longitude'] as num?)?.toDouble(),
            ));
          } else if (item is int) {
            // Ancien format: seulement l'ID (pour rétrocompatibilité)
            // Utilisez singleAgenceName pour la première agence si disponible
            final String agenceName;
            if (agences.isEmpty && singleAgenceName != null) {
              agenceName = singleAgenceName;
            } else {
              agenceName = 'Agence $item';
            }

            agences.add(Agence(
              id: item,
              name: agenceName,
              adresse: '',
            ));
          } else if (item is String) {
            // Format: "ID,Nom" (pour rétrocompatibilité)
            final parts = item.split(',');
            if (parts.isNotEmpty) {
              final id = int.tryParse(parts[0].trim());
              if (id != null) {
                final name = parts.length > 1 ? parts[1].trim() : 'Agence $id';
                agences.add(Agence(
                  id: id,
                  name: name,
                  adresse: '',
                ));
              }
            }
          }
        }
      } catch (e) {
        debugPrint('❌ Erreur parsing agences depuis BD: $e');
        // Fallback: utiliser l'agence unique si disponible
        if (singleAgenceName != null && r.agenceDepartId != null) {
          agences.add(Agence(
            id: r.agenceDepartId!,
            name: singleAgenceName,
            adresse: '',
          ));
        }
      }

      return agences;
    }

    // Récupérer les agences de départ
    final List<Agence> agencesDepart = _parseAgencesFromDatabase(
      r.agenceDepartIds,
      singleAgenceName: r.agenceDepartName,
    );

    // Récupérer les agences d'arrivée
    final List<Agence> agencesArrivee = _parseAgencesFromDatabase(
      r.agenceArriveeIds,
      singleAgenceName: r.agenceArriveeName,
    );
    return Voyage(
      id: r.id,
      name: r.name,
      status: r.status,
      localUuid: r.localUuid,
      serverId: r.serverId,
      writeDate: r.writeDate,
      createDate: r.createDate,
      dateDepartPrevue: r.dateDepartPrevue,
      dateArriveePrevue: r.dateArriveePrevue,
      dateDepartReelle: r.dateDepartReelle,
      dateArriveeReelle: r.dateArriveeReelle,
      compteurDepart: r.compteurDepart,
      compteurRetour: r.compteurRetour,
      vehicle: vehicle,
      chauffeur: chauffeur,
      cargaison: cargaison,
      agencesDepart: agencesDepart,        // Changé ici
      agencesArrivee: agencesArrivee,      // Changé ici
      instructionsParticulieres: r.instructionsParticulieres,
      chargements: const [],
      dechargements: const [],
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
      active: r.active,
      notes: r.notes,
      isEnRetour: r.isEnRetour,
      codeConfirmation: r.codeConfirmation,
      livraisonConfirmee: r.livraisonConfirmee,
      heureRetard: r.heureRetard,
      nombreTentativesCode: r.nombreTentativesCode,
      positionsGps: const [],
      messages: const [],
      notificationEnvoyee: r.notificationEnvoyee,
      photoSignature: r.photoSignature,
      latitudeDepart: r.latitudeDepart,
      longitudeDepart: r.longitudeDepart,
      latitudeArrivee: r.latitudeArrivee,
      longitudeArrivee: r.longitudeArrivee,
    );
  }

  Planning _mapPlanningFromReservationRow(ReservationData r) {
    // Status mapping from string to enum
    StatusPlanning status;
    switch ((r.status).toLowerCase()) {
      case 'en_cours':
      case 'encours':
        status = StatusPlanning.enCours;
        break;
      case 'termine':
        status = StatusPlanning.termine;
        break;
      case 'annule':
        status = StatusPlanning.annule;
        break;
      case 'suspendu':
        status = StatusPlanning.suspendu;
        break;
      case 'planifie':
      default:
        status = StatusPlanning.planifie;
        break;
    }

    // Priority
    final prioStr = (r.planningPriority ?? 'normale').toLowerCase();
    final priority = prioStr == 'urgente'
        ? PrioritePlanning.urgente
        : prioStr == 'haute'
        ? PrioritePlanning.haute
        : PrioritePlanning.normale;

    // Activité
    final actStr = (r.activiteType ?? 'transport').toLowerCase();
    final activite = actStr == 'maintenance'
        ? TypeActivite.maintenance
        : actStr == 'formation'
        ? TypeActivite.formation
        : actStr == 'inspection'
        ? TypeActivite.inspection
        : actStr == 'autre'
        ? TypeActivite.autre
        : TypeActivite.transport;

    // Dates et durée: si null, fallback sur writeDate ou maintenant
    final now = DateTime.now();
    final dDebut = r.dateDebut ?? r.writeDate ?? now;
    final dFin = r.dateFin ?? dDebut.add(const Duration(hours: 1));
    final duree = r.dureeHeures ?? dFin.difference(dDebut).inMinutes / 60.0;

    return Planning(
      id: r.id,
      name: r.name,
      status: status,
      dateDebut: dDebut,
      dateFin: dFin,
      dureeHeures: duree,
      vehicleId: r.vehicleId ?? 0,
      chauffeurId: r.chauffeurId ?? (driverId ?? 0),
      convoyeurIds: const [],
      cargaisonId: r.cargaisonId,
      voyageId: r.voyageId ?? 0,
      activiteType: activite,
      agenceDepartIds: const [],
      zoneDepartIds: const [],
      agenceArriveeIds: const [],
      zoneArriveeIds: const [],
      motif: r.motif,
      notes: r.notes,
      planningPriority: priority,
      notesPlanification: r.notesPlanification,
      slaDelaiAffectation:
          r.revenuPrevisionnelMission, // pas de champ dédié, placeholder
      createdAt: r.writeDate ?? dDebut,
      updatedAt: r.writeDate ?? dDebut,
      synchronise: r.synchronise,
    );
  }

  // Données hors ligne pour les tests
  List<Voyage> _getOfflineVoyages() {
    return [
      Voyage(
        id: 1,
        name: 'VY/2025/0001',
        status: 'planifie',
        dateDepartPrevue: DateTime.now().add(Duration(days: 1)),
        dateArriveePrevue: DateTime.now().add(Duration(days: 2)),
        vehicle: Vehicle(
          id: 1,
          name: 'Camion 001',
          licensePlate: 'AB-123-CD',
          documents: [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        chauffeur: Chauffeur(id: 1, name: 'Jean Dupont', documents: []),
        cargaison: Cargaison(
          id: 1,
          name: 'Marchandises diverses',
          description: 'Marchandises diverses',
          poidsTotal: 5000.0,
          volumeTotal: 50.0,
          produits: [
            ProduitCargaison(
              id: 1,
              name: 'Produit A',
              quantitePrevue: 100,
              unite: 'kg',
              poidsUnitaire: 50.0,
            ),
          ],
        ),
        agencesDepart: [ // Changé ici
          Agence(
            id: 1,
            name: 'Agence Douala',
            adresse: 'Douala, Cameroun',
          ),
        ],
        agencesArrivee: [ // Changé ici
          Agence(
            id: 2,
            name: 'Agence Yaoundé',
            adresse: 'Yaoundé, Cameroun',
          ),
        ],
        chargements: [
          Chargement(
            id: 1,
            status: 'planifie',
            produits: [
              ProduitChargement(
                id: 1,
                name: 'Produit A',
                quantitePrevue: 100,
                unite: 'kg',
              ),
            ],
          ),
        ],
        dechargements: [
          Dechargement(
            id: 1,
            status: 'planifie',
            produits: [
              ProduitDechargement(
                id: 1,
                name: 'Produit A',
                quantitePrevue: 100,
                unite: 'kg',
              ),
            ],
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Voyage(
        id: 2,
        name: 'VY/2025/0002',
        status: 'en_cours',
        dateDepartPrevue: DateTime.now().subtract(Duration(hours: 2)),
        dateArriveePrevue: DateTime.now().add(Duration(hours: 4)),
        vehicle: Vehicle(
          id: 2,
          name: 'Camion 002',
          licensePlate: 'EF-456-GH',
          documents: [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        chauffeur: Chauffeur(id: 2, name: 'Marie Martin', documents: []),
        cargaison: Cargaison(
          id: 2,
          name: 'Retour vide',
          description: 'Retour vide',
          poidsTotal: 0.0,
          volumeTotal: 0.0,
          produits: [],
        ),
        agencesDepart: [
          Agence(
            id: 2,
            name: 'Agence Yaoundé',
            adresse: 'Yaoundé, Cameroun',
          ),
        ],
        agencesArrivee: [
          Agence(
            id: 1,
            name: 'Agence Douala',
            adresse: 'Douala, Cameroun',
          ),
        ],
        chargements: [
          Chargement(
            id: 2,
            status: 'termine',
            produits: [
              ProduitChargement(
                id: 2,
                name: 'Retour vide',
                quantitePrevue: 0,
                unite: 'kg',
              ),
            ],
          ),
        ],
        dechargements: [
          Dechargement(
            id: 2,
            status: 'planifie',
            produits: [
              ProduitDechargement(
                id: 2,
                name: 'Retour vide',
                quantitePrevue: 0,
                unite: 'kg',
              ),
            ],
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }
}
