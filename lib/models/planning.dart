import 'package:json_annotation/json_annotation.dart';
import 'package:flutter/material.dart';

part 'planning.g.dart';

@JsonSerializable()
class Planning {
  final int id;
  final String name;
  final StatusPlanning status;
  final DateTime dateDebut;
  final DateTime dateFin;
  final double dureeHeures;
  final int vehicleId;
  final int chauffeurId;
  final List<int> convoyeurIds;
  final int? cargaisonId;
  final int? voyageId;
  final TypeActivite activiteType;
  final List<int> agenceDepartIds;
  final List<int> zoneDepartIds;
  final List<int> agenceArriveeIds;
  final List<int> zoneArriveeIds;
  final String? motif;
  final String? notes;
  final PrioritePlanning planningPriority;
  final String? notesPlanification;
  final double? slaDelaiAffectation;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool synchronise;

  Planning({
    required this.id,
    required this.name,
    required this.status,
    required this.dateDebut,
    required this.dateFin,
    required this.dureeHeures,
    required this.vehicleId,
    required this.chauffeurId,
    this.convoyeurIds = const [],
    this.cargaisonId,
    this.voyageId,
    required this.activiteType,
    this.agenceDepartIds = const [],
    this.zoneDepartIds = const [],
    this.agenceArriveeIds = const [],
    this.zoneArriveeIds = const [],
    this.motif,
    this.notes,
    this.planningPriority = PrioritePlanning.normale,
    this.notesPlanification,
    this.slaDelaiAffectation,
    required this.createdAt,
    required this.updatedAt,
    this.synchronise = false,
  });

  factory Planning.fromJson(Map<String, dynamic> json) => _$PlanningFromJson(json);
  Map<String, dynamic> toJson() => _$PlanningToJson(this);

  // Getters utilitaires
  bool get estPlanifie => status == StatusPlanning.planifie;
  bool get estEnCours => status == StatusPlanning.enCours;
  bool get estTermine => status == StatusPlanning.termine;
  bool get estAnnule => status == StatusPlanning.annule;
  bool get estUrgent => planningPriority == PrioritePlanning.urgente;
  bool get estHautePriorite => planningPriority == PrioritePlanning.haute;

  String get statusDisplay {
    switch (status) {
      case StatusPlanning.planifie:
        return 'Planifié';
      case StatusPlanning.enCours:
        return 'En cours';
      case StatusPlanning.termine:
        return 'Terminé';
      case StatusPlanning.annule:
        return 'Annulé';
      case StatusPlanning.suspendu:
        return 'Suspendu';
    }
  }

  String get priorityDisplay {
    switch (planningPriority) {
      case PrioritePlanning.normale:
        return 'Normale';
      case PrioritePlanning.haute:
        return 'Haute';
      case PrioritePlanning.urgente:
        return 'Urgente';
    }
  }

  String get activiteDisplay {
    switch (activiteType) {
      case TypeActivite.transport:
        return 'Transport';
      case TypeActivite.maintenance:
        return 'Maintenance';
      case TypeActivite.formation:
        return 'Formation';
      case TypeActivite.inspection:
        return 'Inspection';
      case TypeActivite.autre:
        return 'Autre';
    }
  }

  Color get priorityColor {
    switch (planningPriority) {
      case PrioritePlanning.normale:
        return Colors.blue;
      case PrioritePlanning.haute:
        return Colors.orange;
      case PrioritePlanning.urgente:
        return Colors.red;
    }
  }

  Color get statusColor {
    switch (status) {
      case StatusPlanning.planifie:
        return Colors.blue;
      case StatusPlanning.enCours:
        return Colors.green;
      case StatusPlanning.termine:
        return Colors.grey;
      case StatusPlanning.annule:
        return Colors.red;
      case StatusPlanning.suspendu:
        return Colors.orange;
    }
  }

  IconData get activiteIcon {
    switch (activiteType) {
      case TypeActivite.transport:
        return Icons.local_shipping;
      case TypeActivite.maintenance:
        return Icons.build;
      case TypeActivite.formation:
        return Icons.school;
      case TypeActivite.inspection:
        return Icons.search;
      case TypeActivite.autre:
        return Icons.work;
    }
  }

  // Méthodes de vérification temporelle
  bool get estAujourdhui {
    final maintenant = DateTime.now();
    final aujourd = DateTime(maintenant.year, maintenant.month, maintenant.day);
    final debut = DateTime(dateDebut.year, dateDebut.month, dateDebut.day);
    return debut == aujourd;
  }

  bool get estCetteSemaine {
    final maintenant = DateTime.now();
    final debutSemaine = maintenant.subtract(Duration(days: maintenant.weekday - 1));
    final finSemaine = debutSemaine.add(Duration(days: 6));
    return dateDebut.isAfter(debutSemaine) && dateDebut.isBefore(finSemaine);
  }

  bool get estCeMois {
    final maintenant = DateTime.now();
    return dateDebut.year == maintenant.year && dateDebut.month == maintenant.month;
  }

  bool get estEnRetard {
    return DateTime.now().isAfter(dateFin) && !estTermine;
  }

  Duration? get tempsRestant {
    if (estTermine || estAnnule) return null;
    final maintenant = DateTime.now();
    if (maintenant.isBefore(dateDebut)) {
      return dateDebut.difference(maintenant);
    } else if (maintenant.isBefore(dateFin)) {
      return dateFin.difference(maintenant);
    }
    return null;
  }

  // Méthodes de manipulation
  Planning copyWith({
    int? id,
    String? name,
    StatusPlanning? status,
    DateTime? dateDebut,
    DateTime? dateFin,
    double? dureeHeures,
    int? vehicleId,
    int? chauffeurId,
    List<int>? convoyeurIds,
    int? cargaisonId,
    int? voyageId,
    TypeActivite? activiteType,
    List<int>? agenceDepartIds,
    List<int>? zoneDepartIds,
    List<int>? agenceArriveeIds,
    List<int>? zoneArriveeIds,
    String? motif,
    String? notes,
    PrioritePlanning? planningPriority,
    String? notesPlanification,
    double? slaDelaiAffectation,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? synchronise,
  }) {
    return Planning(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      dureeHeures: dureeHeures ?? this.dureeHeures,
      vehicleId: vehicleId ?? this.vehicleId,
      chauffeurId: chauffeurId ?? this.chauffeurId,
      convoyeurIds: convoyeurIds ?? this.convoyeurIds,
      cargaisonId: cargaisonId ?? this.cargaisonId,
      voyageId: voyageId ?? this.voyageId,
      activiteType: activiteType ?? this.activiteType,
      agenceDepartIds: agenceDepartIds ?? this.agenceDepartIds,
      zoneDepartIds: zoneDepartIds ?? this.zoneDepartIds,
      agenceArriveeIds: agenceArriveeIds ?? this.agenceArriveeIds,
      zoneArriveeIds: zoneArriveeIds ?? this.zoneArriveeIds,
      motif: motif ?? this.motif,
      notes: notes ?? this.notes,
      planningPriority: planningPriority ?? this.planningPriority,
      notesPlanification: notesPlanification ?? this.notesPlanification,
      slaDelaiAffectation: slaDelaiAffectation ?? this.slaDelaiAffectation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      synchronise: synchronise ?? this.synchronise,
    );
  }
}

enum StatusPlanning {
  planifie,
  enCours,
  termine,
  annule,
  suspendu,
}

enum TypeActivite {
  transport,
  maintenance,
  formation,
  inspection,
  autre,
}

enum PrioritePlanning {
  normale,
  haute,
  urgente,
}

// Extensions pour les enums
extension StatusPlanningExtension on StatusPlanning {
  String get displayName {
    switch (this) {
      case StatusPlanning.planifie:
        return 'Planifié';
      case StatusPlanning.enCours:
        return 'En cours';
      case StatusPlanning.termine:
        return 'Terminé';
      case StatusPlanning.annule:
        return 'Annulé';
      case StatusPlanning.suspendu:
        return 'Suspendu';
    }
  }

  Color get color {
    switch (this) {
      case StatusPlanning.planifie:
        return Colors.blue;
      case StatusPlanning.enCours:
        return Colors.green;
      case StatusPlanning.termine:
        return Colors.grey;
      case StatusPlanning.annule:
        return Colors.red;
      case StatusPlanning.suspendu:
        return Colors.orange;
    }
  }

  IconData get icon {
    switch (this) {
      case StatusPlanning.planifie:
        return Icons.schedule;
      case StatusPlanning.enCours:
        return Icons.play_arrow;
      case StatusPlanning.termine:
        return Icons.check_circle;
      case StatusPlanning.annule:
        return Icons.cancel;
      case StatusPlanning.suspendu:
        return Icons.pause_circle;
    }
  }
}

extension TypeActiviteExtension on TypeActivite {
  String get displayName {
    switch (this) {
      case TypeActivite.transport:
        return 'Transport';
      case TypeActivite.maintenance:
        return 'Maintenance';
      case TypeActivite.formation:
        return 'Formation';
      case TypeActivite.inspection:
        return 'Inspection';
      case TypeActivite.autre:
        return 'Autre';
    }
  }

  IconData get icon {
    switch (this) {
      case TypeActivite.transport:
        return Icons.local_shipping;
      case TypeActivite.maintenance:
        return Icons.build;
      case TypeActivite.formation:
        return Icons.school;
      case TypeActivite.inspection:
        return Icons.search;
      case TypeActivite.autre:
        return Icons.work;
    }
  }
}

extension PrioritePlanningExtension on PrioritePlanning {
  String get displayName {
    switch (this) {
      case PrioritePlanning.normale:
        return 'Normale';
      case PrioritePlanning.haute:
        return 'Haute';
      case PrioritePlanning.urgente:
        return 'Urgente';
    }
  }

  Color get color {
    switch (this) {
      case PrioritePlanning.normale:
        return Colors.blue;
      case PrioritePlanning.haute:
        return Colors.orange;
      case PrioritePlanning.urgente:
        return Colors.red;
    }
  }

  int get priority {
    switch (this) {
      case PrioritePlanning.normale:
        return 1;
      case PrioritePlanning.haute:
        return 2;
      case PrioritePlanning.urgente:
        return 3;
    }
  }
}
