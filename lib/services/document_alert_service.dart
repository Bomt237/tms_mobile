import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/voyage.dart';

class DocumentAlertService {
  static final DocumentAlertService _instance = DocumentAlertService._internal();
  factory DocumentAlertService() => _instance;
  DocumentAlertService._internal();

  Timer? _alertTimer;
  final StreamController<DocumentAlert> _alertController = StreamController<DocumentAlert>.broadcast();
  
  List<DocumentAlert> _activeAlerts = [];
  Map<String, int> _alertSettings = {
    'delai_5_jours': 5,
    'delai_10_jours': 10,
    'delai_15_jours': 15,
    'delai_30_jours': 30,
  };

  // Getters
  Stream<DocumentAlert> get alertStream => _alertController.stream;
  List<DocumentAlert> get activeAlerts => List.unmodifiable(_activeAlerts);
  Map<String, int> get alertSettings => Map.unmodifiable(_alertSettings);

  /// Initialiser le service d'alertes
  Future<void> initialize() async {
    await _loadAlertSettings();
    _startAlertMonitoring();
    print('✅ Service d\'alertes de documents initialisé');
  }

  /// Démarrer la surveillance des alertes
  void _startAlertMonitoring() {
    _alertTimer?.cancel();
    _alertTimer = Timer.periodic(Duration(hours: 1), (_) {
      _checkAllDocuments();
    });
    
    // Vérification immédiate
    _checkAllDocuments();
  }

  /// Vérifier tous les documents
  void _checkAllDocuments() {
    // Cette méthode sera appelée avec les documents depuis l'AppProvider
    // Pour l'instant, c'est une méthode placeholder
  }

  /// Vérifier les documents d'un véhicule
  void checkVehicleDocuments(Vehicle vehicle) {
    for (final document in vehicle.documents) {
      _checkDocument(document, 'Véhicule ${vehicle.name}');
    }
  }

  /// Vérifier les documents d'un chauffeur
  void checkDriverDocuments(Chauffeur chauffeur) {
    for (final document in chauffeur.documents) {
      _checkDocument(document, 'Chauffeur ${chauffeur.name}');
    }
  }

  /// Vérifier un document spécifique
  void _checkDocument(Document document, String ownerName) {
    final maintenant = DateTime.now();
    final joursRestants = document.dateExpiration.difference(maintenant).inDays;
    
    DocumentAlert? alert;
    
    if (document.estExpire) {
      // Document expiré
      alert = DocumentAlert(
        id: 'expired_${document.id}',
        documentId: document.id,
        documentName: document.name,
        ownerName: ownerName,
        type: AlertType.expired,
        severity: AlertSeverity.critical,
        message: 'Le document "${document.name}" de $ownerName a expiré',
        expirationDate: document.dateExpiration,
        daysRemaining: joursRestants,
        isBlocking: true, // Les documents expirés bloquent les missions
        createdAt: maintenant,
      );
    } else if (joursRestants <= _alertSettings['delai_5_jours']!) {
      // Expire dans moins de 5 jours
      alert = DocumentAlert(
        id: 'warning_5_${document.id}',
        documentId: document.id,
        documentName: document.name,
        ownerName: ownerName,
        type: AlertType.expiringSoon,
        severity: AlertSeverity.high,
        message: 'Le document "${document.name}" de $ownerName expire dans $joursRestants jour(s)',
        expirationDate: document.dateExpiration,
        daysRemaining: joursRestants,
        isBlocking: joursRestants <= 0,
        createdAt: maintenant,
      );
    } else if (joursRestants <= _alertSettings['delai_10_jours']!) {
      // Expire dans moins de 10 jours
      alert = DocumentAlert(
        id: 'warning_10_${document.id}',
        documentId: document.id,
        documentName: document.name,
        ownerName: ownerName,
        type: AlertType.expiringSoon,
        severity: AlertSeverity.medium,
        message: 'Le document "${document.name}" de $ownerName expire dans $joursRestants jour(s)',
        expirationDate: document.dateExpiration,
        daysRemaining: joursRestants,
        isBlocking: false,
        createdAt: maintenant,
      );
    } else if (joursRestants <= _alertSettings['delai_30_jours']!) {
      // Expire dans moins de 30 jours
      alert = DocumentAlert(
        id: 'info_30_${document.id}',
        documentId: document.id,
        documentName: document.name,
        ownerName: ownerName,
        type: AlertType.reminder,
        severity: AlertSeverity.low,
        message: 'Le document "${document.name}" de $ownerName expire dans $joursRestants jour(s)',
        expirationDate: document.dateExpiration,
        daysRemaining: joursRestants,
        isBlocking: false,
        createdAt: maintenant,
      );
    }
    
    if (alert != null) {
      _addOrUpdateAlert(alert);
    }
  }

  /// Ajouter ou mettre à jour une alerte
  void _addOrUpdateAlert(DocumentAlert alert) {
    final existingIndex = _activeAlerts.indexWhere((a) => a.id == alert.id);
    
    if (existingIndex != -1) {
      _activeAlerts[existingIndex] = alert;
    } else {
      _activeAlerts.add(alert);
    }
    
    // Notifier les listeners
    _alertController.add(alert);
    
    // Trier les alertes par sévérité et date
    _activeAlerts.sort((a, b) {
      final severityComparison = b.severity.priority.compareTo(a.severity.priority);
      if (severityComparison != 0) return severityComparison;
      return a.daysRemaining.compareTo(b.daysRemaining);
    });
  }

  /// Marquer une alerte comme lue
  void markAlertAsRead(String alertId) {
    final index = _activeAlerts.indexWhere((a) => a.id == alertId);
    if (index != -1) {
      _activeAlerts[index] = _activeAlerts[index].copyWith(isRead: true);
    }
  }

  /// Supprimer une alerte
  void dismissAlert(String alertId) {
    _activeAlerts.removeWhere((a) => a.id == alertId);
  }

  /// Vérifier si des documents bloquants existent
  bool hasBlockingAlerts() {
    return _activeAlerts.any((alert) => alert.isBlocking && !alert.isRead);
  }

  /// Obtenir les alertes bloquantes
  List<DocumentAlert> getBlockingAlerts() {
    return _activeAlerts.where((alert) => alert.isBlocking && !alert.isRead).toList();
  }

  /// Obtenir les alertes par sévérité
  List<DocumentAlert> getAlertsBySeverity(AlertSeverity severity) {
    return _activeAlerts.where((alert) => alert.severity == severity).toList();
  }

  /// Obtenir les alertes non lues
  List<DocumentAlert> getUnreadAlerts() {
    return _activeAlerts.where((alert) => !alert.isRead).toList();
  }

  /// Configurer les délais d'alerte
  Future<void> updateAlertSettings(Map<String, int> newSettings) async {
    _alertSettings = Map.from(newSettings);
    await _saveAlertSettings();
    
    // Relancer la vérification avec les nouveaux paramètres
    _checkAllDocuments();
  }

  /// Sauvegarder les paramètres d'alerte
  Future<void> _saveAlertSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final entry in _alertSettings.entries) {
        await prefs.setInt('alert_${entry.key}', entry.value);
      }
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres d\'alerte: $e');
    }
  }

  /// Charger les paramètres d'alerte
  Future<void> _loadAlertSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final key in _alertSettings.keys) {
        final value = prefs.getInt('alert_$key');
        if (value != null) {
          _alertSettings[key] = value;
        }
      }
    } catch (e) {
      print('❌ Erreur lors du chargement des paramètres d\'alerte: $e');
    }
  }

  /// Nettoyer les alertes expirées
  void cleanupOldAlerts() {
    final cutoffDate = DateTime.now().subtract(Duration(days: 7));
    _activeAlerts.removeWhere((alert) => 
      alert.isRead && alert.createdAt.isBefore(cutoffDate)
    );
  }

  /// Obtenir les statistiques des alertes
  AlertStatistics getAlertStatistics() {
    final unread = getUnreadAlerts().length;
    final blocking = getBlockingAlerts().length;
    final critical = getAlertsBySeverity(AlertSeverity.critical).length;
    final high = getAlertsBySeverity(AlertSeverity.high).length;
    final medium = getAlertsBySeverity(AlertSeverity.medium).length;
    final low = getAlertsBySeverity(AlertSeverity.low).length;
    
    return AlertStatistics(
      totalAlerts: _activeAlerts.length,
      unreadAlerts: unread,
      blockingAlerts: blocking,
      criticalAlerts: critical,
      highAlerts: high,
      mediumAlerts: medium,
      lowAlerts: low,
    );
  }

  /// Nettoyer les ressources
  void dispose() {
    _alertTimer?.cancel();
    _alertController.close();
  }
}

// Modèles pour les alertes
class DocumentAlert {
  final String id;
  final int documentId;
  final String documentName;
  final String ownerName;
  final AlertType type;
  final AlertSeverity severity;
  final String message;
  final DateTime expirationDate;
  final int daysRemaining;
  final bool isBlocking;
  final bool isRead;
  final DateTime createdAt;

  DocumentAlert({
    required this.id,
    required this.documentId,
    required this.documentName,
    required this.ownerName,
    required this.type,
    required this.severity,
    required this.message,
    required this.expirationDate,
    required this.daysRemaining,
    required this.isBlocking,
    this.isRead = false,
    required this.createdAt,
  });

  DocumentAlert copyWith({
    String? id,
    int? documentId,
    String? documentName,
    String? ownerName,
    AlertType? type,
    AlertSeverity? severity,
    String? message,
    DateTime? expirationDate,
    int? daysRemaining,
    bool? isBlocking,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return DocumentAlert(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      documentName: documentName ?? this.documentName,
      ownerName: ownerName ?? this.ownerName,
      type: type ?? this.type,
      severity: severity ?? this.severity,
      message: message ?? this.message,
      expirationDate: expirationDate ?? this.expirationDate,
      daysRemaining: daysRemaining ?? this.daysRemaining,
      isBlocking: isBlocking ?? this.isBlocking,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum AlertType {
  expired,
  expiringSoon,
  reminder,
}

enum AlertSeverity {
  critical,
  high,
  medium,
  low,
}

extension AlertSeverityExtension on AlertSeverity {
  int get priority {
    switch (this) {
      case AlertSeverity.critical:
        return 4;
      case AlertSeverity.high:
        return 3;
      case AlertSeverity.medium:
        return 2;
      case AlertSeverity.low:
        return 1;
    }
  }

  String get displayName {
    switch (this) {
      case AlertSeverity.critical:
        return 'Critique';
      case AlertSeverity.high:
        return 'Élevée';
      case AlertSeverity.medium:
        return 'Moyenne';
      case AlertSeverity.low:
        return 'Faible';
    }
  }

  Color get color {
    switch (this) {
      case AlertSeverity.critical:
        return Colors.red;
      case AlertSeverity.high:
        return Colors.orange;
      case AlertSeverity.medium:
        return Colors.yellow;
      case AlertSeverity.low:
        return Colors.blue;
    }
  }

  IconData get icon {
    switch (this) {
      case AlertSeverity.critical:
        return Icons.error;
      case AlertSeverity.high:
        return Icons.warning;
      case AlertSeverity.medium:
        return Icons.info;
      case AlertSeverity.low:
        return Icons.notifications;
    }
  }
}

class AlertStatistics {
  final int totalAlerts;
  final int unreadAlerts;
  final int blockingAlerts;
  final int criticalAlerts;
  final int highAlerts;
  final int mediumAlerts;
  final int lowAlerts;

  AlertStatistics({
    required this.totalAlerts,
    required this.unreadAlerts,
    required this.blockingAlerts,
    required this.criticalAlerts,
    required this.highAlerts,
    required this.mediumAlerts,
    required this.lowAlerts,
  });
}
