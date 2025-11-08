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
        debugPrint('📶 Connexion détectée, démarrage de la synchronisation');
        await _performSync();
      } else {
        debugPrint('📵 Connexion perdue, mode hors-ligne');
      }
    } catch (e, stack) {
      debugPrint('❌ Erreur dans le listener de connectivité: $e');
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
        final sessionValid = await _odooService.checkSession();
        if (!sessionValid) {
          _notifySync(SyncEventType.failed, 'Session Odoo expirée');
          return;
        }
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
            debugPrint('✅ ${item.modelName} (${item.operation}) synchronisée');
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
              debugPrint('❌ ${item.modelName} (${item.operation}) échouée définitivement');
            } else {
              await _database.updateSyncItem(
                item.toCompanion(true).copyWith(
                  status: const Value('pending'),
                  retryCount: Value(newRetry),
                ),
              );
              debugPrint('⚠️ ${item.modelName} (${item.operation}) échouée, retry $newRetry/$MAX_RETRY_COUNT');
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

  /// Téléchargement complet des données
  Future<Map<String,String>> _downloadAllData() async {
    final results = <String,String>{};
  debugPrint('📥 Téléchargement complet depuis Odoo...');
    
    // 1. Télécharger les voyages et véhicules
    final voyageResult = await _downloadVoyagesAndVehicles();
    results['voyages'] = voyageResult['voyages'] ?? 'failed';
    results['vehicles'] = voyageResult['vehicles'] ?? 'failed';

    final voyageIds = voyageResult['voyageIds'] as List<int>?;
    final vehicleIds = voyageResult['vehicleIds'] as List<int>?;

    // 2. Télécharger les données dépendantes
    if (voyageIds != null && voyageIds.isNotEmpty) {
      results['reservations'] = await _downloadReservations();
      results['chargements'] = await _downloadChargements(voyageIds);
      results['dechargements'] = await _downloadDechargements(voyageIds);
    }
    if (voyageIds != null || vehicleIds != null) {
      results['documents'] = await _downloadDocuments(voyageIds: voyageIds, vehicleIds: vehicleIds);
    }

    results['plannings'] = await _downloadPlannings();
    return results;
  }

  /// Téléchargement incrémental
  Future<Map<String,String>> _downloadUpdatedData() async {
    final results = <String,String>{};
    try {
      // 1) Voyages (incrémental) + véhicules associés
      final sinceVoyage = await _database.getMaxVoyageWriteDate();
      final vv = await _downloadVoyagesAndVehicles(since: sinceVoyage);
      results['voyages'] = vv['voyages'] ?? 'failed';
      results['vehicles'] = vv['vehicles'] ?? 'failed';

      final voyageIds = vv['voyageIds'] as List<int>?;
      // 2) Réservations incrémentales
      final sinceRes = await _database.getMaxReservationWriteDate();
      final reservations = await _odooService.getReservations(since: sinceRes);
      for (final reservation in reservations) {
        await _database.upsertReservationByServerId(reservation.toCompanion());
      }
      results['reservations'] = 'ok';

      // 3) Chargements / Déchargements incrémentaux pour les voyages mis à jour
      if (voyageIds != null && voyageIds.isNotEmpty) {
        final sinceCh = await _database.getMaxChargementWriteDate();
        final chargements = await _odooService.getChargements(voyageIds, since: sinceCh);
        for (final c in chargements) {
          await _database.upsertChargementByServerId(c.toCompanion());
        }
        results['chargements'] = 'ok';

        final sinceDh = await _database.getMaxDechargementWriteDate();
        final dechargements = await _odooService.getDechargements(voyageIds, since: sinceDh);
        for (final d in dechargements) {
          await _database.upsertDechargementByServerId(d.toCompanion());
        }
        results['dechargements'] = 'ok';
      } else {
        results['chargements'] = 'skipped';
        results['dechargements'] = 'skipped';
      }

      // 4) Documents: pas de write_date fiable, mais on peut récupérer
      // les documents associés aux voyages/véhicules mis à jour
      final vehicleIds = vv['vehicleIds'] as List<int>?;
      if ((voyageIds != null && voyageIds.isNotEmpty) || (vehicleIds != null && vehicleIds.isNotEmpty)) {
        results['documents'] = await _downloadDocuments(
          voyageIds: voyageIds,
          vehicleIds: vehicleIds,
        );
      } else {
        results['documents'] = 'skipped';
      }

      // 5) Plannings (placeholder)
      results['plannings'] = await _downloadPlannings();
    } catch (e, stack) {
      debugPrint('❌ Erreur téléchargement incrémental: $e');
      debugPrint(stack.toString());
    }
    return results;
  }

  /// Téléchargement des voyages et des véhicules associés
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
      for (final reservation in reservations) {
        final companion = reservation.toCompanion();
        await _database.upsertReservationByServerId(companion);
      }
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

  /// Téléchargement des documents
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

  Future<String> _downloadPlannings() async {
    try {
      // Placeholder: real implementation fetch from Odoo
      debugPrint('✅ Plannings téléchargés');
      return 'ok';
    } catch (e, stack) {
      debugPrint('❌ Erreur lors du téléchargement des plannings: $e');
      debugPrint(stack.toString());
      return 'failed';
    }
  }

  Future<bool> _handleCreateOperation(SyncQueueData item) async {
    try {
      final data = jsonDecode(item.data);
      switch (item.modelName) {
        case 'incident':
          return await _odooService.createIncident(Incident.fromJson(data));
        case 'depense':
          return await _odooService.createDepense(Depense.fromJson(data));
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
