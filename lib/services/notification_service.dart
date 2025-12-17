import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/document_alert_service.dart';
import '../utils/app_navigator.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  FirebaseMessaging? _firebaseMessaging;
  final DocumentAlertService _documentAlertService = DocumentAlertService();
  
  String? _fcmToken;
  bool _isInitialized = false;
  
  final StreamController<PushNotification> _notificationController = 
      StreamController<PushNotification>.broadcast();

  // Getters
  Stream<PushNotification> get notificationStream => _notificationController.stream;
  String? get fcmToken => _fcmToken;
  bool get isInitialized => _isInitialized;

  /// Initialiser le service de notifications
  Future<bool> initialize() async {
    try {
      // Ne pas bloquer l'app si Firebase n'est pas configuré
      try {
        await Firebase.initializeApp();
        _firebaseMessaging = FirebaseMessaging.instance;

        // Demander les permissions
        await _requestPermissions();

        // Configurer les handlers
        await _setupNotificationHandlers();

        // Obtenir le token FCM
        await _getFCMToken();

        // Configurer les notifications locales
        await _setupLocalNotifications();

        print('✅ Service de notifications Firebase initialisé');
      } catch (firebaseError) {
        print('⚠️ Firebase non configuré (optionnel): $firebaseError');
        // On continue sans Firebase
      }

      _isInitialized = true;
      print('✅ Service de notifications initialisé (mode base)');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation des notifications: $e');
      // Ne pas bloquer l'app si les notifications échouent
      _isInitialized = true;
      return true;
    }
  }

  /// Demander les permissions de notification
  Future<void> _requestPermissions() async {
    if (_firebaseMessaging == null) return;

    NotificationSettings settings = await _firebaseMessaging!.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('✅ Permissions de notification accordées');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print('⚠️ Permissions de notification provisoires');
    } else {
      print('❌ Permissions de notification refusées');
    }
  }

  /// Configurer les handlers de notifications
  Future<void> _setupNotificationHandlers() async {
    if (_firebaseMessaging == null) return;

    // Handler pour les notifications en arrière-plan
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Handler pour les notifications quand l'app est ouverte
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📱 Notification reçue en premier plan: ${message.notification?.title}');
      _handleForegroundMessage(message);
    });

    // Handler pour les notifications cliquées
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('🔔 Notification cliquée: ${message.notification?.title}');
      _handleNotificationTap(message);
    });

    // Vérifier si l'app a été ouverte par une notification
    RemoteMessage? initialMessage = await _firebaseMessaging!.getInitialMessage();
    if (initialMessage != null) {
      print('🚀 App ouverte par notification: ${initialMessage.notification?.title}');
      _handleNotificationTap(initialMessage);
    }
  }

  /// Obtenir le token FCM
  Future<void> _getFCMToken() async {
    if (_firebaseMessaging == null) return;

    try {
      _fcmToken = await _firebaseMessaging!.getToken();
      if (_fcmToken != null) {
        print('🔑 Token FCM: $_fcmToken');
        await _saveTokenLocally(_fcmToken!);
        
        // TODO: Envoyer le token au serveur Odoo
        await _sendTokenToServer(_fcmToken!);
      }
      
      // Écouter les mises à jour du token
      _firebaseMessaging!.onTokenRefresh.listen((String token) {
        print('🔄 Token FCM mis à jour: $token');
        _fcmToken = token;
        _saveTokenLocally(token);
        _sendTokenToServer(token);
      });
    } catch (e) {
      print('❌ Erreur lors de l\'obtention du token FCM: $e');
    }
  }

  /// Configurer les notifications locales
  Future<void> _setupLocalNotifications() async {
    // Écouter les alertes de documents
    _documentAlertService.alertStream.listen((alert) {
      if (alert.isBlocking) {
        _showLocalNotification(
          title: 'Document Expiré',
          body: 'Le document "${alert.documentName}" de ${alert.ownerName} a expiré',
          type: NotificationType.documentExpired,
          data: {'alertId': alert.id},
        );
      } else if (alert.severity == AlertSeverity.high) {
        _showLocalNotification(
          title: 'Document Expire Bientôt',
          body: 'Le document "${alert.documentName}" expire dans ${alert.daysRemaining} jour(s)',
          type: NotificationType.documentExpiring,
          data: {'alertId': alert.id},
        );
      }
    });
  }

  /// Gérer les messages en premier plan
  void _handleForegroundMessage(RemoteMessage message) {
    final notification = PushNotification(
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      dataPayload: message.data,
      receivedAt: DateTime.now(),
    );

    _notificationController.add(notification);

    // Afficher une notification locale si nécessaire
    _showLocalNotification(
      title: notification.title,
      body: notification.body,
      type: _getNotificationTypeFromData(message.data),
      data: message.data,
    );
  }

  /// Gérer le tap sur une notification
  void _handleNotificationTap(RemoteMessage message) {
    final notification = PushNotification(
      title: message.notification?.title ?? '',
      body: message.notification?.body ?? '',
      dataPayload: message.data,
      receivedAt: DateTime.now(),
      tapped: true,
    );

    _notificationController.add(notification);

    // Navigation basée sur le type de notification
    _navigateBasedOnNotification(message.data);
  }

  /// Afficher une notification locale
  void _showLocalNotification({
    required String title,
    required String body,
    required NotificationType type,
    Map<String, dynamic>? data,
  }) {
    // TODO: Implémenter avec flutter_local_notifications pour une meilleure UX
    print('📱 Notification locale: $title - $body');
  }

  /// Envoyer une notification personnalisée
  Future<void> sendCustomNotification({
    required String title,
    required String body,
    required NotificationType type,
    Map<String, dynamic>? data,
  }) async {
    final notification = PushNotification(
      title: title,
      body: body,
      dataPayload: data ?? {},
      receivedAt: DateTime.now(),
      isLocal: true,
    );

    _notificationController.add(notification);
    
    _showLocalNotification(
      title: title,
      body: body,
      type: type,
      data: data,
    );
  }

  /// Envoyer une notification de détresse
  Future<void> sendDistressNotification({
    required String chauffeurName,
    required double latitude,
    required double longitude,
    String? message,
  }) async {
    final distressMessage = message ?? 'Demande d\'aide immédiate';
    
    await sendCustomNotification(
      title: '🚨 ALERTE DÉTRESSE',
      body: '$chauffeurName: $distressMessage',
      type: NotificationType.distress,
      data: {
        'latitude': latitude,
        'longitude': longitude,
        'chauffeur': chauffeurName,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Envoyer une notification de voyage
  Future<void> sendVoyageNotification({
    required String voyageName,
    required String message,
    required NotificationType type,
  }) async {
    await sendCustomNotification(
      title: 'Voyage $voyageName',
      body: message,
      type: type,
      data: {'voyageName': voyageName},
    );
  }

  /// S'abonner à un topic
  Future<void> subscribeToTopic(String topic) async {
    if (_firebaseMessaging == null) return;
    
    try {
      await _firebaseMessaging!.subscribeToTopic(topic);
      print('✅ Abonnement au topic: $topic');
    } catch (e) {
      print('❌ Erreur abonnement topic $topic: $e');
    }
  }

  /// Se désabonner d'un topic
  Future<void> unsubscribeFromTopic(String topic) async {
    if (_firebaseMessaging == null) return;
    
    try {
      await _firebaseMessaging!.unsubscribeFromTopic(topic);
      print('✅ Désabonnement du topic: $topic');
    } catch (e) {
      print('❌ Erreur désabonnement topic $topic: $e');
    }
  }

  /// Sauvegarder le token localement
  Future<void> _saveTokenLocally(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('fcm_token', token);
    } catch (e) {
      print('❌ Erreur sauvegarde token: $e');
    }
  }

  /// Envoyer le token au serveur
  Future<void> _sendTokenToServer(String token) async {
    try {
      // TODO: Implémenter l'envoi du token à Odoo
      print('📤 Token FCM envoyé au serveur: $token');
    } catch (e) {
      print('❌ Erreur envoi token au serveur: $e');
    }
  }

  /// Obtenir le type de notification depuis les données
  NotificationType _getNotificationTypeFromData(Map<String, dynamic> data) {
    final type = data['type'] as String?;
    
    switch (type) {
      case 'voyage_started':
        return NotificationType.voyageStarted;
      case 'voyage_completed':
        return NotificationType.voyageCompleted;
      case 'document_expired':
        return NotificationType.documentExpired;
      case 'document_expiring':
        return NotificationType.documentExpiring;
      case 'distress':
        return NotificationType.distress;
      case 'message':
        return NotificationType.message;
      case 'planning_updated':
        return NotificationType.planningUpdated;
      default:
        return NotificationType.general;
    }
  }

  /// Navigation basée sur la notification
  void _navigateBasedOnNotification(Map<String, dynamic> data) {
    final type = _getNotificationTypeFromData(data);
    
    switch (type) {
      case NotificationType.documentExpired:
      case NotificationType.documentExpiring:
        // Naviguer vers l'écran des documents
        print('🧭 Navigation vers les documents');
        break;
        
      case NotificationType.voyageStarted:
      case NotificationType.voyageCompleted:
        // Naviguer vers les détails du voyage
        final voyageId = data['voyageId'];
        print('🧭 Navigation vers le voyage $voyageId');
        break;
        
      case NotificationType.planningUpdated:
        // Naviguer vers le planning
        print('🧭 Navigation vers le planning');
        break;
        
      case NotificationType.distress:
        // Naviguer vers la carte avec la position
        final latitude = data['latitude'];
        final longitude = data['longitude'];
        print('🧭 Navigation vers la carte: $latitude, $longitude');
        break;
        
      case NotificationType.message:
        // Naviguer vers la messagerie
        try {
          appNavigatorKey.currentState?.pushNamed('/messagerie');
        } catch (e) {
          print('⚠️ Navigation messagerie impossible: $e');
        }
        break;
        
      default:
        print('🧭 Navigation par défaut');
        break;
    }
  }

  /// Nettoyer les ressources
  void dispose() {
    _notificationController.close();
  }
}

// Handler de notification en arrière-plan (fonction globale)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('📱 Notification en arrière-plan: ${message.notification?.title}');
}

// Modèles de données
class PushNotification {
  final String title;
  final String body;
  final Map<String, dynamic> dataPayload;
  final DateTime receivedAt;
  final bool tapped;
  final bool isLocal;

  PushNotification({
    required this.title,
    required this.body,
    required this.dataPayload,
    required this.receivedAt,
    this.tapped = false,
    this.isLocal = false,
  });
}

enum NotificationType {
  general,
  voyageStarted,
  voyageCompleted,
  documentExpired,
  documentExpiring,
  distress,
  message,
  planningUpdated,
  maintenanceReminder,
}
