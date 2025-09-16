import 'package:json_annotation/json_annotation.dart';

part 'message.g.dart';

@JsonSerializable()
class Message {
  final int id;
  final int voyageId;
  final int expediteurId;
  final String expediteurNom;
  final String contenu;
  final DateTime timestamp;
  final TypeMessage type;
  final bool lu;
  final bool synchronise;
  final String? pieceJointe;
  final bool estUrgent;
  final String? reponseA;

  Message({
    required this.id,
    required this.voyageId,
    required this.expediteurId,
    required this.expediteurNom,
    required this.contenu,
    required this.timestamp,
    required this.type,
    this.lu = false,
    this.synchronise = false,
    this.pieceJointe,
    this.estUrgent = false,
    this.reponseA,
  });

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
  Map<String, dynamic> toJson() => _$MessageToJson(this);

  // Getters utilitaires
  bool get estMessageDetresse => type == TypeMessage.detresse;
  bool get estMessageInterne => type == TypeMessage.interne;
  bool get estNotification => type == TypeMessage.notification;
  bool get estReponse => reponseA != null;
  bool get estNonLu => !lu;

  String get typeDisplay {
    switch (type) {
      case TypeMessage.interne:
        return 'Message interne';
      case TypeMessage.detresse:
        return 'Détresse';
      case TypeMessage.notification:
        return 'Notification';
      default:
        return 'Inconnu';
    }
  }

  // Méthode copyWith
  Message copyWith({
    int? id,
    int? voyageId,
    int? expediteurId,
    String? expediteurNom,
    String? contenu,
    DateTime? timestamp,
    TypeMessage? type,
    bool? lu,
    bool? synchronise,
    String? pieceJointe,
    bool? estUrgent,
    String? reponseA,
  }) {
    return Message(
      id: id ?? this.id,
      voyageId: voyageId ?? this.voyageId,
      expediteurId: expediteurId ?? this.expediteurId,
      expediteurNom: expediteurNom ?? this.expediteurNom,
      contenu: contenu ?? this.contenu,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      lu: lu ?? this.lu,
      synchronise: synchronise ?? this.synchronise,
      pieceJointe: pieceJointe ?? this.pieceJointe,
      estUrgent: estUrgent ?? this.estUrgent,
      reponseA: reponseA ?? this.reponseA,
    );
  }
}

enum TypeMessage {
  interne,
  detresse,
  notification,
}
