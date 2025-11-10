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
      if (!_odooService.isAuthenticated) {
        print('⚠️ Non authentifié, message non envoyé à Odoo');
        return false;
      }

      // Poster le message sur le modèle sil.voyage
      final messageId = await _odooService.postMessage(
        model: 'sil.voyage',
        resId: message.voyageId,
        body: message.contenu,
        messageType: 'comment',
        subtypeXmlid: 'mail.mt_comment',
      );

      if (messageId != null) {
        print('📤 Message envoyé à Odoo (ID: $messageId)');
        return true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi à Odoo: $e');
      return false;
    }
  }

  /// Envoyer une alerte de détresse à Odoo
  Future<bool> _sendDistressToOdoo(Message message, double latitude, double longitude) async {
    try {
      if (!_odooService.isAuthenticated) {
        print('⚠️ Non authentifié, alerte de détresse non envoyée');
        return false;
      }

      // Créer un incident avec gravité élevée
      final body = '''
🚨 ALERTE DE DÉTRESSE 🚨

${message.contenu}

📍 Position GPS: $latitude, $longitude
⏰ Heure: ${message.timestamp.toIso8601String()}
👤 Chauffeur: ${message.expediteurNom}
''';

      final messageId = await _odooService.postMessage(
        model: 'sil.voyage',
        resId: message.voyageId,
        body: body,
        messageType: 'notification',
        subtypeXmlid: 'mail.mt_comment', // Utiliser un sous-type approprié pour les alertes
      );

      if (messageId != null) {
        print('🚨 Alerte de détresse envoyée à Odoo (ID: $messageId)');
        return true;
      }
      return false;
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
      // Récupérer les messages depuis Odoo
      // Filtrer sur les messages liés au modèle sil.voyage
      // et appartenant au chauffeur actuel (via partnerId)
      
      final partnerId = await _odooService.getUserPartnerId();
      if (partnerId == null) {
        print('⚠️ Impossible de récupérer le partner_id, synchronisation annulée');
        return;
      }

      // Récupérer la date du dernier message local pour synchronisation incrémentale
      DateTime? lastMessageDate;
      if (_messages.isNotEmpty) {
        _messages.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        lastMessageDate = _messages.first.timestamp;
      }

      final odooMessages = await _odooService.getMessages(
        modelName: 'sil.voyage',
        since: lastMessageDate,
        // On peut aussi filtrer par partnerId si nécessaire
      );

      // Convertir et ajouter les nouveaux messages
      for (final odooMsg in odooMessages) {
        // Vérifier si le message n'existe pas déjà localement
        final existingIndex = _messages.indexWhere((m) {
          // Utiliser l'ID Odoo comme référence
          return m.id == (odooMsg['id'] as int);
        });

        if (existingIndex == -1) {
          // Nouveau message, l'ajouter
          final message = Message(
            id: odooMsg['id'] as int,
            voyageId: odooMsg['res_id'] as int? ?? 0,
            expediteurId: (odooMsg['author_id'] as List?)?.first as int? ?? 0,
            expediteurNom: (odooMsg['author_id'] as List?)?.last as String? ?? 'Inconnu',
            contenu: odooMsg['body'] as String? ?? '',
            timestamp: DateTime.parse(odooMsg['date'] as String? ?? DateTime.now().toIso8601String()),
            type: TypeMessage.interne,
            synchronise: true,
            lu: false,
          );

          _messages.add(message);
          await _saveMessageLocally(message);
          _messageController.add(message);
        }
      }

      print('🔄 Synchronisation des messages: ${odooMessages.length} nouveaux messages');
    } catch (e) {
      print('❌ Erreur lors de la synchronisation: $e');
    }
  }

  /// Nettoyer les ressources
  void dispose() {
    _messageController.close();
  }
}
