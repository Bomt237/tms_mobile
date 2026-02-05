// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chargement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Chargement _$ChargementFromJson(Map<String, dynamic> json) => Chargement(
  id: (json['id'] as num).toInt(),
  produit: Chargement._produitFromJson(json['instructions_particulieres']),
  quantite: (json['quantite'] as num?)?.toDouble(),
  dateChargement: json['date_chargement'] == null
      ? null
      : DateTime.parse(json['date_chargement'] as String),
  lieu: json['zone_chargement'] as String?,
  unite: json['unite_mesure'] as String?,
  voyageId: Chargement._voyageIdFromJson(json['voyage_id']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$ChargementToJson(Chargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructions_particulieres': instance.produit,
      'quantite': instance.quantite,
      'date_chargement': instance.dateChargement?.toIso8601String(),
      'zone_chargement': instance.lieu,
      'unite_mesure': instance.unite,
      'voyage_id': instance.voyageId,
      'notes': instance.notes,
    };
