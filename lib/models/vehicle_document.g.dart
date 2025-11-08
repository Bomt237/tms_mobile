// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDocument _$VehicleDocumentFromJson(Map<String, dynamic> json) =>
    VehicleDocument(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      typeDocument: json['type_document'] as String?,
      status: json['status'] as String?,
      dateEmission: json['date_emission'] == null
          ? null
          : DateTime.parse(json['date_emission'] as String),
      dateExpiration: json['date_expiration'] == null
          ? null
          : DateTime.parse(json['date_expiration'] as String),
      vehicleId: VehicleDocument._vehicleIdFromJson(json['vehicle_id']),
    );

Map<String, dynamic> _$VehicleDocumentToJson(VehicleDocument instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type_document': instance.typeDocument,
      'status': instance.status,
      'date_emission': instance.dateEmission?.toIso8601String(),
      'date_expiration': instance.dateExpiration?.toIso8601String(),
      'vehicle_id': instance.vehicleId,
    };
