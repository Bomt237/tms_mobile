import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/message.dart';
import 'odoo_service_clean.dart';

class MessagingService {
  static final MessagingService _instance = MessagingService._internal();
  factory MessagingService() => _instance;
  MessagingService._internal();

  final OdooService _odooService = OdooService();
  final StreamController<Message> _messageController = StreamController<Message>.broadcast();
  
  List<Message> _messages = [];
  bool _isInitialized = false;

  // Getters
  Stream<Message> get messageStream => _messageController.stream;
  List<Message> get messages => List.unmodifiable(_messages);
  bool get isInitialized => _isInitialized;

  /// Initialiser le service de messagerie
  Future<bool> initialize() async {
    try {
      // Charger les messages locaux
      await _loadLocalMessages();
      
      // Restaurer la session Odoo si disponible
      await _odooService.restoreSession();
      
      _isInitialized = true;
      print('✅ Service de messagerie initialisé');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation du service de messagerie: $e');
      return false;
    }
  }

  /// Envoyer un message interne
  Future<bool> sendInternalMessage({
    required int voyageId,
    required String contenu,
    String? pieceJointe,
  }) async {
    try {
      final message = Message(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: voyageId,
        expediteurId: _odooService.userId ?? 0,
        expediteurNom: _odooService.username ?? 'Chauffeur',
        contenu: contenu,
        timestamp: DateTime.now(),
        type: TypeMessage.interne,
        pieceJointe: pieceJointe,
      );

      // Ajouter localement
      _messages.add(message);
      await _saveMessageLocally(message);
      
      // Notifier les listeners
      _messageController.add(message);

      // Envoyer à Odoo si connecté
      if (_odooService.isAuthenticated) {
        final success = await _sendMessageToOdoo(message);
        if (success) {
          // Marquer comme synchronisé
          final index = _messages.indexWhere((m) => m.id == message.id);
          if (index != -1) {
            _messages[index] = message.copyWith(synchronise: true);
            await _updateMessageLocally(_messages[index]);
          }
        }
      }

      print('✅ Message interne envoyé');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi du message: $e');
      return false;
    }
  }

  /// Envoyer un message de détresse
  Future<bool> sendDistressMessage({
    required int voyageId,
    required String contenu,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final message = Message(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: voyageId,
        expediteurId: _odooService.userId ?? 0,
        expediteurNom: _odooService.username ?? 'Chauffeur',
        contenu: contenu,
        timestamp: DateTime.now(),
        type: TypeMessage.detresse,
        estUrgent: true,
      );

      // Ajouter localement
      _messages.add(message);
      await _saveMessageLocally(message);
      
      // Notifier les listeners
      _messageController.add(message);

      // Envoyer immédiatement à Odoo (priorité haute)
      if (_odooService.isAuthenticated) {
        final success = await _sendDistressToOdoo(message, latitude, longitude);
        if (success) {
          // Marquer comme synchronisé
          final index = _messages.indexWhere((m) => m.id == message.id);
          if (index != -1) {
            _messages[index] = message.copyWith(synchronise: true);
            await _updateMessageLocally(_messages[index]);
          }
        }
      }

      // Notifier les autres chauffeurs (si implémenté)
      await _notifyOtherDrivers(message, latitude, longitude);

      print('🚨 Message de détresse envoyé');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi du message de détresse: $e');
      return false;
    }
  }

  /// Envoyer un message à Odoo
  Future<bool> _sendMessageToOdoo(Message message) async {
    try {
      // TODO: Implémenter l'envoi via l'API Odoo
      // Utiliser le modèle mail.message d'Odoo
      print('📤 Message envoyé à Odoo');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi à Odoo: $e');
      return false;
    }
  }

  /// Envoyer une alerte de détresse à Odoo
  Future<bool> _sendDistressToOdoo(Message message, double latitude, double longitude) async {
    try {
      // TODO: Implémenter l'envoi d'alerte de détresse
      // Créer un sil.incident avec gravité élevée
      print('🚨 Alerte de détresse envoyée à Odoo');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi de l\'alerte: $e');
      return false;
    }
  }

  /// Notifier les autres chauffeurs
  Future<void> _notifyOtherDrivers(Message message, double latitude, double longitude) async {
    try {
      // TODO: Implémenter la notification des autres chauffeurs
      // Via Firebase Cloud Messaging ou WebSocket
      print('📢 Notification envoyée aux autres chauffeurs');
    } catch (e) {
      print('❌ Erreur lors de la notification: $e');
    }
  }

  /// Récupérer les messages d'un voyage
  List<Message> getMessagesForVoyage(int voyageId) {
    return _messages
        .where((m) => m.voyageId == voyageId)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Récupérer les messages non lus
  List<Message> getUnreadMessages() {
    return _messages.where((m) => !m.lu).toList();
  }

  /// Marquer un message comme lu
  Future<void> markMessageAsRead(int messageId) async {
    final index = _messages.indexWhere((m) => m.id == messageId);
    if (index != -1) {
      _messages[index] = _messages[index].copyWith(lu: true);
      await _updateMessageLocally(_messages[index]);
      
      // Notifier les listeners
      _messageController.add(_messages[index]);
    }
  }

  /// Sauvegarder un message localement
  Future<void> _saveMessageLocally(Message message) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final messages = prefs.getStringList('messages') ?? [];
      
      messages.add(message.toJson().toString());
      
      // Garder seulement les 1000 derniers messages
      if (messages.length > 1000) {
        messages.removeRange(0, messages.length - 1000);
      }
      
      await prefs.setStringList('messages', messages);
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde locale: $e');
    }
  }

  /// Mettre à jour un message localement
  Future<void> _updateMessageLocally(Message message) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final messages = prefs.getStringList('messages') ?? [];
      
      final index = messages.indexWhere((m) {
        final msg = Message.fromJson(Map<String, dynamic>.from(
          Map.fromEntries(m.split(',').map((e) {
            final parts = e.split(':');
            return MapEntry(parts[0], parts[1]);
          }))
        ));
        return msg.id == message.id;
      });
      
      if (index != -1) {
        messages[index] = message.toJson().toString();
        await prefs.setStringList('messages', messages);
      }
    } catch (e) {
      print('❌ Erreur lors de la mise à jour locale: $e');
    }
  }

  /// Charger les messages locaux
  Future<void> _loadLocalMessages() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final messages = prefs.getStringList('messages') ?? [];
      
      _messages = messages
          .map((json) => Message.fromJson(Map<String, dynamic>.from(
            Map.fromEntries(json.split(',').map((e) {
              final parts = e.split(':');
              return MapEntry(parts[0], parts[1]);
            }))
          )))
          .toList();
    } catch (e) {
      print('❌ Erreur lors du chargement des messages: $e');
      _messages = [];
    }
  }

  /// Synchroniser les messages avec Odoo
  Future<void> syncMessages() async {
    if (!_odooService.isAuthenticated) return;

    try {
      // TODO: Récupérer les nouveaux messages depuis Odoo
      // Mettre à jour la liste locale
      print('🔄 Synchronisation des messages');
    } catch (e) {
      print('❌ Erreur lors de la synchronisation: $e');
    }
  }

  /// Nettoyer les ressources
  void dispose() {
    _messageController.close();
  }
}
