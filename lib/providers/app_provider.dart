import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../models/incident.dart';
import '../models/planning.dart';
import '../services/odoo_service_clean.dart';
import '../database/database.dart';
import '../models/reservation.dart';
import '../services/sync_service.dart';
// LocationService import removed from provider since it was unused here.

class AppProvider extends ChangeNotifier {
  final OdooService _odooService = OdooService();
  final Connectivity _connectivity = Connectivity();

  // État de l'application
  bool _isAuthenticated = true; // Par défaut authentifié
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

  // Expose sync metadata for UI (freshness badges, sorting, etc.)
  int? get currentVoyageServerId => _currentVoyage?.serverId;
  DateTime? get currentVoyageWriteDate => _currentVoyage?.writeDate;
  DateTime? get latestVoyageWriteDate => _voyages
      .map((v) => v.writeDate)
      .whereType<DateTime>()
      .fold<DateTime?>(null, (max, d) => max == null || d.isAfter(max) ? d : max);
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

  /// Retourne l'ID du chauffeur (utilisateur) si disponible
  int? get driverId => _odooService.userId ?? _user['id'];

  AppProvider() {
    _initializeApp();
    _setupConnectivityAndSyncListeners();
  }

  // Constructeur de test: n'initialise pas la connectivité ni le chargement automatique.
  AppProvider.test({List<Reservation>? initialReservations, List<Voyage>? initialVoyages}) {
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
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((result) async {
      final wasConnected = _isConnected;
      _isConnected = result != ConnectivityResult.none;

      if (_isConnected) {
        // On vient de se reconnecter, vérifier la session Odoo
        final sessionOk = await _odooService.checkSession();
        if (sessionOk) {
          _isAuthenticated = true;
          if (!wasConnected) {
            // Si on vient juste de regagner la connexion, lancer une synchro
            try {
              await SyncService().performFullSync();
            } catch (e) {
              _setError(e.toString());
            }
          }
        } else {
          _isAuthenticated = false;
        }
      } else {
        // Pas de connexion internet
        _isAuthenticated = false;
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
        unawaited(_loadVoyages()); // Rafraîchir la liste des voyages depuis Odoo après sync.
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
      final db = AppDatabase();
      final rows = await db.select(db.reservations).get();
      _reservations = rows.map((r) => Reservation(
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
      )).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Erreur chargement réservations locales: $e');
    }
  }

  // Initialisation de l'application
  Future<void> _initializeApp() async {
    _setLoading(true);
    
    try {
      // Vérifier le statut de connectivité initial et la session
      await _checkOnlineStatus();
      
      // Charger les données
      await _loadVoyages();
      await _loadExpenses();
      await _loadIncidents();
      
      // Démarrer le suivi GPS
      // await _locationService.startTracking();
      
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
    }
  }

  /// Vérifie la connectivité internet ET la validité de la session Odoo
  Future<void> _checkOnlineStatus() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      _isConnected = false;
      _isAuthenticated = false;
    } else {
      _isConnected = true;
      // Si on a internet, on restaure et vérifie la session
      await _odooService.restoreSession();
      final sessionOk = await _odooService.checkSession();
      _isAuthenticated = sessionOk;
    }
    notifyListeners();
  }

  // Chargement des voyages
  Future<void> _loadVoyages() async {
    try {
      // Charger depuis la base locale (source de vérité après sync)
      final db = AppDatabase();
      final rows = await db.select(db.voyages).get();
      if (rows.isNotEmpty) {
        // Récupérer les véhicules associés pour enrichir les objets
        final vehicleIds = rows.map((r) => r.vehicleId).toSet().toList();
        final vehicleRows = await (db.select(db.vehicles)..where((tbl) => tbl.id.isIn(vehicleIds))).get();
        final vehicleMap = {for (final v in vehicleRows) v.id: v};
        _voyages = rows.map((r) => _mapVoyageRowToModel(r, vehicleMap[r.vehicleId])).toList();
      } else if (_isAuthenticated) {
        // Fallback bootstrap: si aucune donnée locale, récupérer une première snapshot depuis Odoo
        final remoteVoyages = await _odooService.getVoyages();
        _voyages = remoteVoyages;
        // Sauvegarder dans la DB pour cohérence future
        for (final v in remoteVoyages) {
          try { await db.upsertVoyageByServerId(v.toCompanion()); } catch (_) {}
        }
      } else {
        _voyages = _getOfflineVoyages();
      }
      if (_voyages.isNotEmpty) { _setCurrentVoyage(_voyages.first); }
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Chargement des dépenses
  Future<void> _loadExpenses() async {
    try {
      if (_isConnected) {
        // TODO: Implémenter getExpenses dans OdooService
        _expenses = [];
      } else {
        // Mode hors ligne - charger les données locales
        _expenses = [];
      }
      notifyListeners();
    } catch (e) {
      debugPrint(
          'Erreur lors du chargement des dépenses pour l\'utilisateur '
          '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
          'Erreur: $e');
      _setError(e.toString());
    }
  }

  // Chargement des incidents
  Future<void> _loadIncidents() async {
    try {
      if (_isConnected) {
        // TODO: Implémenter getIncidents dans OdooService
        _incidents = [];
      } else {
        // Mode hors ligne - charger les données locales
        _incidents = [];
      }
      notifyListeners();
    } catch (e) {
      debugPrint(
          'Erreur lors du chargement des incidents pour l\'utilisateur '
          '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
          'Erreur: $e');
      _setError(e.toString());
    }
  }

  // Démarrage d'un voyage
  Future<void> startVoyage(int voyageId, int odometreDepart) async {
    try {
      if (_isConnected) {
        final success = await _odooService.startVoyage(voyageId, odometreDepart);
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
          'Erreur: $e');
      _setError(e.toString());
    }
  }

  // Fin d'un voyage
  Future<void> finishVoyage(int voyageId, int odometreRetour) async {
    try {
      if (_isConnected) {
        final success = await _odooService.finishVoyage(voyageId, odometreRetour);
        if (success == true) {
          // Mettre à jour le voyage local
          final index = _voyages.indexWhere((v) => v.id == voyageId);
          if (index != -1) {
            _voyages[index] = _voyages[index].copyWith(
              status: 'termine',
              dateArriveeReelle: DateTime.now(),
              compteurRetour: odometreRetour,
            );
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'finish_voyage',
          'voyageId': voyageId,
          'odometreRetour': odometreRetour,
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      debugPrint(
          'Erreur lors de la fin du voyage pour l\'utilisateur '
          '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
          'Erreur: $e');
      _setError(e.toString());
    }
  }

  // Création d'une dépense
  Future<void> createExpense(Map<String, dynamic> expenseData) async {
    try {
      final depense = Depense(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: expenseData['voyageId'], // Peut être null si lié au véhicule
        vehicleId: expenseData['vehicleId'], // Peut être null si lié au voyage
        typeDepense: expenseData['typeDepense'],
        dateDepense: expenseData['dateDepense'],
        montantHt: expenseData['montantHt'],
        description: expenseData['description'],
        litreCarburant: expenseData['litreCarburant'],
        odometreCarburant: expenseData['odometreCarburant'],
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Ajouter à la liste locale
      _expenses.add(depense);
      notifyListeners();

      if (_isConnected) {
        // Envoyer à Odoo
        final success = await _odooService.createDepense(depense);
        if (success == true) {
          // Marquer comme synchronisée
          final index = _expenses.indexWhere((d) => d.id == depense.id);
          if (index != -1) {
            _expenses[index] = depense.copyWith(status: 'synchronise');
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'create_expense',
          'expense': depense.toJson(),
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      debugPrint(
          'Erreur lors de la création de la dépense pour l\'utilisateur '
          '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
          'Erreur: $e');
      _setError(e.toString());
    }
  }

  // Création d'un incident
  Future<void> createIncident(Map<String, dynamic> incidentData) async {
    try {
      final incident = Incident(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: incidentData['voyageId'], // Peut être null si lié au véhicule
        vehicleId: incidentData['vehicleId'], // Peut être null si lié au voyage
        typeIncident: incidentData['typeIncident'],
        gravite: incidentData['gravite'],
        dateIncident: incidentData['dateIncident'],
        latitude: incidentData['latitude'],
        longitude: incidentData['longitude'],
        description: incidentData['description'],
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Ajouter à la liste locale
      _incidents.add(incident);
      notifyListeners();

      if (_isConnected) {
        // Envoyer à Odoo
        final success = await _odooService.createIncident(incident);
        if (success == true) {
          // Marquer comme synchronisé
          final index = _incidents.indexWhere((i) => i.id == incident.id);
          if (index != -1) {
            _incidents[index] = incident.copyWith(status: 'synchronise');
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'create_incident',
          'incident': incident.toJson(),
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      debugPrint(
          'Erreur lors de la création de l\'incident pour l\'utilisateur '
          '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
          'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}. '
          'Erreur: $e');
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
          }
          
          // Retirer de la file d'attente
          _offlineQueue.remove(action);
        } catch (e) {
          // Garder l'action dans la file d'attente pour réessayer plus tard
          print('Erreur lors de la synchronisation de l\'action ${action['action']}: $e');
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
              'Erreur: $e'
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
        
        // Charger les données après connexion réussie
        await _loadVoyages();
        print(
            'Connexion réussie pour l\'utilisateur ${_odooService
                .username ?? _user['name'] ?? 'Inconnu'} '
                'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService
                .sessionId}.'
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
        _setError("Échec de l'authentification: Le nom d'utilisateur ou le mot de passe est incorrect.");
        notifyListeners();
        return false;
      }
    } catch (e) {
      print(
          'Erreur lors de la connexion pour l\'utilisateur '
              '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
              'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.'
              'Erreur: $e'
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
          // Mettre à jour le planning local
          final index = _plannings.indexWhere((p) => p.id == planningId);
          if (index != -1) {
            _plannings[index] = _plannings[index].copyWith(
              status: StatusPlanning.enCours,
              dateDebut: DateTime.now(),
            );
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'start_planning',
          'planningId': planningId,
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      print(
          'Erreur lors du démarrage du planning pour l\'utilisateur '
              '${_odooService.username ?? _user['name'] ?? 'Inconnu'} '
              'avec l\'ID ${_user['id'] ?? 'Inconnu'} et la session ${_odooService.sessionId}.'
              'Erreur: $e'
      );
      _setError(e.toString());
    }
  }

  // Chargement des plannings
  Future<void> _loadPlannings() async {
    try {
      if (_isConnected) {
        final List<dynamic> planningsData = await _odooService.getPlannings();
        _plannings = planningsData.map((data) => Planning.fromJson(data as Map<String, dynamic>)).toList();
      } else {
        // Mode hors ligne - charger les données locales
        _plannings = [];
      }
      notifyListeners();
    } catch (e) {
      print(
          'Erreur lors du chargement des plannings. Erreur: $e'
      );
      _setError(e.toString());
    }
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

  Voyage _mapVoyageRowToModel(VoyageData r, VehicleData? v) {
    final vehicle = Vehicle(
      id: r.vehicleId,
      name: r.vehicleName ?? 'Véhicule ${r.vehicleId}',
      licensePlate: v?.licensePlate ?? '—',
      documents: const [],
      createdAt: v?.createdAt ?? r.createdAt,
      updatedAt: v?.updatedAt ?? r.updatedAt,
    );
    final chauffeur = Chauffeur(id: r.chauffeurId, name: r.chauffeurName ?? 'Chauffeur ${r.chauffeurId}', documents: const []);
    final cargaison = Cargaison(id: r.cargaisonId, name: r.cargaisonName ?? 'Cargaison ${r.cargaisonId}', description: r.cargaisonName ?? '', poidsTotal: 0.0, volumeTotal: 0.0, produits: const []);
    final agenceDepart = Agence(id: r.agenceDepartId, name: 'Agence #${r.agenceDepartId}', adresse: '');
    final agenceArrivee = Agence(id: r.agenceArriveeId, name: 'Agence #${r.agenceArriveeId}', adresse: '');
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
      agenceDepart: agenceDepart,
      agenceArrivee: agenceArrivee,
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
        chauffeur: Chauffeur(
          id: 1,
          name: 'Jean Dupont',
          documents: [],
        ),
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
        agenceDepart: Agence(
          id: 1,
          name: 'Agence Douala',
          adresse: 'Douala, Cameroun',
        ),
        agenceArrivee: Agence(
          id: 2,
          name: 'Agence Yaoundé',
          adresse: 'Yaoundé, Cameroun',
        ),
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
        chauffeur: Chauffeur(
          id: 2,
          name: 'Marie Martin',
          documents: [],
        ),
        cargaison: Cargaison(
          id: 2,
          name: 'Retour vide',
          description: 'Retour vide',
          poidsTotal: 0.0,
          volumeTotal: 0.0,
          produits: [],
        ),
        agenceDepart: Agence(
          id: 2,
          name: 'Agence Yaoundé',
          adresse: 'Yaoundé, Cameroun',
        ),
        agenceArrivee: Agence(
          id: 1,
          name: 'Agence Douala',
          adresse: 'Douala, Cameroun',
        ),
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

