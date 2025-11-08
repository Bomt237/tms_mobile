// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dechargement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Dechargement _$DechargementFromJson(Map<String, dynamic> json) => Dechargement(
  id: (json['id'] as num).toInt(),
  produit: json['produit'] as String?,
  quantite: (json['quantite'] as num?)?.toDouble(),
  dateDechargement: json['date_dechargement'] == null
      ? null
      : DateTime.parse(json['date_dechargement'] as String),
  lieu: json['lieu'] as String?,
  voyageId: Dechargement._voyageIdFromJson(json['voyage_id']),
);

Map<String, dynamic> _$DechargementToJson(Dechargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'produit': instance.produit,
      'quantite': instance.quantite,
      'date_dechargement': instance.dateDechargement?.toIso8601String(),
      'lieu': instance.lieu,
      'voyage_id': instance.voyageId,
    };
