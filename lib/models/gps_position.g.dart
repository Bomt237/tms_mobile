// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gps_position.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GpsPosition _$GpsPositionFromJson(Map<String, dynamic> json) => GpsPosition(
      id: (json['id'] as num).toInt(),
      voyageId: (json['voyageId'] as num).toInt(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      altitude: (json['altitude'] as num?)?.toDouble(),
      precision: (json['precision'] as num?)?.toDouble(),
      vitesse: (json['vitesse'] as num?)?.toDouble(),
      adresse: json['adresse'] as String?,
      synchronisee: json['synchronisee'] as bool? ?? false,
      commentaire: json['commentaire'] as String?,
    );

Map<String, dynamic> _$GpsPositionToJson(GpsPosition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'voyageId': instance.voyageId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timestamp': instance.timestamp.toIso8601String(),
      'altitude': instance.altitude,
      'precision': instance.precision,
      'vitesse': instance.vitesse,
      'adresse': instance.adresse,
      'synchronisee': instance.synchronisee,
      'commentaire': instance.commentaire,
    };
