// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chargement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Chargement _$ChargementFromJson(Map<String, dynamic> json) => Chargement(
  id: (json['id'] as num).toInt(),
  produit: json['produit'] as String?,
  quantite: (json['quantite'] as num?)?.toDouble(),
  dateChargement: json['date_chargement'] == null
      ? null
      : DateTime.parse(json['date_chargement'] as String),
  lieu: json['lieu'] as String?,
  voyageId: Chargement._voyageIdFromJson(json['voyage_id']),
);

Map<String, dynamic> _$ChargementToJson(Chargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'produit': instance.produit,
      'quantite': instance.quantite,
      'date_chargement': instance.dateChargement?.toIso8601String(),
      'lieu': instance.lieu,
      'voyage_id': instance.voyageId,
    };
