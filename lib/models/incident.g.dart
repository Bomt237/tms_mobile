// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Incident _$IncidentFromJson(Map<String, dynamic> json) => Incident(
      id: (json['id'] as num).toInt(),
      voyageId: (json['voyageId'] as num?)?.toInt(),
      vehicleId: (json['vehicleId'] as num?)?.toInt(),
      typeIncident: $enumDecode(_$TypesIncidentEnumMap, json['typeIncident']),
      gravite: $enumDecode(_$GraviteIncidentEnumMap, json['gravite']),
      dateIncident: DateTime.parse(json['dateIncident'] as String),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      description: json['description'] as String,
      fichierPath: json['fichierPath'] as String?,
      fichierUrl: json['fichierUrl'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      lieuIncident: json['lieuIncident'] as String?,
      observations: json['observations'] as String?,
      notificationEnvoyee: json['notificationEnvoyee'] as bool? ?? false,
      synchronise: json['synchronise'] as bool? ?? false,
      photoPath: json['photoPath'] as String?,
      videoPath: json['videoPath'] as String?,
    );

Map<String, dynamic> _$IncidentToJson(Incident instance) => <String, dynamic>{
      'id': instance.id,
      'voyageId': instance.voyageId,
      'vehicleId': instance.vehicleId,
      'typeIncident': _$TypesIncidentEnumMap[instance.typeIncident]!,
      'gravite': _$GraviteIncidentEnumMap[instance.gravite]!,
      'dateIncident': instance.dateIncident.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'description': instance.description,
      'fichierPath': instance.fichierPath,
      'fichierUrl': instance.fichierUrl,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lieuIncident': instance.lieuIncident,
      'observations': instance.observations,
      'notificationEnvoyee': instance.notificationEnvoyee,
      'synchronise': instance.synchronise,
      'photoPath': instance.photoPath,
      'videoPath': instance.videoPath,
    };

const _$TypesIncidentEnumMap = {
  TypesIncident.panne: 'panne',
  TypesIncident.accident: 'accident',
  TypesIncident.retard: 'retard',
  TypesIncident.blocageRoute: 'blocageRoute',
  TypesIncident.problemeCargaison: 'problemeCargaison',
  TypesIncident.problemeVehicule: 'problemeVehicule',
  TypesIncident.autre: 'autre',
};

const _$GraviteIncidentEnumMap = {
  GraviteIncident.faible: 'faible',
  GraviteIncident.moyenne: 'moyenne',
  GraviteIncident.elevee: 'elevee',
};
