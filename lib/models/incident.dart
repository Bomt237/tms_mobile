import 'package:json_annotation/json_annotation.dart';
import 'package:flutter/material.dart';

part 'incident.g.dart';

@JsonSerializable()
class Incident {
  final int id;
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

  Incident({
    required this.id,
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
  }) : assert(
         voyageId != null || vehicleId != null,
         'Un incident doit être lié soit à un voyage soit à un véhicule',
       );

  factory Incident.fromJson(Map<String, dynamic> json) => _$IncidentFromJson(json);
  Map<String, dynamic> toJson() => _$IncidentToJson(this);

  // Getters utilitaires
  bool get estLieeVoyage => voyageId != null;
  bool get estLieeVehicule => vehicleId != null;
  bool get estUrgent => gravite == GraviteIncident.elevee;
  bool get estEnCours => status == 'en_cours';
  bool get estResolu => status == 'resolu';
  bool get estEnAttente => status == 'en_attente';
  bool get hasLocation => latitude != 0.0 && longitude != 0.0;

  String get typeDisplay {
    switch (typeIncident) {
      case TypesIncident.panne:
        return 'Panne';
      case TypesIncident.accident:
        return 'Accident';
      case TypesIncident.retard:
        return 'Retard';
      case TypesIncident.blocageRoute:
        return 'Blocage Route';
      case TypesIncident.problemeCargaison:
        return 'Problème Cargaison';
      case TypesIncident.problemeVehicule:
        return 'Problème Véhicule';
      case TypesIncident.autre:
        return 'Autre';
      default:
        return 'Inconnu';
    }
  }

  String get graviteDisplay {
    switch (gravite) {
      case GraviteIncident.faible:
        return 'Faible';
      case GraviteIncident.moyenne:
        return 'Moyenne';
      case GraviteIncident.elevee:
        return 'Élevée';
      default:
        return 'Inconnue';
    }
  }

  Color get graviteColor {
    switch (gravite) {
      case GraviteIncident.faible:
        return Colors.green;
      case GraviteIncident.moyenne:
        return Colors.orange;
      case GraviteIncident.elevee:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String get statusDisplay {
    switch (status) {
      case 'en_attente':
        return 'En attente';
      case 'en_cours':
        return 'En cours';
      case 'resolu':
        return 'Résolu';
      case 'annule':
        return 'Annulé';
      default:
        return 'Inconnu';
    }
  }

  // Méthodes de mise à jour
  Incident copyWith({
    int? id,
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
  }) {
    return Incident(
      id: id ?? this.id,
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
    );
  }
}

enum TypesIncident {
  panne,
  accident,
  retard,
  blocageRoute,
  problemeCargaison,
  problemeVehicule,
  autre,
}

enum GraviteIncident {
  faible,
  moyenne,
  elevee,
}

extension TypesIncidentExtension on TypesIncident {
  String get displayName {
    switch (this) {
      case TypesIncident.panne:
        return 'Panne';
      case TypesIncident.accident:
        return 'Accident';
      case TypesIncident.retard:
        return 'Retard';
      case TypesIncident.blocageRoute:
        return 'Blocage Route';
      case TypesIncident.problemeCargaison:
        return 'Problème Cargaison';
      case TypesIncident.problemeVehicule:
        return 'Problème Véhicule';
      case TypesIncident.autre:
        return 'Autre';
    }
  }

  IconData get icon {
    switch (this) {
      case TypesIncident.panne:
        return Icons.build;
      case TypesIncident.accident:
        return Icons.car_crash;
      case TypesIncident.retard:
        return Icons.schedule;
      case TypesIncident.blocageRoute:
        return Icons.block;
      case TypesIncident.problemeCargaison:
        return Icons.inventory;
      case TypesIncident.problemeVehicule:
        return Icons.directions_car;
      case TypesIncident.autre:
        return Icons.warning;
    }
  }
}

extension GraviteIncidentExtension on GraviteIncident {
  String get displayName {
    switch (this) {
      case GraviteIncident.faible:
        return 'Faible';
      case GraviteIncident.moyenne:
        return 'Moyenne';
      case GraviteIncident.elevee:
        return 'Élevée';
    }
  }

  Color get color {
    switch (this) {
      case GraviteIncident.faible:
        return Colors.green;
      case GraviteIncident.moyenne:
        return Colors.orange;
      case GraviteIncident.elevee:
        return Colors.red;
    }
  }
}
