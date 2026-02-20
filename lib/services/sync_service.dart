import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import '../database/database.dart';
import '../models/incident.dart';
import '../models/depense.dart';
import 'package:tms_mobile/models/voyage.dart' hide Vehicle, Chargement, Dechargement;
import '../models/vehicle.dart';
import 'odoo_service_clean.dart';

class SyncService {
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  final AppDatabase _database = AppDatabase();
  final OdooService _odooService = OdooService();
  final Connectivity _connectivity = Connectivity();

  Timer? _syncTimer;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  bool _isSyncing = false;

  final StreamController<SyncEvent> _syncEventController =
      StreamController<SyncEvent>.broadcast();

  static const Duration SYNC_INTERVAL = Duration(minutes: 15);
  static const int MAX_RETRY_COUNT = 3;

  Stream<SyncEvent> get syncEventStream => _syncEventController.stream;
  bool get isSyncing => _isSyncing;

  // Expose the singleton database to avoid opening multiple instances across UI
  AppDatabase get database => _database;

  /// Initialisation du service
  Future<void> initialize() async {
    try {
      _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
        _onConnectivityChanged,
      );

      _startPeriodicSync();

      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult != ConnectivityResult.none) {
        await _performSync();
      }

      debugPrint('✅ Service de synchronisation initialisé');
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de l\'initialisation du service: $e');
      debugPrint(stack.toString());
    }
  }

  /// Démarrage de la synchronisation périodique
  void _startPeriodicSync() {
    try {
      _syncTimer?.cancel();
      _syncTimer = Timer.periodic(SYNC_INTERVAL, (_) async {
        try {
          await _performSync();
        } catch (e, stack) {
          debugPrint('❌ Erreur lors de la synchronisation périodique: $e');
          debugPrint(stack.toString());
        }
      });
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du démarrage du timer de synchronisation: $e');
      debugPrint(stack.toString());
    }
  }

  /// Gestion des changements de connectivité
  void _onConnectivityChanged(ConnectivityResult result) async {
    try {
      if (result != ConnectivityResult.none) {
        debugPrint('📶 [SYNC SERVICE] Connexion détectée, démarrage de la synchronisation automatique');
        // Vérifier qu'il y a des opérations en attente avant de synchroniser
        final pendingItems = await _database.getPendingSyncItems();
        if (pendingItems.isNotEmpty) {
          debugPrint('📤 [SYNC SERVICE] ${pendingItems.length} opération(s) en attente à synchroniser');
          // Attendre un peu pour s'assurer que la session est bien restaurée
          await Future.delayed(Duration(milliseconds: 500));
          await _performSync();
        } else {
          debugPrint('✅ [SYNC SERVICE] Aucune opération en attente, synchronisation des données distantes uniquement');
          // Même sans opérations en attente, synchroniser les données distantes
          await Future.delayed(Duration(milliseconds: 500));
          await _performSync();
        }
      } else {
        debugPrint('📵 [SYNC SERVICE] Connexion perdue, mode hors-ligne');
      }
    } catch (e, stack) {
      debugPrint('❌ [SYNC SERVICE] Erreur dans le listener de connectivité: $e');
      debugPrint(stack.toString());
    }
  }

  Future<void> performFullSync() async {
    try {
      await _performSync(forceFullSync: true);
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la synchronisation complète: $e');
      debugPrint(stack.toString());
    }
  }

  /// Synchroniser un voyage spécifique (et ses chargements/déchargements)
  Future<void> syncVoyage(int voyageId) async {
    try {
      debugPrint('🔄 [syncVoyage] Démarrage sync voyage #$voyageId');
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        debugPrint('📵 [syncVoyage] Pas de connexion - abort');
        return;
      }

      // Restaurer session si nécessaire
      if (!_odooService.isAuthenticated) {
        try {
          await _odooService.restoreSession();
        } catch (e, stack) {
          debugPrint('❌ [syncVoyage] restoreSession: $e');
          debugPrint(stack.toString());
        }
      }
      bool sessionOk = _odooService.isAuthenticated;
      if (!sessionOk) {
        try {
          sessionOk = await _odooService.checkSession();
        } catch (e, stack) {
          debugPrint('❌ [syncVoyage] checkSession: $e');
          debugPrint(stack.toString());
          sessionOk = false;
        }
      }
      if (!sessionOk) {
        debugPrint('⚠️ [syncVoyage] Session invalide');
        return;
      }

      // Uploader les opérations en attente d'abord
      try {
        debugPrint('📤 [syncVoyage] Upload opérations en attente…');
        await _syncPendingOperations();
        debugPrint('✅ [syncVoyage] Upload terminé');
      } catch (e, stack) {
        debugPrint('❌ [syncVoyage] _syncPendingOperations: $e');
        debugPrint(stack.toString());
      }

      // Re-télécharger le voyage ciblé
      try {
        debugPrint('📥 [syncVoyage] Téléchargement du voyage #$voyageId…');
        
        // Récupérer le voyage local avant de télécharger depuis Odoo
        final localVoyageData = await _database.getVoyageById(voyageId);
        
        final v = await _odooService.getVoyageById(voyageId);
        if (v != null) {
          // Si le voyage local existe et a un statut plus avancé, préserver le statut local
          if (localVoyageData != null) {
            final localStatus = localVoyageData.status;
            final remoteStatus = v.status;
            
            // Ordre de progression du workflow: planifie < en_cours < arrivee < retour < termine
            final statusOrder = {
              'planifie': 0,
              'en_cours': 1,
              'encours': 1,
              'arrivee': 2,
              'retour': 3,
              'termine': 4,
              'annule': -1,
            };
            
            final localOrder = statusOrder[localStatus] ?? 0;
            final remoteOrder = statusOrder[remoteStatus] ?? 0;
            
            // Si le statut local est plus avancé, préserver le statut local et les champs associés
            if (localOrder > remoteOrder && localOrder > 0) {
              debugPrint('🔄 [syncVoyage] Préservation du statut local: $localStatus (vs $remoteStatus)');
              
              // Créer un voyage fusionné avec le statut local mais les autres champs depuis Odoo
              final mergedVoyage = v.copyWith(
                status: localStatus,
                // Préserver aussi les dates et compteurs locaux si le statut est plus avancé
                dateArriveeReelle: localVoyageData.dateArriveeReelle ?? v.dateArriveeReelle,
                compteurRetour: localVoyageData.compteurRetour ?? v.compteurRetour,
              );
              
              await _saveVoyagesToDb([mergedVoyage]);
              debugPrint('✅ [syncVoyage] Voyage #$voyageId mis à jour (statut local préservé)');
            } else {
              // Sinon, utiliser les données d'Odoo
              await _saveVoyagesToDb([v]);
              debugPrint('✅ [syncVoyage] Voyage #$voyageId mis à jour');
            }
          } else {
            // Pas de voyage local, utiliser directement les données d'Odoo
            await _saveVoyagesToDb([v]);
            debugPrint('✅ [syncVoyage] Voyage #$voyageId mis à jour');
          }
        } else {
          debugPrint('ℹ️ [syncVoyage] Voyage #$voyageId introuvable côté serveur');
        }
      } catch (e) {
        debugPrint('❌ [syncVoyage] Erreur download voyage: $e');
      }

      // Télécharger chargements et déchargements
      try {
        debugPrint('📥 [syncVoyage] Téléchargement des chargements…');
        final ch = await _odooService.getChargements([voyageId]);
        for (final c in ch) {
          await _database.upsertChargementByServerId(c.toCompanion());
        }
        debugPrint('✅ [syncVoyage] Chargements mis à jour: ${ch.length}');
      } catch (e) {
        debugPrint('❌ [syncVoyage] Erreur download chargements: $e');
      }

      try {
        debugPrint('📥 [syncVoyage] Téléchargement des déchargements…');
        final dh = await _odooService.getDechargements([voyageId]);
        for (final d in dh) {
          await _database.upsertDechargementByServerId(d.toCompanion());
        }
        debugPrint('✅ [syncVoyage] Déchargements mis à jour: ${dh.length}');
      } catch (e) {
        debugPrint('❌ [syncVoyage] Erreur download déchargements: $e');
      }

      _notifySync(SyncEventType.progress, 'Voyage #$voyageId synchronisé');
    } catch (e, stack) {
      debugPrint('❌ [syncVoyage] Erreur fatale: $e');
      debugPrint(stack.toString());
    }
  }

  /// Exécution de la synchronisation principale
  Future<void> _performSync({bool forceFullSync = false}) async {
    if (_isSyncing) {
      debugPrint('⏳ Synchronisation déjà en cours, ignorée');
      return;
    }

    _isSyncing = true;

    try {
      _notifySync(SyncEventType.started, 'Démarrage de la synchronisation');

      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        _notifySync(SyncEventType.failed, 'Aucune connexion internet');
        return;
      }

      // Restaurer la session depuis la DB avant toute vérification
      if (!_odooService.isAuthenticated) {
        debugPrint('📱 [Sync] Restauration de la session depuis la DB...');
        await _odooService.restoreSession();
      }

      if (!_odooService.isAuthenticated) {
        // Tenter une reconnexion automatique si la session est expirée
        debugPrint('🔄 [Sync] Session expirée, tentative de reconnexion automatique...');
        final sessionValid = await _odooService.checkSession(autoReconnect: true);
        if (!sessionValid) {
          debugPrint('❌ [Sync] Impossible de restaurer la session, synchronisation annulée');
          _notifySync(SyncEventType.failed, 'Session Odoo expirée - Veuillez vous reconnecter');
          return;
        }
        debugPrint('✅ [Sync] Reconnexion automatique réussie');
      }

  debugPrint('✅ [Sync] Session valide: userId=${_odooService.userId}, sessionId=${_odooService.sessionId}');

      await _syncPendingOperations();

      // Exécuter les téléchargements et collecter l'état
      final partials = <String,String>{};
      if (forceFullSync) {
        final fullResult = await _downloadAllData();
        partials.addAll(fullResult);
      } else {
        final incResult = await _downloadUpdatedData();
        partials.addAll(incResult);
      }

      // Vérifier s'il existe des échecs partiels
      final failures = partials.entries.where((e) => e.value != 'ok').toList();
      if (failures.isEmpty) {
        _notifySync(SyncEventType.completed, 'Synchronisation réussie ✅');
      } else {
        final failedModels = failures.map((e) => '${e.key}:${e.value}').join(', ');
        _notifySync(SyncEventType.completed, 'Synchronisation partielle ⚠️ (échecs: $failedModels)');
      }
    } catch (e, stack) {
      debugPrint('❌ Erreur pendant la synchronisation: $e');
      debugPrint(stack.toString());
      _notifySync(SyncEventType.failed, 'Erreur de synchronisation: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// Synchronisation des opérations en attente
  Future<void> _syncPendingOperations() async {
    try {
      final pendingItems = await _database.getPendingSyncItems();

      if (pendingItems.isEmpty) {
        debugPrint('✅ Aucune opération en attente');
        return;
      }

      debugPrint('📤 ${pendingItems.length} opération(s) en attente à synchroniser');
      // Journaliser le détail par modèle
      final Map<String, int> byModel = {};
      for (final it in pendingItems) {
        byModel[it.modelName] = (byModel[it.modelName] ?? 0) + 1;
      }
      byModel.forEach((model, count) {
        debugPrint('📦 En attente → $model: $count');
      });

      for (final item in pendingItems) {
        try {
          await _database.updateSyncItem(
            item.toCompanion(true).copyWith(status: const Value('processing')),
          );

          bool success = false;

          switch (item.operation) {
            case 'create':
              success = await _handleCreateOperation(item);
              break;
            case 'update':
              success = await _handleUpdateOperation(item);
              break;
            case 'delete':
              success = await _handleDeleteOperation(item);
              break;
          }

          if (success) {
            await _database.updateSyncItem(
              item.toCompanion(true).copyWith(status: const Value('completed')),
            );
            debugPrint('✅ Sync OK → ${item.modelName} (${item.operation})');
          } else {
            final newRetry = item.retryCount + 1;
            if (newRetry >= MAX_RETRY_COUNT) {
              await _database.updateSyncItem(
                item.toCompanion(true).copyWith(
                  status: const Value('failed'),
                  retryCount: Value(newRetry),
                  errorMessage:
                      const Value('Nombre maximum de tentatives atteint'),
                ),
              );
              debugPrint('❌ Échec définitif → ${item.modelName} (${item.operation})');
            } else {
              await _database.updateSyncItem(
                item.toCompanion(true).copyWith(
                  status: const Value('pending'),
                  retryCount: Value(newRetry),
                ),
              );
              debugPrint('⚠️ Retry ${item.modelName} (${item.operation}) $newRetry/$MAX_RETRY_COUNT');
            }
          }
        } catch (e, stack) {
          debugPrint('❌ Erreur lors du traitement de ${item.modelName}: $e');
          debugPrint(stack.toString());
          await _database.updateSyncItem(
            item.toCompanion(true).copyWith(
              status: const Value('failed'),
              errorMessage: Value(e.toString()),
            ),
          );
        }
      }

      await _database.clearCompletedSyncItems();
    } catch (e, stack) {
      debugPrint('❌ Erreur dans _syncPendingOperations: $e');
      debugPrint(stack.toString());
    }
  }

  /// Téléchargement complet des données (séquentiel avec notification par modèle)
  Future<Map<String,String>> _downloadAllData() async {
    final results = <String,String>{};
    debugPrint('📥 Téléchargement complet depuis Odoo (séquentiel)...');
    
    // 1. Voyages
    _notifySync(SyncEventType.progress, '📦 Téléchargement des voyages...');
    final voyageResult = await _downloadVoyagesAndVehicles();
    results['voyages'] = voyageResult['voyages'] ?? 'failed';
    final voyageIds = voyageResult['voyageIds'] as List<int>? ?? [];
    _notifySync(SyncEventType.progress, '✅ Voyages téléchargés: ${voyageIds.length}');

    // 2. Véhicules
    _notifySync(SyncEventType.progress, '🚗 Téléchargement des véhicules...');
    results['vehicles'] = voyageResult['vehicles'] ?? 'failed';
    final vehicleIds = voyageResult['vehicleIds'] as List<int>? ?? [];
    _notifySync(SyncEventType.progress, '✅ Véhicules téléchargés: ${vehicleIds.length}');

    // 3. Réservations (plannings)
    _notifySync(SyncEventType.progress, '📋 Téléchargement des réservations...');
    results['reservations'] = await _downloadReservations();
    _notifySync(SyncEventType.progress, '✅ Réservations téléchargées');

    // 4. Chargements
    if (voyageIds.isNotEmpty) {
      _notifySync(SyncEventType.progress, '📦 Téléchargement des chargements...');
      results['chargements'] = await _downloadChargements(voyageIds);
      _notifySync(SyncEventType.progress, '✅ Chargements téléchargés');
    } else {
      results['chargements'] = 'skipped';
    }

    // 5. Déchargements
    if (voyageIds.isNotEmpty) {
      _notifySync(SyncEventType.progress, '📤 Téléchargement des déchargements...');
      results['dechargements'] = await _downloadDechargements(voyageIds);
      _notifySync(SyncEventType.progress, '✅ Déchargements téléchargés');
    } else {
      results['dechargements'] = 'skipped';
    }

    // 6. Documents
    if (voyageIds.isNotEmpty || vehicleIds.isNotEmpty) {
      _notifySync(SyncEventType.progress, '📄 Téléchargement des documents...');
      results['documents'] = await _downloadDocuments(voyageIds: voyageIds, vehicleIds: vehicleIds);
      _notifySync(SyncEventType.progress, '✅ Documents téléchargés');
    } else {
      results['documents'] = 'skipped';
    }

    // 7. Incidents
    _notifySync(SyncEventType.progress, '⚠️ Téléchargement des incidents...');
    results['incidents'] = await _downloadIncidents();
    _notifySync(SyncEventType.progress, '✅ Incidents téléchargés');

    // 8. Dépenses
    _notifySync(SyncEventType.progress, '💰 Téléchargement des dépenses...');
    results['depenses'] = await _downloadDepenses();
    _notifySync(SyncEventType.progress, '✅ Dépenses téléchargées');

    return results;
  }

  /// Téléchargement incrémental (séquentiel avec notification par modèle)
  Future<Map<String,String>> _downloadUpdatedData() async {
    final results = <String,String>{};
    try {
      // Vérifier la session avant chaque étape importante
      if (!_odooService.isAuthenticated) {
        await _odooService.checkSession(autoReconnect: true);
      }

      // 1) Voyages (incrémental) + véhicules associés
      _notifySync(SyncEventType.progress, '📦 Synchronisation des voyages...');
      final sinceVoyage = await _database.getMaxVoyageWriteDate();
      final vv = await _downloadVoyagesAndVehicles(since: sinceVoyage);
      results['voyages'] = vv['voyages'] ?? 'failed';
      results['vehicles'] = vv['vehicles'] ?? 'failed';
      final voyageIds = vv['voyageIds'] as List<int>? ?? [];
      final vehicleIds = vv['vehicleIds'] as List<int>? ?? [];
      _notifySync(SyncEventType.progress, '✅ Voyages mis à jour: ${voyageIds.length}');

      // 2) Réservations incrémentales
      // Vérifier la session avant cette étape (souvent la session expire ici)
      if (!_odooService.isAuthenticated) {
        await _odooService.checkSession(autoReconnect: true);
      }
      _notifySync(SyncEventType.progress, '📋 Synchronisation des réservations...');
      final sinceRes = await _database.getMaxReservationWriteDate();
      final reservations = await _odooService.getReservations(since: sinceRes);
      results['reservations'] = 'ok';
      _notifySync(SyncEventType.progress, '✅ Réservations mises à jour: ${reservations.length}');

      // 3) Chargements incrémentaux
      if (voyageIds.isNotEmpty) {
        _notifySync(SyncEventType.progress, '📦 Synchronisation des chargements...');
        final sinceCh = await _database.getMaxChargementWriteDate();
        final chargements = await _odooService.getChargements(voyageIds, since: sinceCh);
        for (final c in chargements) {
          await _database.upsertChargementByServerId(c.toCompanion());
        }
        results['chargements'] = 'ok';
        _notifySync(SyncEventType.progress, '✅ Chargements mis à jour: ${chargements.length}');
      } else {
        results['chargements'] = 'skipped';
      }

      // 4) Déchargements incrémentaux
      if (voyageIds.isNotEmpty) {
        _notifySync(SyncEventType.progress, '📤 Synchronisation des déchargements...');
        final sinceDh = await _database.getMaxDechargementWriteDate();
        final dechargements = await _odooService.getDechargements(voyageIds, since: sinceDh);
        for (final d in dechargements) {
          await _database.upsertDechargementByServerId(d.toCompanion());
        }
        results['dechargements'] = 'ok';
        _notifySync(SyncEventType.progress, '✅ Déchargements mis à jour: ${dechargements.length}');
      } else {
        results['dechargements'] = 'skipped';
      }

      // 5) Documents
      if (voyageIds.isNotEmpty || vehicleIds.isNotEmpty) {
        _notifySync(SyncEventType.progress, '📄 Synchronisation des documents...');
        results['documents'] = await _downloadDocuments(
          voyageIds: voyageIds,
          vehicleIds: vehicleIds,
        );
        _notifySync(SyncEventType.progress, '✅ Documents mis à jour');
      } else {
        results['documents'] = 'skipped';
      }

      // 6) Incidents
      // Vérifier la session avant cette étape
      if (!_odooService.isAuthenticated) {
        await _odooService.checkSession(autoReconnect: true);
      }
      _notifySync(SyncEventType.progress, '⚠️ Synchronisation des incidents...');
      results['incidents'] = await _downloadIncidents(voyageIds: voyageIds);
      _notifySync(SyncEventType.progress, '✅ Incidents mis à jour');

      // 7) Dépenses
      // Vérifier la session avant cette étape
      if (!_odooService.isAuthenticated) {
        await _odooService.checkSession(autoReconnect: true);
      }
      _notifySync(SyncEventType.progress, '💰 Synchronisation des dépenses...');
      results['depenses'] = await _downloadDepenses(voyageIds: voyageIds);
      _notifySync(SyncEventType.progress, '✅ Dépenses mises à jour');

    } catch (e, stack) {
      debugPrint('❌ Erreur téléchargement incrémental: $e');
      debugPrint(stack.toString());
    }
    return results;
  }

  /// Téléchargement des voyages et des véhicules associés
  /// Récupère automatiquement aussi les chargements, déchargements, incidents, dépenses et feedbacks
  Future<Map<String, dynamic>> _downloadVoyagesAndVehicles({DateTime? since}) async {
    final results = <String, dynamic>{'voyages': 'failed', 'vehicles': 'failed'};
    try {
      final voyages = await _odooService.getVoyages(since: since);
      debugPrint('✅ ${voyages.length} voyages récupérés');

      final Set<int> vehicleIds = {};
      final List<int> voyageIds = [];

      for (final voyage in voyages) {
        voyageIds.add(voyage.id);
        if (voyage.vehicle.id > 0) {
          vehicleIds.add(voyage.vehicle.id);
        }
      }
      
      await _saveVoyagesToDb(voyages);
      results['voyages'] = 'ok';
      
      if (vehicleIds.isNotEmpty) {
        final List<Vehicle> vehicles = await _odooService.getVehicles(vehicleIds.toList());
        await _saveVehiclesToDb(vehicles);
        results['vehicles'] = 'ok';
      } else {
        results['vehicles'] = 'skipped';
      }

      // Télécharger automatiquement les données associées aux voyages
      if (voyageIds.isNotEmpty) {
        debugPrint('📦 Téléchargement automatique des données associées aux ${voyageIds.length} voyage(s)...');
        
        // 1. Chargements
        try {
          debugPrint('📥 Téléchargement des chargements...');
          final chargements = await _odooService.getChargements(voyageIds);
          for (final chargement in chargements) {
            await _database.upsertChargementByServerId(chargement.toCompanion());
          }
          debugPrint('✅ ${chargements.length} chargement(s) téléchargé(s) et sauvegardé(s)');
          results['chargements'] = 'ok';
        } catch (e) {
          debugPrint('❌ Erreur téléchargement chargements: $e');
          results['chargements'] = 'failed';
        }

        // 2. Déchargements
        try {
          debugPrint('📥 Téléchargement des déchargements...');
          final dechargements = await _odooService.getDechargements(voyageIds);
          for (final dechargement in dechargements) {
            await _database.upsertDechargementByServerId(dechargement.toCompanion());
          }
          debugPrint('✅ ${dechargements.length} déchargement(s) téléchargé(s) et sauvegardé(s)');
          results['dechargements'] = 'ok';
        } catch (e) {
          debugPrint('❌ Erreur téléchargement déchargements: $e');
          results['dechargements'] = 'failed';
        }

        // 3. Feedbacks (pour chaque voyage)
        try {
          debugPrint('📥 Téléchargement des feedbacks...');
          int totalFeedbacks = 0;
          for (final voyageId in voyageIds) {
            final feedbacks = await _odooService.getFeedbacks(voyageId: voyageId);
            for (final feedback in feedbacks) {
              try {
                // Parser les données du feedback (même format que dans getFeedbacks)
                final contactId =
                    (feedback['contact_id'] is List &&
                        (feedback['contact_id'] as List).isNotEmpty)
                    ? (feedback['contact_id'] as List)[0] as int?
                    : feedback['contact_id'] as int?;
                final dateLivraisonStr = feedback['date_livraison'];
                final dateLivraison =
                    (dateLivraisonStr != null && dateLivraisonStr is String)
                    ? DateTime.tryParse(dateLivraisonStr)
                    : null;
                final writeDateStr = feedback['write_date'];
                final writeDate = (writeDateStr != null && writeDateStr is String)
                    ? DateTime.tryParse(writeDateStr)
                    : null;

                await _database.upsertFeedbackByServerId(
                  FeedbacksCompanion(
                    serverId: Value(feedback['id'] as int),
                    voyageId: Value(voyageId),
                    contactId: Value(contactId),
                    nom: Value(feedback['nom'] as String?),
                    telephone: Value(feedback['telephone'] as String?),
                    lieu: Value(feedback['lieu'] as String?),
                    observation: Value(feedback['observation'] as String?),
                    dateLivraison: Value(dateLivraison),
                    satisfaction: Value(feedback['satisfaction'] as String?),
                    writeDate: Value(writeDate),
                    synchronise: const Value(true),
                    active: const Value(true),
                  ),
                );
                totalFeedbacks++;
              } catch (e) {
                debugPrint('⚠️ Erreur sauvegarde feedback ${feedback['id']}: $e');
              }
            }
          }
          debugPrint('✅ $totalFeedbacks feedback(s) téléchargé(s) et sauvegardé(s)');
          results['feedbacks'] = 'ok';
        } catch (e) {
          debugPrint('❌ Erreur téléchargement feedbacks: $e');
          results['feedbacks'] = 'failed';
        }

        // 4. Incidents (filtrés par voyage_id)
        try {
          debugPrint('📥 Téléchargement des incidents...');
          final incidents = await _odooService.getIncidents(since: since, voyageIds: voyageIds);
          for (final incident in incidents) {
            await _database.upsertIncidentByServerId(incident.toCompanion());
          }
          debugPrint('✅ ${incidents.length} incident(s) téléchargé(s) et sauvegardé(s)');
          results['incidents'] = 'ok';
        } catch (e) {
          debugPrint('❌ Erreur téléchargement incidents: $e');
          results['incidents'] = 'failed';
        }

        // 5. Dépenses (filtrées par voyage_id)
        try {
          debugPrint('📥 Téléchargement des dépenses...');
          final depenses = await _odooService.getDepenses(since: since, voyageIds: voyageIds);
          for (final depense in depenses) {
            await _database.upsertDepenseByServerId(depense.toCompanion());
          }
          debugPrint('✅ ${depenses.length} dépense(s) téléchargée(s) et sauvegardée(s)');
          results['depenses'] = 'ok';
        } catch (e) {
          debugPrint('❌ Erreur téléchargement dépenses: $e');
          results['depenses'] = 'failed';
        }
      } else {
        debugPrint('⚠️ Aucun voyage à traiter, données associées ignorées');
        results['chargements'] = 'skipped';
        results['dechargements'] = 'skipped';
        results['feedbacks'] = 'skipped';
        results['incidents'] = 'skipped';
        results['depenses'] = 'skipped';
      }

      results['voyageIds'] = voyageIds;
      results['vehicleIds'] = vehicleIds.toList();
      return results;
    } catch (e, stack) {
      debugPrint('❌ Erreur globale lors du téléchargement des voyages/véhicules: $e');
      debugPrint(stack.toString());
      return results;
    }
  }

  Future<void> _saveVoyagesToDb(List<Voyage> voyages) async {
    for (final voyage in voyages) {
      try {
        final voyageCompanion = voyage.toCompanion();
        await _database.upsertVoyageByServerId(voyageCompanion);
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde voyage ${voyage.id}: $e');
      }
    }
  }

  Future<void> _saveVehiclesToDb(List<Vehicle> vehicles) async {
    for (final vehicle in vehicles) {
      try {
        final vehicleCompanion = vehicle.toCompanion();
        await _database.upsertVehicleByServerId(vehicleCompanion);
      } catch (e) {
        debugPrint('❌ Erreur sauvegarde véhicule ${vehicle.id}: $e');
      }
    }
  }

  /// Téléchargement des réservations
  Future<String> _downloadReservations() async {
    try {
      final reservations = await _odooService.getReservations();
      debugPrint('✅ ${reservations.length} réservations récupérées');
      // NOTE: OdooService.getReservations() persiste déjà les réservations en DB locale.
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des réservations: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  /// Téléchargement des chargements
  Future<String> _downloadChargements(List<int> voyageIds) async {
    try {
      final chargements = await _odooService.getChargements(voyageIds);
      debugPrint('✅ ${chargements.length} chargements récupérés');
      for (final chargement in chargements) {
        final companion = chargement.toCompanion();
        await _database.upsertChargementByServerId(companion);
      }
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des chargements: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  /// Téléchargement des déchargements
  Future<String> _downloadDechargements(List<int> voyageIds) async {
    try {
      final dechargements = await _odooService.getDechargements(voyageIds);
      debugPrint('✅ ${dechargements.length} déchargements récupérés');
      for (final dechargement in dechargements) {
        final companion = dechargement.toCompanion();
        await _database.upsertDechargementByServerId(companion);
      }
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des déchargements: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  Future<String> _downloadDocuments({List<int>? voyageIds, List<int>? vehicleIds}) async {
    try {
      final documents = await _odooService.getDocuments(voyageIds: voyageIds, vehicleIds: vehicleIds);
      debugPrint('✅ ${documents.length} documents récupérés');
      for (final doc in documents) {
        final companion = doc.toCompanion();
        await _database.upsertDocumentByServerId(companion);
      }
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des documents: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  /// Téléchargement des incidents
  Future<String> _downloadIncidents({List<int>? voyageIds}) async {
    try {
      final incidents = await _odooService.getIncidents(voyageIds: voyageIds);
      debugPrint('✅ ${incidents.length} incidents récupérés');
      for (final incident in incidents) {
        final companion = incident.toCompanion();
        await _database.upsertIncidentByServerId(companion);
      }
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des incidents: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  /// Téléchargement des dépenses
  Future<String> _downloadDepenses({List<int>? voyageIds}) async {
    try {
      final depenses = await _odooService.getDepenses(voyageIds: voyageIds);
      debugPrint('✅ ${depenses.length} dépenses récupérées');
      for (final depense in depenses) {
        final companion = depense.toCompanion();
        await _database.upsertDepenseByServerId(companion);
      }
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des dépenses: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  Future<bool> _handleCreateOperation(SyncQueueData item) async {
    try {
      final data = jsonDecode(item.data);
      switch (item.modelName) {
        case 'incident':
          debugPrint('➡️ [SYNC] Envoi incident ${item.recordId}…');
          
          // Nettoyer les données de la queue : supprimer vehicleId si null
          // (pour gérer les anciennes entrées dans la queue)
          final cleanedData = Map<String, dynamic>.from(data);
          
          // Valider les données requises
          if (cleanedData['voyageId'] == null && cleanedData['vehicleId'] == null) {
            debugPrint('❌ [SYNC] Incident doit avoir voyage_id ou vehicle_id');
            return false;
          }
          
          if (cleanedData['typeIncident'] == null) {
            debugPrint('❌ [SYNC] typeIncident manquant');
            return false;
          }
          
          if (cleanedData['gravite'] == null) {
            debugPrint('❌ [SYNC] gravite manquante');
            return false;
          }
          
          if (cleanedData['dateIncident'] == null) {
            debugPrint('❌ [SYNC] dateIncident manquante');
            return false;
          }
          
          if (cleanedData['description'] == null || cleanedData['description'].toString().isEmpty) {
            debugPrint('❌ [SYNC] description manquante');
            return false;
          }
          
          // Supprimer vehicleId si null
          if (cleanedData['vehicleId'] == null) {
            cleanedData.remove('vehicleId');
          }
          
          // Supprimer tous les autres champs null
          cleanedData.removeWhere((key, value) => value == null);
          
          debugPrint('📦 [SYNC] Payload incident: ${cleanedData.keys.join(', ')}');
          
          try {
            final success = await _odooService.createIncident(Incident.fromJson(cleanedData));
            if (success) {
              debugPrint('✅ [SYNC] Incident ${item.recordId} synchronisé avec succès');
            } else {
              debugPrint('❌ [SYNC] Incident ${item.recordId}: createIncident a retourné false');
            }
            return success;
          } catch (e) {
            debugPrint('❌ [SYNC] Erreur lors de createIncident: $e');
            return false;
          }
        case 'depense':
          debugPrint('➡️ Envoi dépense…');
          return await _odooService.createDepense(Depense.fromJson(data));
        case 'chargement':
          debugPrint('➡️ Envoi chargement…');
          // Diagnostic: log the raw queued payload and validate required fields
          debugPrint('➡️ Chargement payload (queue): $data');
          if (data['agence_id'] == null) {
            debugPrint('❌ agence_id manquant dans la payload — annulation de l\'envoi');
            return false;
          }
          if (data['date'] == null) {
            debugPrint('❌ date manquante dans la payload — annulation de l\'envoi');
            return false;
          }
          if (data['odometre'] == null) {
            debugPrint('❌ odometre manquant dans la payload — annulation de l\'envoi');
            return false;
          }
          final serverId = await _odooService.createChargement(
            voyageId: data['voyage_id'],
            produit: data['produit'],
            quantite: (data['quantite'] as num).toDouble(),
            date: DateTime.parse(data['date']),
            lieu: data['lieu'],
            unite: data['unite'] ?? data['notes'],
            odometre: data['odometre'],
            agenceId: data['agence_id'],
          );
          if (serverId != null) {
            // Mettre à jour le chargement local avec serverId et synchronise: true
            try {
              final localId = item.recordId;
              await (_database.update(_database.chargements)
                    ..where((t) => t.id.equals(localId)))
                  .write(ChargementsCompanion(
                    serverId: Value(serverId),
                    synchronise: const Value(true),
                  ));
              debugPrint('✅ Chargement local mis à jour: localId=$localId, serverId=$serverId');
            } catch (e) {
              debugPrint('⚠️ Erreur lors de la mise à jour du chargement local: $e');
            }
            return true;
          }
          return false;
        case 'dechargement':
          debugPrint('➡️ Envoi déchargement…');
          final serverId = await _odooService.createDechargement(
            voyageId: data['voyage_id'],
            produit: data['produit'],
            date: DateTime.parse(data['date']),
            lieu: data['lieu'],
            unite: data['unite'] ?? data['notes'],
            notes: data['notes'],
            odometre: data['odometre'],
            agenceId: data['agence_id'],
          );
          if (serverId != null) {
            // Mettre à jour le déchargement local avec serverId et synchronise: true
            try {
              final localId = item.recordId;
              await (_database.update(_database.dechargements)
                    ..where((t) => t.id.equals(localId)))
                  .write(DechargementsCompanion(
                    serverId: Value(serverId),
                    synchronise: const Value(true),
                  ));
              debugPrint('✅ Déchargement local mis à jour: localId=$localId, serverId=$serverId');
            } catch (e) {
              debugPrint('⚠️ Erreur lors de la mise à jour du déchargement local: $e');
            }
            return true;
          }
          return false;
        case 'feedback':
          debugPrint('➡️ Envoi feedback…');
          final int? voyageId = data['voyage_id'];
          if (voyageId == null) {
            debugPrint('❌ feedback voyage_id manquant');
            return false;
          }
          int? contactId = data['contact_id'];
          // Si non fourni par l'UI, essayer d'utiliser le partner_id de la session
          contactId ??= _odooService.partnerId;
          contactId ??= await _odooService.getUserPartnerId();
          final serverId = await _odooService.createFeedback(
            voyageId: voyageId,
            contactId: contactId,
            nom: data['nom'],
            telephone: data['telephone'],
            lieu: data['lieu'],
            observation: data['observation'],
            dateLivraison: data['date_livraison'] != null
                ? DateTime.tryParse(data['date_livraison'])
                : null,
            satisfaction: data['satisfaction'],
          );
          if (serverId != null) {
            // Mettre à jour le feedback local avec serverId et synchronise: true
            try {
              final localId = item.recordId;
              await (_database.update(_database.feedbacks)
                    ..where((t) => t.id.equals(localId)))
                  .write(FeedbacksCompanion(
                    serverId: Value(serverId),
                    synchronise: const Value(true),
                  ));
              debugPrint('✅ Feedback local mis à jour: localId=$localId, serverId=$serverId');
            } catch (e) {
              debugPrint('⚠️ Erreur lors de la mise à jour du feedback local: $e');
            }
            return true;
          }
          return false;
        default:
          debugPrint('⚠️ Modèle non supporté: ${item.modelName}');
          return false;
      }
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la création ${item.modelName}: $e');
      debugPrint(stack.toString());
      return false;
    }
  }

  Future<bool> _handleUpdateOperation(SyncQueueData item) async {
    try {
      debugPrint('⚙️ Mise à jour ${item.modelName}');
      return true;
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la mise à jour ${item.modelName}: $e');
      debugPrint(stack.toString());
      return false;
    }
  }

  Future<bool> _handleDeleteOperation(SyncQueueData item) async {
    try {
      debugPrint('🗑 Suppression ${item.modelName}');
      return true;
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la suppression ${item.modelName}: $e');
      debugPrint(stack.toString());
      return false;
    }
  }

  Future<void> addToSyncQueue({
    required String modelName,
    required int recordId,
    required String operation,
    required Map<String, dynamic> data,
  }) async {
    try {
      final item = SyncQueueCompanion(
        modelName: Value(modelName),
        recordId: Value(recordId),
        operation: Value(operation),
        data: Value(jsonEncode(data)),
        timestamp: Value(DateTime.now()),
        status: const Value('pending'),
        retryCount: const Value(0),
      );

  await _database.addToSyncQueue(item);
  debugPrint('📝 Opération $operation pour $modelName ajoutée à la queue');

      final connectivity = await _connectivity.checkConnectivity();
      if (connectivity != ConnectivityResult.none) {
        await _performSync();
      }
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de l\'ajout à la queue: $e');
      debugPrint(stack.toString());
    }
  }

  Future<SyncStatistics> getSyncStatistics() async {
    try {
      final stats = await _database.getDatabaseStatistics();
      final pending = await _database.getPendingSyncItems();
      return SyncStatistics(
        totalRecords: stats.values.fold(0, (a, b) => a + b),
        pendingSyncItems: pending.length,
        lastSyncTime: DateTime.now(),
        databaseStats: stats,
      );
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la récupération des statistiques: $e');
      debugPrint(stack.toString());
      return SyncStatistics(
        totalRecords: 0,
        pendingSyncItems: 0,
        lastSyncTime: DateTime.now(),
        databaseStats: {},
      );
    }
  }

  Future<void> clearLocalData() async {
    try {
      await _database.clearAllData();
      debugPrint('🧹 Données locales supprimées');
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du nettoyage local: $e');
      debugPrint(stack.toString());
    }
  }

  void _notifySync(SyncEventType type, String message) {
    try {
      _syncEventController.add(
        SyncEvent(type: type, message: message, timestamp: DateTime.now()),
      );
      debugPrint('🔄 Sync: $message');
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la notification de synchronisation: $e');
      debugPrint(stack.toString());
    }
  }

  void dispose() {
    try {
      _syncTimer?.cancel();
      _connectivitySubscription?.cancel();
      _syncEventController.close();
      _database.close();
      debugPrint('🛑 SyncService arrêté proprement');
    } catch (e, stack) {
      debugPrint('❌ Erreur lors de la fermeture du service: $e');
      debugPrint(stack.toString());
    }
  }
}

/// Modèles auxiliaires
class SyncEvent {
  final SyncEventType type;
  final String message;
  final DateTime timestamp;

  SyncEvent({required this.type, required this.message, required this.timestamp});
}

class SyncStatistics {
  final int totalRecords;
  final int pendingSyncItems;
  final DateTime lastSyncTime;
  final Map<String, int> databaseStats;

  SyncStatistics({
    required this.totalRecords,
    required this.pendingSyncItems,
    required this.lastSyncTime,
    required this.databaseStats,
  });
}

enum SyncEventType { started, progress, completed, failed }
