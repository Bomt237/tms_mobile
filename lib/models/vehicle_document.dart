import 'package:json_annotation/json_annotation.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'vehicle_document.g.dart';

@JsonSerializable()
class VehicleDocument {
  final int id;
  final String name;
  @JsonKey(name: 'type_document')
  final String? typeDocument;
  final String? status;
  @JsonKey(name: 'date_emission')
  final DateTime? dateEmission;
  @JsonKey(name: 'date_expiration')
  final DateTime? dateExpiration;
  @JsonKey(name: 'vehicle_id', fromJson: _vehicleIdFromJson)
  final int? vehicleId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? delaisAlert;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool isBlocking;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? partnerId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? fichierPath;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? nomFichier;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool synchronise;

  VehicleDocument({
    required this.id,
    required this.name,
    this.typeDocument,
    this.status,
    this.dateEmission,
    this.dateExpiration,
    this.vehicleId,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.delaisAlert,
    this.isBlocking = false,
    this.partnerId,
    this.fichierPath,
    this.nomFichier,
    this.active = true,
    this.synchronise = false,
  });

  static int? _vehicleIdFromJson(dynamic vehicle) {
    if (vehicle is List && vehicle.isNotEmpty) {
      return vehicle[0] as int?;
    }
    return null;
  }

  factory VehicleDocument.fromJson(Map<String, dynamic> json) => _$VehicleDocumentFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleDocumentToJson(this);

  DocumentsCompanion toCompanion() {
    return DocumentsCompanion(
      id: Value(id),
      name: Value(name),
      typeDocument: Value(typeDocument ?? ''),
      status: Value(status ?? ''),
      dateEmission: dateEmission != null ? Value(dateEmission!) : const Value.absent(),
      dateExpiration: dateExpiration != null ? Value(dateExpiration!) : const Value.absent(),
      vehicleId: Value(vehicleId),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      delaisAlert: Value(delaisAlert ?? 0),
      isBlocking: Value(isBlocking),
      partnerId: Value(partnerId),
      fichierPath: Value(fichierPath),
      nomFichier: Value(nomFichier),
      active: Value(active),
      synchronise: Value(synchronise),
    );
  }
}
