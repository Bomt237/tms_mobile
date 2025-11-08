import 'package:json_annotation/json_annotation.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'reservation.g.dart';

@JsonSerializable()
class Reservation {
  final int id;
  final String name;
  final String? status;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? notes;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? notesPlanification;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool synchronise;
  
  // Odoo sends this as [id, name]
  @JsonKey(name: 'voyage_id', fromJson: _voyageIdFromJson)
  final int voyageId;

  Reservation({
    required this.id,
    required this.name,
    this.status,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.notes,
    this.notesPlanification,
    this.active = true,
    this.synchronise = false,
    required this.voyageId,
  });

  static int _voyageIdFromJson(dynamic voyage) {
    if (voyage is List && voyage.isNotEmpty) {
      return voyage[0] as int;
    }
    return 0;
  }

  factory Reservation.fromJson(Map<String, dynamic> json) => _$ReservationFromJson(json);
  Map<String, dynamic> toJson() => _$ReservationToJson(this);

  ReservationsCompanion toCompanion() {
    return ReservationsCompanion(
      id: Value(id),
      name: Value(name),
      status: Value(status ?? ''),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      notes: Value(notes),
      notesPlanification: Value(notesPlanification),
      active: Value(active),
      synchronise: Value(synchronise),
      voyageId: Value(voyageId),
    );
  }
}
