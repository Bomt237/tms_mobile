import 'package:json_annotation/json_annotation.dart';
import 'package:flutter/material.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'depense.g.dart';

@JsonSerializable()
class Depense {
  final int id;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  final int? voyageId; // Optionnel - peut être lié à un voyage
  final int? vehicleId; // Optionnel - peut être lié directement au véhicule
  final TypesDepense typeDepense;
  final DateTime dateDepense;
  final double montantHt;
  final String description;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? litreCarburant; // Pour les dépenses de carburant
  final int? odometreCarburant; // Odomètre lors du plein
  final String? observations;
  final bool synchronisee;
  final String? photoPath; // Chemin vers la photo du reçu
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;

  Depense({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.voyageId, // Optionnel
    this.vehicleId, // Optionnel
    required this.typeDepense,
    required this.dateDepense,
    required this.montantHt,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.litreCarburant,
    this.odometreCarburant,
    this.observations,
    this.synchronisee = false,
    this.photoPath,
    this.active = true,
  }) : assert(
         voyageId != null || vehicleId != null,
         'Une dépense doit être liée soit à un voyage soit à un véhicule',
       );

  factory Depense.fromJson(Map<String, dynamic> json) => _$DepenseFromJson(json);
  Map<String, dynamic> toJson() => _$DepenseToJson(this);

  DepensesCompanion toCompanion() {
    return DepensesCompanion(
      id: Value(id),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      voyageId: Value(voyageId),
      vehicleId: Value(vehicleId),
      typeDepense: Value(typeDepense.name),
      dateDepense: Value(dateDepense),
      montantHt: Value(montantHt),
      montantTva: const Value(null), // Not in model, but in DB
      montantTtc: const Value(null), // Not in model, but in DB
      currencyId: const Value(null), // Not in model, but in DB
      description: Value(description),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      litreCarburant: Value(litreCarburant),
      odometreCarburant: Value(odometreCarburant),
      observations: Value(observations),
      synchronisee: Value(synchronisee),
      photoPath: Value(photoPath),
      active: Value(active),
    );
  }

  // Getters utilitaires
  bool get estLieeVoyage => voyageId != null;
  bool get estLieeVehicule => vehicleId != null;
  bool get estCarburant => typeDepense == TypesDepense.carburant;
  bool get estMaintenance => typeDepense == TypesDepense.maintenance;
  bool get estPeage => typeDepense == TypesDepense.peage;
  bool get estRepas => typeDepense == TypesDepense.repas;
  bool get estAutre => typeDepense == TypesDepense.autre;

  // Calcul du prix au litre pour le carburant
  double? get prixAuLitre {
    if (estCarburant && litreCarburant != null && litreCarburant! > 0) {
      return montantHt / litreCarburant!;
    }
    return null;
  }

  String get typeDisplay {
    switch (typeDepense) {
      case TypesDepense.carburant:
        return 'Carburant';
      case TypesDepense.peage:
        return 'Péage';
      case TypesDepense.parking:
        return 'Parking';
      case TypesDepense.maintenance:
        return 'Maintenance';
      case TypesDepense.repas:
        return 'Repas';
      case TypesDepense.hebergement:
        return 'Hébergement';
      case TypesDepense.telephone:
        return 'Téléphone';
      case TypesDepense.facture_transporteur:
        return 'Facture Transporteur';
      case TypesDepense.commission_transporteur:
        return 'Commission Transporteur';
      case TypesDepense.assurance_transporteur:
        return 'Assurance Transporteur';
      case TypesDepense.autre:
        return 'Autre';
    }
  }

  // Méthode copyWith
  Depense copyWith({
    int? id,
    String? localUuid,
    int? serverId,
    DateTime? writeDate,
    int? voyageId,
    int? vehicleId,
    TypesDepense? typeDepense,
    DateTime? dateDepense,
    double? montantHt,
    String? description,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? litreCarburant,
    int? odometreCarburant,
    String? observations,
    bool? synchronisee,
    String? photoPath,
    bool? active,
  }) {
    return Depense(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      vehicleId: vehicleId ?? this.vehicleId,
      typeDepense: typeDepense ?? this.typeDepense,
      dateDepense: dateDepense ?? this.dateDepense,
      montantHt: montantHt ?? this.montantHt,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      litreCarburant: litreCarburant ?? this.litreCarburant,
      odometreCarburant: odometreCarburant ?? this.odometreCarburant,
      observations: observations ?? this.observations,
      synchronisee: synchronisee ?? this.synchronisee,
      photoPath: photoPath ?? this.photoPath,
      active: active ?? this.active,
    );
  }
}

enum TypesDepense {
  carburant,
  peage,
  parking,
  maintenance,
  repas,
  hebergement,
  telephone,
  facture_transporteur,
  commission_transporteur,
  assurance_transporteur,
  autre,
}

extension TypesDepenseExtension on TypesDepense {
  String get displayName {
    switch (this) {
      case TypesDepense.carburant:
        return 'Carburant';
      case TypesDepense.peage:
        return 'Péage';
      case TypesDepense.parking:
        return 'Parking';
      case TypesDepense.maintenance:
        return 'Maintenance';
      case TypesDepense.repas:
        return 'Repas';
      case TypesDepense.hebergement:
        return 'Hébergement';
      case TypesDepense.telephone:
        return 'Téléphone';
      case TypesDepense.facture_transporteur:
        return 'Facture Transporteur';
      case TypesDepense.commission_transporteur:
        return 'Commission Transporteur';
      case TypesDepense.assurance_transporteur:
        return 'Assurance Transporteur';
      case TypesDepense.autre:
        return 'Autre';
    }
  }

  IconData get icon {
    switch (this) {
      case TypesDepense.carburant:
        return Icons.local_gas_station;
      case TypesDepense.peage:
        return Icons.payment;
      case TypesDepense.parking:
        return Icons.local_parking;
      case TypesDepense.maintenance:
        return Icons.build;
      case TypesDepense.repas:
        return Icons.restaurant;
      case TypesDepense.hebergement:
        return Icons.hotel;
      case TypesDepense.telephone:
        return Icons.phone;
      case TypesDepense.facture_transporteur:
        return Icons.receipt;
      case TypesDepense.commission_transporteur:
        return Icons.account_balance_wallet;
      case TypesDepense.assurance_transporteur:
        return Icons.security;
      case TypesDepense.autre:
        return Icons.more_horiz;
    }
  }
}

// Modèle pour les opérations de maintenance
@JsonSerializable()
class MaintenanceOperation {
  final int id;
  final int voyageId;
  final String typeIntervention; // 'preventive' ou 'corrective'
  final String description;
  final double coutEstime;
  final double? coutReel;
  final DateTime dateIntervention;
  final List<String> piecesChangees;
  final String? observations;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  MaintenanceOperation({
    required this.id,
    required this.voyageId,
    required this.typeIntervention,
    required this.description,
    required this.coutEstime,
    this.coutReel,
    required this.dateIntervention,
    required this.piecesChangees,
    this.observations,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MaintenanceOperation.fromJson(Map<String, dynamic> json) => _$MaintenanceOperationFromJson(json);
  Map<String, dynamic> toJson() => _$MaintenanceOperationToJson(this);

  bool get estPreventive => typeIntervention == 'preventive';
  bool get estCorrective => typeIntervention == 'corrective';
  bool get estTerminee => status == 'terminee';
  bool get estEnCours => status == 'en_cours';

  String get typeInterventionDisplay {
    switch (typeIntervention) {
      case 'preventive':
        return 'Préventive';
      case 'corrective':
        return 'Corrective';
      default:
        return 'Inconnue';
    }
  }
}
