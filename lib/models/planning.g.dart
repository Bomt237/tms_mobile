// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planning.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Planning _$PlanningFromJson(Map<String, dynamic> json) => Planning(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      status: $enumDecode(_$StatusPlanningEnumMap, json['status']),
      dateDebut: DateTime.parse(json['dateDebut'] as String),
      dateFin: DateTime.parse(json['dateFin'] as String),
      dureeHeures: (json['dureeHeures'] as num).toDouble(),
      vehicleId: (json['vehicleId'] as num).toInt(),
      chauffeurId: (json['chauffeurId'] as num).toInt(),
      convoyeurIds: (json['convoyeurIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      cargaisonId: (json['cargaisonId'] as num?)?.toInt(),
      voyageId: (json['voyageId'] as num?)?.toInt(),
      activiteType: $enumDecode(_$TypeActiviteEnumMap, json['activiteType']),
      agenceDepartIds: (json['agenceDepartIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      zoneDepartIds: (json['zoneDepartIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      agenceArriveeIds: (json['agenceArriveeIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      zoneArriveeIds: (json['zoneArriveeIds'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      motif: json['motif'] as String?,
      notes: json['notes'] as String?,
      planningPriority: $enumDecodeNullable(
              _$PrioritePlanningEnumMap, json['planningPriority']) ??
          PrioritePlanning.normale,
      notesPlanification: json['notesPlanification'] as String?,
      slaDelaiAffectation: (json['slaDelaiAffectation'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      synchronise: json['synchronise'] as bool? ?? false,
    );

Map<String, dynamic> _$PlanningToJson(Planning instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': _$StatusPlanningEnumMap[instance.status]!,
      'dateDebut': instance.dateDebut.toIso8601String(),
      'dateFin': instance.dateFin.toIso8601String(),
      'dureeHeures': instance.dureeHeures,
      'vehicleId': instance.vehicleId,
      'chauffeurId': instance.chauffeurId,
      'convoyeurIds': instance.convoyeurIds,
      'cargaisonId': instance.cargaisonId,
      'voyageId': instance.voyageId,
      'activiteType': _$TypeActiviteEnumMap[instance.activiteType]!,
      'agenceDepartIds': instance.agenceDepartIds,
      'zoneDepartIds': instance.zoneDepartIds,
      'agenceArriveeIds': instance.agenceArriveeIds,
      'zoneArriveeIds': instance.zoneArriveeIds,
      'motif': instance.motif,
      'notes': instance.notes,
      'planningPriority': _$PrioritePlanningEnumMap[instance.planningPriority]!,
      'notesPlanification': instance.notesPlanification,
      'slaDelaiAffectation': instance.slaDelaiAffectation,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'synchronise': instance.synchronise,
    };

const _$StatusPlanningEnumMap = {
  StatusPlanning.planifie: 'planifie',
  StatusPlanning.enCours: 'enCours',
  StatusPlanning.termine: 'termine',
  StatusPlanning.annule: 'annule',
  StatusPlanning.suspendu: 'suspendu',
};

const _$TypeActiviteEnumMap = {
  TypeActivite.transport: 'transport',
  TypeActivite.maintenance: 'maintenance',
  TypeActivite.formation: 'formation',
  TypeActivite.inspection: 'inspection',
  TypeActivite.autre: 'autre',
};

const _$PrioritePlanningEnumMap = {
  PrioritePlanning.normale: 'normale',
  PrioritePlanning.haute: 'haute',
  PrioritePlanning.urgente: 'urgente',
};
