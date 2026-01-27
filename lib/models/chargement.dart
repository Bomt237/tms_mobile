import 'package:json_annotation/json_annotation.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'chargement.g.dart';

@JsonSerializable()
class Chargement {
  final int id;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  @JsonKey(name: 'instructions_particulieres', fromJson: _produitFromJson)
  final String? produit;
  final double? quantite;
  @JsonKey(name: 'date_chargement')
  final DateTime? dateChargement;
  @JsonKey(name: 'zone_chargement')
  final String? lieu;

  @JsonKey(name: 'notes')
  final String? unite; // Nouveau champ pour l'unité

  @JsonKey(name: 'voyage_id', fromJson: _voyageIdFromJson)
  final int voyageId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? notes;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool synchronise;

  Chargement({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.produit,
    this.quantite,
    this.dateChargement,
    this.lieu,
    this.unite, // Ajouté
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

  static String? _produitFromJson(dynamic json) {
    // Si instructions_particulieres est fourni, l'utiliser
    if (json != null && json is String && json.isNotEmpty) {
      return json;
    }
    // Sinon, essayer de récupérer depuis 'produit' (pour compatibilité)
    return null;
  }

  factory Chargement.fromJson(Map<String, dynamic> json) => _$ChargementFromJson(json);
  Map<String, dynamic> toJson() => _$ChargementToJson(this);

  ChargementsCompanion toCompanion() {
    return ChargementsCompanion(
      id: Value(id),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      produit: Value(produit ?? ''),
      quantite: Value(quantite ?? 0.0),
      unite: Value(unite ?? ''), // Ajouté
      dateChargement: dateChargement != null ? Value(dateChargement!) : const Value.absent(),
      lieu: Value(lieu ?? ''),
      voyageId: Value(voyageId),
      notes: Value(notes),
      active: Value(active),
      synchronise: Value(synchronise),
    );
  }
}
