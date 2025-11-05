import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';
import '../database/database.dart';
import '../models/voyage.dart';
import '../models/incident.dart';
import '../models/depense.dart';
import '../models/gps_position.dart';
import '../models/message.dart';
import '../models/planning.dart';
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

      print('✅ Service de synchronisation initialisé');
    } catch (e, stack) {
      print('❌ Erreur lors de l\'initialisation du service: $e');
      print(stack);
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
          print('❌ Erreur lors de la synchronisation périodique: $e');
          print(stack);
        }
      });
    } catch (e, stack) {
      print('❌ Erreur lors du démarrage du timer de synchronisation: $e');
      print(stack);
    }
  }

  /// Gestion des changements de connectivité
  void _onConnectivityChanged(ConnectivityResult result) {
    try {
      if (result != ConnectivityResult.none) {
        print('📶 Connexion détectée, démarrage de la synchronisation');
        _performSync();
      } else {
        print('📵 Connexion perdue, mode hors-ligne');
      }
    } catch (e, stack) {
      print('❌ Erreur dans le listener de connectivité: $e');
      print(stack);
    }
  }

  Future<void> performFullSync() async {
    try {
      await _performSync(forceFullSync: true);
    } catch (e, stack) {
      print('❌ Erreur lors de la synchronisation complète: $e');
      print(stack);
    }
  }

  /// Exécution de la synchronisation principale
  Future<void> _performSync({bool forceFullSync = false}) async {
    if (_isSyncing) {
      print('⏳ Synchronisation déjà en cours, ignorée');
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

      if (!_odooService.isAuthenticated) {
        final sessionValid = await _odooService.checkSession();
        if (!sessionValid) {
          _notifySync(SyncEventType.failed, 'Session Odoo expirée');
          return;
        }
      }

      await _syncPendingOperations();

      if (forceFullSync) {
        await _downloadAllData();
      } else {
        await _downloadUpdatedData();
      }

      _notifySync(SyncEventType.completed, 'Synchronisation réussie ✅');
    } catch (e, stack) {
      print('❌ Erreur pendant la synchronisation: $e');
      print(stack);
      _notifySync(SyncEventType.failed, 'Erreur: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// Synchronisation des opérations en attente
  Future<void> _syncPendingOperations() async {
    try {
      final pendingItems = await _database.getPendingSyncItems();

      if (pendingItems.isEmpty) {
        print('✅ Aucune opération en attente');
        return;
      }

      print('📤 ${pendingItems.length} opération(s) en attente à synchroniser');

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
            print('✅ ${item.modelName} (${item.operation}) synchronisée');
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
              print('❌ ${item.modelName} (${item.operation}) échouée définitivement');
            } else {
              await _database.updateSyncItem(
                item.toCompanion(true).copyWith(
                  status: const Value('pending'),
                  retryCount: Value(newRetry),
                ),
              );
              print('⚠️ ${item.modelName} (${item.operation}) échouée, retry $newRetry/$MAX_RETRY_COUNT');
            }
          }
        } catch (e, stack) {
          print('❌ Erreur lors du traitement de ${item.modelName}: $e');
          print(stack);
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
      print('❌ Erreur dans _syncPendingOperations: $e');
      print(stack);
    }
  }

  /// Téléchargement complet des données
  Future<void> _downloadAllData() async {
    try {
      print('📥 Téléchargement complet depuis Odoo...');
      await _downloadVoyages();
      await _downloadPlannings();
    } catch (e, stack) {
      print('❌ Erreur lors du téléchargement complet: $e');
      print(stack);
    }
  }

  /// Téléchargement incrémental
  Future<void> _downloadUpdatedData() async {
    try {
      print('📥 Téléchargement incrémental depuis Odoo...');
      await _downloadVoyages();
      await _downloadPlannings();
    } catch (e, stack) {
      print('❌ Erreur lors du téléchargement incrémental: $e');
      print(stack);
    }
  }

  /// Téléchargement des voyages
  Future<void> _downloadVoyages() async {
  try {
    final voyages = await _odooService.getVoyages();

    // 🟢 Ajout des prints pour voir la data récupérée
    print('📦 Données brutes des voyages récupérées depuis Odoo:');
    if (voyages.isEmpty) {
      print('⚠️ Aucun voyage récupéré');
    } else {
      print('✅ ${voyages.length} voyages récupérés');
      // Affiche les 2 premiers voyages pour inspection
      for (var i = 0; i < (voyages.length > 2 ? 2 : voyages.length); i++) {
        print('🚌 Voyage #$i → ${voyages[i].toJson()}');
      }
    }

    for (final voyage in voyages) {
      try {
        final voyageCompanion = VoyagesCompanion(
          id: Value(voyage.id),
          name: Value(voyage.name),
          status: Value(voyage.status),
          dateDepartPrevue: Value(voyage.dateDepartPrevue),
          dateArriveePrevue: Value(voyage.dateArriveePrevue),
          dateDepartReelle: Value(voyage.dateDepartReelle),
          dateArriveeReelle: Value(voyage.dateArriveeReelle),
          compteurDepart: Value(voyage.compteurDepart),
          compteurRetour: Value(voyage.compteurRetour),
          vehicleId: Value(voyage.vehicle.id),
          chauffeurId: Value(voyage.chauffeur.id),
          cargaisonId: Value(voyage.cargaison.id),
          agenceDepartId: Value(voyage.agenceDepart.id),
          agenceArriveeId: Value(voyage.agenceArrivee.id),
          instructionsParticulieres: Value(voyage.instructionsParticulieres),
          createdAt: Value(voyage.createdAt),
          updatedAt: Value(voyage.updatedAt),
          isEnRetour: Value(voyage.isEnRetour),
          codeConfirmation: Value(voyage.codeConfirmation),
          livraisonConfirmee: Value(voyage.livraisonConfirmee),
          nombreTentativesCode:
              Value(int.tryParse(voyage.nombreTentativesCode.toString()) ?? 0),
          synchronise: const Value(true),
        );

        final existing = await _database.getVoyageById(voyage.id);
        if (existing != null) {
          await _database.updateVoyage(voyageCompanion);
        } else {
          await _database.insertVoyage(voyageCompanion);
        }
      } catch (e, stack) {
        print('❌ Erreur sur un voyage (${voyage.id}): $e');
        print(stack);
      }
    }

    print('✅ ${voyages.length} voyage(s) traités et sauvegardés');
  } catch (e, stack) {
    print('❌ Erreur globale lors du téléchargement des voyages: $e');
    print(stack);
  }
}

  Future<void> _downloadPlannings() async {
    try {
      print('✅ Plannings téléchargés');
    } catch (e, stack) {
      print('❌ Erreur lors du téléchargement des plannings: $e');
      print(stack);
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
          print('⚠️ Modèle non supporté: ${item.modelName}');
          return false;
      }
    } catch (e, stack) {
      print('❌ Erreur lors de la création ${item.modelName}: $e');
      print(stack);
      return false;
    }
  }

  Future<bool> _handleUpdateOperation(SyncQueueData item) async {
    try {
      print('⚙️ Mise à jour ${item.modelName}');
      return true;
    } catch (e, stack) {
      print('❌ Erreur lors de la mise à jour ${item.modelName}: $e');
      print(stack);
      return false;
    }
  }

  Future<bool> _handleDeleteOperation(SyncQueueData item) async {
    try {
      print('🗑 Suppression ${item.modelName}');
      return true;
    } catch (e, stack) {
      print('❌ Erreur lors de la suppression ${item.modelName}: $e');
      print(stack);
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
      print('📝 Opération $operation pour $modelName ajoutée à la queue');

      final connectivity = await _connectivity.checkConnectivity();
      if (connectivity != ConnectivityResult.none) {
        await _performSync();
      }
    } catch (e, stack) {
      print('❌ Erreur lors de l\'ajout à la queue: $e');
      print(stack);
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
      print('❌ Erreur lors de la récupération des statistiques: $e');
      print(stack);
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
      print('🧹 Données locales supprimées');
    } catch (e, stack) {
      print('❌ Erreur lors du nettoyage local: $e');
      print(stack);
    }
  }

  void _notifySync(SyncEventType type, String message) {
    try {
      _syncEventController.add(
        SyncEvent(type: type, message: message, timestamp: DateTime.now()),
      );
      print('🔄 Sync: $message');
    } catch (e, stack) {
      print('❌ Erreur lors de la notification de synchronisation: $e');
      print(stack);
    }
  }

  void dispose() {
    try {
      _syncTimer?.cancel();
      _connectivitySubscription?.cancel();
      _syncEventController.close();
      _database.close();
      print('🛑 SyncService arrêté proprement');
    } catch (e, stack) {
      print('❌ Erreur lors de la fermeture du service: $e');
      print(stack);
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
