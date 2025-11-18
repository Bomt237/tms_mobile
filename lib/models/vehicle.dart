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
  @JsonKey(name: 'type_vehicule', defaultValue: 'camion')
  final String? typeVehicule;
  @JsonKey(name: 'type_carrosserie', defaultValue: 'plateau')
  final String? typeCarrosserie;
  @JsonKey(name: 'disponibilite', defaultValue: 'disponible')
  final String? disponibilite;
  @JsonKey(name: 'create_date', fromJson: _parseDate, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: 'write_date', fromJson: _parseDate, includeToJson: false)
  final DateTime? updatedAt;
  
  static DateTime? _parseDate(dynamic json) {
    if (json == null || json == false) return null;
    if (json is DateTime) return json;
    if (json is String) {
      try {
        return DateTime.parse(json);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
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
    this.typeVehicule,
    this.typeCarrosserie,
    this.disponibilite,
    this.createdAt,
    this.updatedAt,
    this.serverId,
    this.writeDate,
    this.active = true,
    this.synchronise = false,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleToJson(this);

  VehiclesCompanion toCompanion() {
    // Parser les dates depuis Odoo si disponibles
    DateTime? parsedCreatedAt;
    DateTime? parsedUpdatedAt;
    
    if (createdAt != null) {
      parsedCreatedAt = createdAt;
    } else if (writeDate != null) {
      parsedCreatedAt = writeDate;
    }
    
    if (updatedAt != null) {
      parsedUpdatedAt = updatedAt;
    } else if (writeDate != null) {
      parsedUpdatedAt = writeDate;
    }
    
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      model: Value(modelId.name),
      licensePlate: Value(licensePlate ?? ''),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      active: Value(active),
      synchronise: Value(synchronise),
      // Utiliser les valeurs depuis Odoo ou valeurs par défaut
      typeVehicule: Value(typeVehicule ?? 'camion'),
      typeCarrosserie: Value(typeCarrosserie ?? 'plateau'),
      disponibilite: Value(disponibilite ?? 'disponible'),
      createdAt: Value(parsedCreatedAt ?? DateTime.now()),
      updatedAt: Value(parsedUpdatedAt ?? DateTime.now()),
    );
  }
}
