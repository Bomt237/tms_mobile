import 'package:json_annotation/json_annotation.dart';
import 'package:tms_mobile/database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;
import 'package:tms_mobile/models/odoo_record.dart';

part 'vehicle.g.dart';

@JsonSerializable()
class Vehicle {
  final int id;
  final String name;
  @JsonKey(name: 'model_id', fromJson: OdooRecord.create)
  final OdooRecord modelId;
  @JsonKey(name: 'license_plate')
  final String? licensePlate;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool synchronise;

  Vehicle({
    required this.id,
    required this.name,
    required this.modelId,
    this.licensePlate,
    this.serverId,
    this.writeDate,
    this.active = true,
    this.synchronise = false,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleToJson(this);

  VehiclesCompanion toCompanion() {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      model: Value(modelId.name),
      licensePlate: Value(licensePlate ?? ''),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      active: Value(active),
      synchronise: Value(synchronise),
    );
  }
}
