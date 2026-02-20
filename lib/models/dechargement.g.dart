// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dechargement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Dechargement _$DechargementFromJson(Map<String, dynamic> json) => Dechargement(
  id: (json['id'] as num).toInt(),
  produit: Dechargement._produitFromJson(json['instructions_particulieres']),
  quantite: (json['quantite'] as num?)?.toDouble(),
  unite: json['unite_mesure'] as String?,
  dateDechargement: json['date_dechargement'] == null
      ? null
      : DateTime.parse(json['date_dechargement'] as String),
  lieu: json['zone_dechargement'] as String?,
  voyageId: Dechargement._voyageIdFromJson(json['voyage_id']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$DechargementToJson(Dechargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructions_particulieres': instance.produit,
      'quantite': instance.quantite,
      'unite_mesure': instance.unite,
      'date_dechargement': instance.dateDechargement?.toIso8601String(),
      'zone_dechargement': instance.lieu,
      'voyage_id': instance.voyageId,
      'notes': instance.notes,
    };
