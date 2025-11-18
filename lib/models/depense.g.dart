// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'depense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Depense _$DepenseFromJson(Map<String, dynamic> json) => Depense(
  id: (json['id'] as num).toInt(),
  voyageId: (json['voyageId'] as num?)?.toInt(),
  vehicleId: (json['vehicleId'] as num?)?.toInt(),
  typeDepense: $enumDecode(_$TypesDepenseEnumMap, json['typeDepense']),
  dateDepense: DateTime.parse(json['dateDepense'] as String),
  montantHt: (json['montantHt'] as num).toDouble(),
  description: json['description'] as String,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  litreCarburant: (json['litreCarburant'] as num?)?.toDouble(),
  odometreCarburant: (json['odometreCarburant'] as num?)?.toInt(),
  observations: json['observations'] as String?,
  synchronisee: json['synchronisee'] as bool? ?? false,
  photoPath: json['photoPath'] as String?,
);

Map<String, dynamic> _$DepenseToJson(Depense instance) => <String, dynamic>{
  'id': instance.id,
  'voyageId': instance.voyageId,
  'vehicleId': instance.vehicleId,
  'typeDepense': _$TypesDepenseEnumMap[instance.typeDepense]!,
  'dateDepense': instance.dateDepense.toIso8601String(),
  'montantHt': instance.montantHt,
  'description': instance.description,
  'status': instance.status,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'litreCarburant': instance.litreCarburant,
  'odometreCarburant': instance.odometreCarburant,
  'observations': instance.observations,
  'synchronisee': instance.synchronisee,
  'photoPath': instance.photoPath,
};

const _$TypesDepenseEnumMap = {
  TypesDepense.carburant: 'carburant',
  TypesDepense.peage: 'peage',
  TypesDepense.parking: 'parking',
  TypesDepense.maintenance: 'maintenance',
  TypesDepense.repas: 'repas',
  TypesDepense.hebergement: 'hebergement',
  TypesDepense.telephone: 'telephone',
  TypesDepense.facture_transporteur: 'facture_transporteur',
  TypesDepense.commission_transporteur: 'commission_transporteur',
  TypesDepense.assurance_transporteur: 'assurance_transporteur',
  TypesDepense.autre: 'autre',
};

MaintenanceOperation _$MaintenanceOperationFromJson(
  Map<String, dynamic> json,
) => MaintenanceOperation(
  id: (json['id'] as num).toInt(),
  voyageId: (json['voyageId'] as num).toInt(),
  typeIntervention: json['typeIntervention'] as String,
  description: json['description'] as String,
  coutEstime: (json['coutEstime'] as num).toDouble(),
  coutReel: (json['coutReel'] as num?)?.toDouble(),
  dateIntervention: DateTime.parse(json['dateIntervention'] as String),
  piecesChangees: (json['piecesChangees'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  observations: json['observations'] as String?,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$MaintenanceOperationToJson(
  MaintenanceOperation instance,
) => <String, dynamic>{
  'id': instance.id,
  'voyageId': instance.voyageId,
  'typeIntervention': instance.typeIntervention,
  'description': instance.description,
  'coutEstime': instance.coutEstime,
  'coutReel': instance.coutReel,
  'dateIntervention': instance.dateIntervention.toIso8601String(),
  'piecesChangees': instance.piecesChangees,
  'observations': instance.observations,
  'status': instance.status,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
