// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
      id: (json['id'] as num).toInt(),
      voyageId: (json['voyageId'] as num).toInt(),
      expediteurId: (json['expediteurId'] as num).toInt(),
      expediteurNom: json['expediteurNom'] as String,
      contenu: json['contenu'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: $enumDecode(_$TypeMessageEnumMap, json['type']),
      lu: json['lu'] as bool? ?? false,
      synchronise: json['synchronise'] as bool? ?? false,
      pieceJointe: json['pieceJointe'] as String?,
      estUrgent: json['estUrgent'] as bool? ?? false,
      reponseA: json['reponseA'] as String?,
    );

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
      'id': instance.id,
      'voyageId': instance.voyageId,
      'expediteurId': instance.expediteurId,
      'expediteurNom': instance.expediteurNom,
      'contenu': instance.contenu,
      'timestamp': instance.timestamp.toIso8601String(),
      'type': _$TypeMessageEnumMap[instance.type]!,
      'lu': instance.lu,
      'synchronise': instance.synchronise,
      'pieceJointe': instance.pieceJointe,
      'estUrgent': instance.estUrgent,
      'reponseA': instance.reponseA,
    };

const _$TypeMessageEnumMap = {
  TypeMessage.interne: 'interne',
  TypeMessage.detresse: 'detresse',
  TypeMessage.notification: 'notification',
};
