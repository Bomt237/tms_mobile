// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vehicle _$VehicleFromJson(Map<String, dynamic> json) => Vehicle(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  modelId: OdooRecord.create(json['model_id']),
  licensePlate: json['license_plate'] as String?,
);

Map<String, dynamic> _$VehicleToJson(Vehicle instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'model_id': instance.modelId,
  'license_plate': instance.licensePlate,
};
