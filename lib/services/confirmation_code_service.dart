import 'dart:math';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class ConfirmationCodeService {
  static final ConfirmationCodeService _instance = ConfirmationCodeService._internal();
  factory ConfirmationCodeService() => _instance;
  ConfirmationCodeService._internal();

  final StreamController<ConfirmationCodeEvent> _eventController = 
      StreamController<ConfirmationCodeEvent>.broadcast();
  
  final Map<int, DeliveryConfirmation> _activeConfirmations = {};
  final Random _random = Random();

  // Configuration
  static const int CODE_LENGTH = 5;
  static const int MAX_ATTEMPTS = 3;
  static const Duration CODE_VALIDITY_DURATION = Duration(hours: 24);

  // Getters
  Stream<ConfirmationCodeEvent> get eventStream => _eventController.stream;
  Map<int, DeliveryConfirmation> get activeConfirmations => Map.unmodifiable(_activeConfirmations);

  /// Générer un code de confirmation pour un voyage
  Future<DeliveryConfirmation> generateConfirmationCode(int voyageId) async {
    try {
      // Vérifier si un code existe déjà
      if (_activeConfirmations.containsKey(voyageId)) {
        final existing = _activeConfirmations[voyageId]!;
        if (!existing.isExpired) {
          return existing;
        }
      }

      // Générer un nouveau code à 5 chiffres
      final code = _generateRandomCode();
      
      final confirmation = DeliveryConfirmation(
        voyageId: voyageId,
        code: code,
        generatedAt: DateTime.now(),
        expiresAt: DateTime.now().add(CODE_VALIDITY_DURATION),
        status: ConfirmationStatus.pending,
        attemptCount: 0,
      );

      // Stocker le code
      _activeConfirmations[voyageId] = confirmation;
      await _saveConfirmationLocally(confirmation);

      // Notifier la génération
      _eventController.add(ConfirmationCodeEvent(
        type: EventType.codeGenerated,
        voyageId: voyageId,
        code: code,
        timestamp: DateTime.now(),
      ));

      print('✅ Code de confirmation généré pour le voyage $voyageId: $code');
      return confirmation;
    } catch (e) {
      print('❌ Erreur lors de la génération du code: $e');
      rethrow;
    }
  }

  /// Valider un code de confirmation saisi
  Future<ConfirmationResult> validateConfirmationCode(int voyageId, String inputCode) async {
    try {
      final confirmation = _activeConfirmations[voyageId];
      
      if (confirmation == null) {
        return ConfirmationResult(
          success: false,
          message: 'Aucun code de confirmation trouvé pour ce voyage',
          errorType: ConfirmationError.noCodeFound,
        );
      }

      // Vérifier si le code est expiré
      if (confirmation.isExpired) {
        return ConfirmationResult(
          success: false,
          message: 'Le code de confirmation a expiré',
          errorType: ConfirmationError.codeExpired,
        );
      }

      // Vérifier si le maximum de tentatives est atteint
      if (confirmation.attemptCount >= MAX_ATTEMPTS) {
        return ConfirmationResult(
          success: false,
          message: 'Nombre maximum de tentatives atteint',
          errorType: ConfirmationError.maxAttemptsReached,
        );
      }

      // Incrémenter le compteur de tentatives
      final updatedConfirmation = confirmation.copyWith(
        attemptCount: confirmation.attemptCount + 1,
      );
      _activeConfirmations[voyageId] = updatedConfirmation;

      // Valider le code
      if (inputCode.trim() == confirmation.code) {
        // Code correct
        final confirmedConfirmation = updatedConfirmation.copyWith(
          status: ConfirmationStatus.confirmed,
          confirmedAt: DateTime.now(),
        );
        _activeConfirmations[voyageId] = confirmedConfirmation;
        await _saveConfirmationLocally(confirmedConfirmation);

        // Notifier la confirmation
        _eventController.add(ConfirmationCodeEvent(
          type: EventType.codeConfirmed,
          voyageId: voyageId,
          code: inputCode,
          timestamp: DateTime.now(),
        ));

        return ConfirmationResult(
          success: true,
          message: 'Livraison confirmée avec succès',
          confirmation: confirmedConfirmation,
        );
      } else {
        // Code incorrect
        await _saveConfirmationLocally(updatedConfirmation);
        
        final remainingAttempts = MAX_ATTEMPTS - updatedConfirmation.attemptCount;
        
        // Notifier la tentative échouée
        _eventController.add(ConfirmationCodeEvent(
          type: EventType.codeRejected,
          voyageId: voyageId,
          code: inputCode,
          timestamp: DateTime.now(),
          message: 'Code incorrect. $remainingAttempts tentative(s) restante(s)',
        ));

        if (remainingAttempts <= 0) {
          return ConfirmationResult(
            success: false,
            message: 'Code incorrect. Nombre maximum de tentatives atteint',
            errorType: ConfirmationError.maxAttemptsReached,
          );
        }

        return ConfirmationResult(
          success: false,
          message: 'Code incorrect. $remainingAttempts tentative(s) restante(s)',
          errorType: ConfirmationError.incorrectCode,
        );
      }
    } catch (e) {
      print('❌ Erreur lors de la validation du code: $e');
      return ConfirmationResult(
        success: false,
        message: 'Erreur lors de la validation: $e',
        errorType: ConfirmationError.validationError,
      );
    }
  }

  /// Obtenir le code de confirmation pour un voyage
  DeliveryConfirmation? getConfirmationForVoyage(int voyageId) {
    return _activeConfirmations[voyageId];
  }

  /// Renouveler un code expiré
  Future<DeliveryConfirmation> renewConfirmationCode(int voyageId) async {
    // Supprimer l'ancien code
    _activeConfirmations.remove(voyageId);
    
    // Générer un nouveau code
    return await generateConfirmationCode(voyageId);
  }

  /// Annuler un code de confirmation
  Future<void> cancelConfirmationCode(int voyageId) async {
    final confirmation = _activeConfirmations[voyageId];
    if (confirmation != null) {
      final cancelledConfirmation = confirmation.copyWith(
        status: ConfirmationStatus.cancelled,
      );
      _activeConfirmations[voyageId] = cancelledConfirmation;
      await _saveConfirmationLocally(cancelledConfirmation);

      _eventController.add(ConfirmationCodeEvent(
        type: EventType.codeCancelled,
        voyageId: voyageId,
        code: confirmation.code,
        timestamp: DateTime.now(),
      ));
    }
  }

  /// Obtenir les statistiques des confirmations
  ConfirmationStatistics getStatistics() {
    final all = _activeConfirmations.values.toList();
    final pending = all.where((c) => c.status == ConfirmationStatus.pending).length;
    final confirmed = all.where((c) => c.status == ConfirmationStatus.confirmed).length;
    final expired = all.where((c) => c.isExpired).length;
    final cancelled = all.where((c) => c.status == ConfirmationStatus.cancelled).length;

    return ConfirmationStatistics(
      totalCodes: all.length,
      pendingCodes: pending,
      confirmedCodes: confirmed,
      expiredCodes: expired,
      cancelledCodes: cancelled,
    );
  }

  /// Nettoyer les codes expirés
  void cleanupExpiredCodes() {
    final expiredVoyages = <int>[];
    
    for (final entry in _activeConfirmations.entries) {
      if (entry.value.isExpired && entry.value.status != ConfirmationStatus.confirmed) {
        expiredVoyages.add(entry.key);
      }
    }
    
    for (final voyageId in expiredVoyages) {
      _activeConfirmations.remove(voyageId);
    }
    
    if (expiredVoyages.isNotEmpty) {
      print('🧹 ${expiredVoyages.length} codes de confirmation expirés nettoyés');
    }
  }

  /// Sauvegarder une confirmation localement
  Future<void> _saveConfirmationLocally(DeliveryConfirmation confirmation) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'confirmation_${confirmation.voyageId}';
      await prefs.setString(key, confirmation.toJson());
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde locale: $e');
    }
  }

  /// Charger les confirmations sauvegardées
  Future<void> loadSavedConfirmations() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys().where((key) => key.startsWith('confirmation_'));
      
      for (final key in keys) {
        final json = prefs.getString(key);
        if (json != null) {
          try {
            final confirmation = DeliveryConfirmation.fromJson(json);
            _activeConfirmations[confirmation.voyageId] = confirmation;
          } catch (e) {
            print('❌ Erreur lors du chargement de la confirmation $key: $e');
          }
        }
      }
      
      print('✅ ${_activeConfirmations.length} confirmations chargées');
    } catch (e) {
      print('❌ Erreur lors du chargement des confirmations: $e');
    }
  }

  /// Générer un code à 5 chiffres
  String _generateRandomCode() {
    final min = 10000; // Plus petit nombre à 5 chiffres
    final max = 99999; // Plus grand nombre à 5 chiffres
    return (_random.nextInt(max - min + 1) + min).toString();
  }

  /// Nettoyer les ressources
  void dispose() {
    _eventController.close();
  }
}

// Modèles de données
class DeliveryConfirmation {
  final int voyageId;
  final String code;
  final DateTime generatedAt;
  final DateTime expiresAt;
  final ConfirmationStatus status;
  final DateTime? confirmedAt;
  final int attemptCount;

  DeliveryConfirmation({
    required this.voyageId,
    required this.code,
    required this.generatedAt,
    required this.expiresAt,
    required this.status,
    this.confirmedAt,
    required this.attemptCount,
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);
  bool get isConfirmed => status == ConfirmationStatus.confirmed;
  bool get isPending => status == ConfirmationStatus.pending && !isExpired;
  
  Duration get timeUntilExpiry => expiresAt.difference(DateTime.now());
  int get remainingAttempts => ConfirmationCodeService.MAX_ATTEMPTS - attemptCount;

  DeliveryConfirmation copyWith({
    int? voyageId,
    String? code,
    DateTime? generatedAt,
    DateTime? expiresAt,
    ConfirmationStatus? status,
    DateTime? confirmedAt,
    int? attemptCount,
  }) {
    return DeliveryConfirmation(
      voyageId: voyageId ?? this.voyageId,
      code: code ?? this.code,
      generatedAt: generatedAt ?? this.generatedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      attemptCount: attemptCount ?? this.attemptCount,
    );
  }

  String toJson() {
    return '{'
        '"voyageId": $voyageId,'
        '"code": "$code",'
        '"generatedAt": "${generatedAt.toIso8601String()}",'
        '"expiresAt": "${expiresAt.toIso8601String()}",'
        '"status": "${status.name}",'
        '"confirmedAt": ${confirmedAt != null ? '"${confirmedAt!.toIso8601String()}"' : 'null'},'
        '"attemptCount": $attemptCount'
        '}';
  }

  static DeliveryConfirmation fromJson(String json) {
    // Simple JSON parsing - en production, utiliser dart:convert
    final data = json.replaceAll('{', '').replaceAll('}', '').replaceAll('"', '');
    final pairs = data.split(',');
    final map = <String, String>{};
    
    for (final pair in pairs) {
      final parts = pair.split(':');
      if (parts.length == 2) {
        map[parts[0].trim()] = parts[1].trim();
      }
    }
    
    return DeliveryConfirmation(
      voyageId: int.parse(map['voyageId']!),
      code: map['code']!,
      generatedAt: DateTime.parse(map['generatedAt']!),
      expiresAt: DateTime.parse(map['expiresAt']!),
      status: ConfirmationStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => ConfirmationStatus.pending,
      ),
      confirmedAt: map['confirmedAt'] != 'null' ? DateTime.parse(map['confirmedAt']!) : null,
      attemptCount: int.parse(map['attemptCount']!),
    );
  }
}

class ConfirmationResult {
  final bool success;
  final String message;
  final ConfirmationError? errorType;
  final DeliveryConfirmation? confirmation;

  ConfirmationResult({
    required this.success,
    required this.message,
    this.errorType,
    this.confirmation,
  });
}

class ConfirmationCodeEvent {
  final EventType type;
  final int voyageId;
  final String code;
  final DateTime timestamp;
  final String? message;

  ConfirmationCodeEvent({
    required this.type,
    required this.voyageId,
    required this.code,
    required this.timestamp,
    this.message,
  });
}

class ConfirmationStatistics {
  final int totalCodes;
  final int pendingCodes;
  final int confirmedCodes;
  final int expiredCodes;
  final int cancelledCodes;

  ConfirmationStatistics({
    required this.totalCodes,
    required this.pendingCodes,
    required this.confirmedCodes,
    required this.expiredCodes,
    required this.cancelledCodes,
  });
}

// Enums
enum ConfirmationStatus {
  pending,
  confirmed,
  expired,
  cancelled,
}

enum ConfirmationError {
  noCodeFound,
  codeExpired,
  incorrectCode,
  maxAttemptsReached,
  validationError,
}

enum EventType {
  codeGenerated,
  codeConfirmed,
  codeRejected,
  codeCancelled,
  codeExpired,
}
