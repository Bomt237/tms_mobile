import 'package:json_annotation/json_annotation.dart';
import 'package:flutter/material.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'incident.g.dart';

@JsonSerializable()
class Incident {
  final int id;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  final int? voyageId; // Optionnel - peut être lié à un voyage
  final int? vehicleId; // Optionnel - peut être lié directement au véhicule
  final TypesIncident typeIncident;
  final GraviteIncident gravite;
  final DateTime dateIncident;
  final double latitude;
  final double longitude;
  final String description;
  final String? fichierPath;
  final String? fichierUrl;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? lieuIncident;
  final String? observations;
  final bool notificationEnvoyee;
  final bool synchronise;
  final String? photoPath;
  final String? videoPath;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;

  Incident({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.voyageId, // Optionnel
    this.vehicleId, // Optionnel
    required this.typeIncident,
    required this.gravite,
    required this.dateIncident,
    required this.latitude,
    required this.longitude,
    required this.description,
    this.fichierPath,
    this.fichierUrl,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.lieuIncident,
    this.observations,
    this.notificationEnvoyee = false,
    this.synchronise = false,
    this.photoPath,
    this.videoPath,
    this.active = true,
  }) : assert(
         voyageId != null || vehicleId != null,
         'Un incident doit être lié soit à un voyage soit à un véhicule',
       );

  factory Incident.fromJson(Map<String, dynamic> json) =>
      _$IncidentFromJson(json);
  Map<String, dynamic> toJson() => _$IncidentToJson(this);

  IncidentsCompanion toCompanion() {
    return IncidentsCompanion(
      id: Value(id),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      voyageId: Value(voyageId),
      vehicleId: Value(vehicleId),
      chauffeurId: const Value(null), // Not in model, but in DB
      typeIncident: Value(typeIncident.name),
      gravite: Value(gravite.name),
      dateIncident: Value(dateIncident),
      latitude: Value(latitude),
      longitude: Value(longitude),
      description: Value(description),
      fichierPath: Value(fichierPath),
      fichierUrl: Value(fichierUrl),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lieuIncident: Value(lieuIncident),
      observations: Value(observations),
      notificationEnvoyee: Value(notificationEnvoyee),
      synchronise: Value(synchronise),
      photoPath: Value(photoPath),
      videoPath: Value(videoPath),
      active: Value(active),
    );
  }

  // Getters utilitaires
  bool get estLieeVoyage => voyageId != null;
  bool get estLieeVehicule => vehicleId != null;
  bool get estUrgent =>
      gravite == GraviteIncident.grave || gravite == GraviteIncident.critique;
  bool get estEnCours => status == 'en_cours';
  bool get estResolu => status == 'resolu';
  bool get estSignale => status == 'signale';
  bool get estFerme => status == 'ferme';
  bool get hasLocation => latitude != 0.0 && longitude != 0.0;

  String get typeDisplay {
    switch (typeIncident) {
      case TypesIncident.accident:
        return 'Accident';
      case TypesIncident.panne:
        return 'Panne mécanique';
      case TypesIncident.avarie:
        return 'Avarie cargo';
      case TypesIncident.retard:
        return 'Retard';
      case TypesIncident.vol:
        return 'Vol';
      case TypesIncident.degat:
        return 'Dégât matériel';
      case TypesIncident.autre:
        return 'Autre';
    }
  }

  String get graviteDisplay {
    switch (gravite) {
      case GraviteIncident.mineur:
        return 'Mineur';
      case GraviteIncident.modere:
        return 'Modéré';
      case GraviteIncident.grave:
        return 'Grave';
      case GraviteIncident.critique:
        return 'Critique';
    }
  }

  Color get graviteColor {
    switch (gravite) {
      case GraviteIncident.mineur:
        return Colors.green;
      case GraviteIncident.modere:
        return Colors.orange;
      case GraviteIncident.grave:
        return Colors.red;
      case GraviteIncident.critique:
        return Colors.deepPurple;
    }
  }

  String get statusDisplay {
    switch (status) {
      case 'signale':
        return 'Signalé';
      case 'en_cours':
        return 'En cours de traitement';
      case 'resolu':
        return 'Résolu';
      case 'ferme':
        return 'Fermé';
      default:
        return 'Inconnu';
    }
  }

  // Méthodes de mise à jour
  Incident copyWith({
    int? id,
    String? localUuid,
    int? serverId,
    DateTime? writeDate,
    int? voyageId,
    int? vehicleId,
    TypesIncident? typeIncident,
    GraviteIncident? gravite,
    DateTime? dateIncident,
    double? latitude,
    double? longitude,
    String? description,
    String? fichierPath,
    String? fichierUrl,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? lieuIncident,
    String? observations,
    bool? notificationEnvoyee,
    bool? synchronise,
    String? photoPath,
    String? videoPath,
    bool? active,
  }) {
    return Incident(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      vehicleId: vehicleId ?? this.vehicleId,
      typeIncident: typeIncident ?? this.typeIncident,
      gravite: gravite ?? this.gravite,
      dateIncident: dateIncident ?? this.dateIncident,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      description: description ?? this.description,
      fichierPath: fichierPath ?? this.fichierPath,
      fichierUrl: fichierUrl ?? this.fichierUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lieuIncident: lieuIncident ?? this.lieuIncident,
      observations: observations ?? this.observations,
      notificationEnvoyee: notificationEnvoyee ?? this.notificationEnvoyee,
      synchronise: synchronise ?? this.synchronise,
      photoPath: photoPath ?? this.photoPath,
      videoPath: videoPath ?? this.videoPath,
      active: active ?? this.active,
    );
  }
}

enum TypesIncident { accident, panne, avarie, retard, vol, degat, autre }

enum GraviteIncident { mineur, modere, grave, critique }

extension TypesIncidentExtension on TypesIncident {
  String get displayName {
    switch (this) {
      case TypesIncident.accident:
        return 'Accident';
      case TypesIncident.panne:
        return 'Panne mécanique';
      case TypesIncident.avarie:
        return 'Avarie cargo';
      case TypesIncident.retard:
        return 'Retard';
      case TypesIncident.vol:
        return 'Vol';
      case TypesIncident.degat:
        return 'Dégât matériel';
      case TypesIncident.autre:
        return 'Autre';
    }
  }

  IconData get icon {
    switch (this) {
      case TypesIncident.accident:
        return Icons.car_crash;
      case TypesIncident.panne:
        return Icons.build;
      case TypesIncident.avarie:
        return Icons.inventory;
      case TypesIncident.retard:
        return Icons.schedule;
      case TypesIncident.vol:
        return Icons.security;
      case TypesIncident.degat:
        return Icons.construction;
      case TypesIncident.autre:
        return Icons.warning;
    }
  }
}

extension GraviteIncidentExtension on GraviteIncident {
  String get displayName {
    switch (this) {
      case GraviteIncident.mineur:
        return 'Mineur';
      case GraviteIncident.modere:
        return 'Modéré';
      case GraviteIncident.grave:
        return 'Grave';
      case GraviteIncident.critique:
        return 'Critique';
    }
  }

  Color get color {
    switch (this) {
      case GraviteIncident.mineur:
        return Colors.green;
      case GraviteIncident.modere:
        return Colors.orange;
      case GraviteIncident.grave:
        return Colors.red;
      case GraviteIncident.critique:
        return Colors.deepPurple;
    }
  }
}
