import 'package:json_annotation/json_annotation.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'dechargement.g.dart';

@JsonSerializable()
class Dechargement {
  final int id;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  final String? produit;
  final double? quantite;
  @JsonKey(name: 'date_dechargement')
  final DateTime? dateDechargement;
  final String? lieu;

  @JsonKey(name: 'voyage_id', fromJson: _voyageIdFromJson)
  final int voyageId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? notes;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool synchronise;

  Dechargement({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.produit,
    this.quantite,
    this.dateDechargement,
    this.lieu,
    required this.voyageId,
    this.notes,
    this.active = true,
    this.synchronise = false,
  });

  static int _voyageIdFromJson(dynamic voyage) {
    if (voyage is List && voyage.isNotEmpty) {
      return voyage[0] as int;
    }
    return 0;
  }

  factory Dechargement.fromJson(Map<String, dynamic> json) => _$DechargementFromJson(json);
  Map<String, dynamic> toJson() => _$DechargementToJson(this);

  DechargementsCompanion toCompanion() {
    return DechargementsCompanion(
      id: Value(id),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      produit: Value(produit ?? ''),
      quantite: Value(quantite ?? 0.0),
      dateDechargement: dateDechargement != null ? Value(dateDechargement!) : const Value.absent(),
      lieu: Value(lieu ?? ''),
      voyageId: Value(voyageId),
      notes: Value(notes),
      active: Value(active),
      synchronise: Value(synchronise),
    );
  }
}
