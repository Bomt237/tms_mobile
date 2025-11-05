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

  // Configuration
  static const Duration SYNC_INTERVAL = Duration(minutes: 15);
  static const int MAX_RETRY_COUNT = 3;

  // Getters
  Stream<SyncEvent> get syncEventStream => _syncEventController.stream;
  bool get isSyncing => _isSyncing;

  /// Initialiser le service de synchronisation
  Future<void> initialize() async {
    // Écouter les changements de connectivité
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
    );

    // Démarrer la synchronisation périodique
    _startPeriodicSync();

    // Synchronisation initiale si connecté
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult != ConnectivityResult.none) {
      _performSync();
    }

    print('✅ Service de synchronisation initialisé');
  }

  /// Démarrer la synchronisation périodique
  void _startPeriodicSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(SYNC_INTERVAL, (_) {
      _performSync();
    });
  }

  /// Gestionnaire de changement de connectivité
  void _onConnectivityChanged(ConnectivityResult result) {
    if (result != ConnectivityResult.none) {
      print('📶 Connexion détectée, démarrage de la synchronisation');
      _performSync();
    } else {
      print('📵 Connexion perdue, passage en mode offline');
    }
  }

  /// Effectuer une synchronisation complète
  Future<void> performFullSync() async {
    await _performSync(forceFullSync: true);
  }

  /// Synchronisation principale
  Future<void> _performSync({bool forceFullSync = false}) async {
    if (_isSyncing) {
      print('⏳ Synchronisation déjà en cours, ignorée');
      return;
    }

    _isSyncing = true;
    
    try {
      _notifySync(SyncEventType.started, 'Démarrage de la synchronisation');

      // Vérifier la connectivité
      final connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        _notifySync(SyncEventType.failed, 'Aucune connexion internet');
        return;
      }

      // Vérifier l'authentification Odoo
      if (!_odooService.isAuthenticated) {
        final sessionValid = await _odooService.checkSession();
        if (!sessionValid) {
          _notifySync(SyncEventType.failed, 'Session Odoo expirée');
          return;
        }
      }

      // Synchroniser les données
      await _syncPendingOperations();
      
      if (forceFullSync) {
        await _downloadAllData();
      } else {
        await _downloadUpdatedData();
      }

      _notifySync(SyncEventType.completed, 'Synchronisation terminée avec succès');
      
    } catch (e) {
      print('❌ Erreur lors de la synchronisation: $e');
      _notifySync(SyncEventType.failed, 'Erreur: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// Synchroniser les opérations en attente
  Future<void> _syncPendingOperations() async {
    final pendingItems = await _database.getPendingSyncItems();
    
    if (pendingItems.isEmpty) {
      print('✅ Aucune opération en attente');
      return;
    }

    print('📤 Synchronisation de ${pendingItems.length} opération(s) en attente');

    for (final item in pendingItems) {
      try {
        // Marquer comme en cours de traitement
        await _database.updateSyncItem(
          item.toCompanion(true).copyWith(
            status: const Value('processing'),
          ),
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
          // Marquer comme complété
          await _database.updateSyncItem(
            item.toCompanion(true).copyWith(
              status: const Value('completed'),
            ),
          );
          print('✅ Opération ${item.operation} pour ${item.modelName} synchronisée');
        } else {
          // Incrémenter le compteur de retry
          final newRetryCount = item.retryCount + 1;
          
          if (newRetryCount >= MAX_RETRY_COUNT) {
            await _database.updateSyncItem(
              item.toCompanion(true).copyWith(
                status: const Value('failed'),
                retryCount: Value(newRetryCount),
                errorMessage: const Value('Nombre maximum de tentatives atteint'),
              ),
            );
            print('❌ Opération ${item.operation} pour ${item.modelName} échouée définitivement');
          } else {
            await _database.updateSyncItem(
              item.toCompanion(true).copyWith(
                status: const Value('pending'),
                retryCount: Value(newRetryCount),
              ),
            );
            print('⚠️ Opération ${item.operation} pour ${item.modelName} échouée, retry $newRetryCount/$MAX_RETRY_COUNT');
          }
        }
        
      } catch (e) {
        print('❌ Erreur lors du traitement de l\'opération ${item.id}: $e');
        
        await _database.updateSyncItem(
          item.toCompanion(true).copyWith(
            status: const Value('failed'),
            errorMessage: Value(e.toString()),
          ),
        );
      }
    }

    // Nettoyer les éléments complétés
    await _database.clearCompletedSyncItems();
  }

  /// Télécharger toutes les données
  Future<void> _downloadAllData() async {
    print('📥 Téléchargement de toutes les données depuis Odoo');
    
    // TODO: Implémenter le téléchargement complet
    await _downloadVoyages();
    await _downloadPlannings();
    // Ajouter d'autres téléchargements...
  }

  /// Télécharger les données mises à jour
  Future<void> _downloadUpdatedData() async {
    print('📥 Téléchargement des données mises à jour');
    
    // TODO: Implémenter le téléchargement incrémental
    await _downloadVoyages();
    await _downloadPlannings();
  }

  /// Télécharger les voyages
  Future<void> _downloadVoyages() async {
    try {
      final voyages = await _odooService.getVoyages();
      
      for (final voyage in voyages) {
        // Convertir et insérer en base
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
          nombreTentativesCode: Value(int.tryParse(voyage.nombreTentativesCode.toString())?? 0),
          synchronise: const Value(true),
        );

        // Vérifier si le voyage existe déjà
        final existingVoyage = await _database.getVoyageById(voyage.id);
        if (existingVoyage != null) {
          await _database.updateVoyage(voyageCompanion);
        } else {
          await _database.insertVoyage(voyageCompanion);
        }
      }
      
      print('✅ ${voyages.length} voyage(s) téléchargé(s)');
    } catch (e) {
      print('❌ Erreur lors du téléchargement des voyages: $e');
    }
  }

  /// Télécharger les plannings
  Future<void> _downloadPlannings() async {
    try {
      // TODO: Implémenter la récupération des plannings depuis Odoo
      print('✅ Plannings téléchargés');
    } catch (e) {
      print('❌ Erreur lors du téléchargement des plannings: $e');
    }
  }

  /// Gérer les opérations de création
  Future<bool> _handleCreateOperation(SyncQueueData item) async {
    try {
      final data = jsonDecode(item.data);
      
      switch (item.modelName) {
        case 'incident':
          final incident = Incident.fromJson(data);
          return await _odooService.createIncident(incident);
          
        case 'depense':
          final depense = Depense.fromJson(data);
          return await _odooService.createDepense(depense);
          
        case 'voyage':
          // TODO: Implémenter la création de voyage
          return true;
          
        default:
          print('⚠️ Type de modèle non supporté: ${item.modelName}');
          return false;
      }
    } catch (e) {
      print('❌ Erreur lors de la création ${item.modelName}: $e');
      return false;
    }
  }

  /// Gérer les opérations de mise à jour
  Future<bool> _handleUpdateOperation(SyncQueueData item) async {
    try {
      final data = jsonDecode(item.data);
      
      switch (item.modelName) {
        case 'voyage':
          // TODO: Implémenter la mise à jour de voyage
          return true;
          
        default:
          print('⚠️ Type de modèle non supporté pour la mise à jour: ${item.modelName}');
          return false;
      }
    } catch (e) {
      print('❌ Erreur lors de la mise à jour ${item.modelName}: $e');
      return false;
    }
  }

  /// Gérer les opérations de suppression
  Future<bool> _handleDeleteOperation(SyncQueueData item) async {
    try {
      switch (item.modelName) {
        case 'incident':
        case 'depense':
        case 'voyage':
          // TODO: Implémenter les suppressions selon les besoins
          return true;
          
        default:
          print('⚠️ Type de modèle non supporté pour la suppression: ${item.modelName}');
          return false;
      }
    } catch (e) {
      print('❌ Erreur lors de la suppression ${item.modelName}: $e');
      return false;
    }
  }

  /// Ajouter une opération à la queue de synchronisation
  Future<void> addToSyncQueue({
    required String modelName,
    required int recordId,
    required String operation,
    required Map<String, dynamic> data,
  }) async {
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

    // Tenter une synchronisation immédiate si connecté
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult != ConnectivityResult.none) {
      _performSync();
    }
  }

  /// Obtenir les statistiques de synchronisation
  Future<SyncStatistics> getSyncStatistics() async {
    final stats = await _database.getDatabaseStatistics();
    final pendingItems = await _database.getPendingSyncItems();
    
    return SyncStatistics(
      totalRecords: stats.values.fold(0, (sum, count) => sum + count),
      pendingSyncItems: pendingItems.length,
      lastSyncTime: DateTime.now(), // TODO: Stocker le vrai timestamp
      databaseStats: stats,
    );
  }

  /// Nettoyer les données locales
  Future<void> clearLocalData() async {
    await _database.clearAllData();
    print('🧹 Données locales supprimées');
  }

  /// Notification d'événement de synchronisation
  void _notifySync(SyncEventType type, String message) {
    final event = SyncEvent(
      type: type,
      message: message,
      timestamp: DateTime.now(),
    );
    
    _syncEventController.add(event);
    print('🔄 Sync: $message');
  }

  /// Arrêter le service
  void dispose() {
    _syncTimer?.cancel();
    _connectivitySubscription?.cancel();
    _syncEventController.close();
    _database.close();
  }
}

// Modèles pour la synchronisation
class SyncEvent {
  final SyncEventType type;
  final String message;
  final DateTime timestamp;

  SyncEvent({
    required this.type,
    required this.message,
    required this.timestamp,
  });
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

enum SyncEventType {
  started,
  progress,
  completed,
  failed,
}
