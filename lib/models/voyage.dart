import 'package:json_annotation/json_annotation.dart';
import 'gps_position.dart';
import 'message.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide JsonKey;

part 'voyage.g.dart';

@JsonSerializable()
class Voyage {
  final int id;
  final String name;
  final String status;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? localUuid;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? serverId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? writeDate;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? createDate;
  final DateTime dateDepartPrevue;
  final DateTime dateArriveePrevue;
  final DateTime? dateDepartReelle;
  final DateTime? dateArriveeReelle;
  final int? compteurDepart;
  final int? compteurRetour;
  final Vehicle vehicle;
  final Chauffeur chauffeur;
  final Cargaison cargaison;
  final Agence agenceDepart;
  final Agence agenceArrivee;
  final String? instructionsParticulieres;
  final List<Chargement> chargements;
  final List<Dechargement> dechargements;
  final DateTime createdAt;
  final DateTime updatedAt;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool active;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? notes;
  final bool isEnRetour;
  final String? codeConfirmation;
  final bool livraisonConfirmee;
  final DateTime? heureRetard;
  final int? nombreTentativesCode;
  final List<GpsPosition> positionsGps;
  final List<Message> messages;
  final bool notificationEnvoyee;
  final String? photoSignature;
  final double? latitudeDepart;
  final double? longitudeDepart;
  final double? latitudeArrivee;
  final double? longitudeArrivee;

  Voyage({
    required this.id,
    required this.name,
    required this.status,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.createDate,
    required this.dateDepartPrevue,
    required this.dateArriveePrevue,
    this.dateDepartReelle,
    this.dateArriveeReelle,
    this.compteurDepart,
    this.compteurRetour,
    required this.vehicle,
    required this.chauffeur,
    required this.cargaison,
    required this.agenceDepart,
    required this.agenceArrivee,
    this.instructionsParticulieres,
    required this.chargements,
    required this.dechargements,
    required this.createdAt,
    required this.updatedAt,
    this.active = true,
    this.notes,
    this.isEnRetour = false,
    this.codeConfirmation,
    this.livraisonConfirmee = false,
    this.heureRetard,
    this.nombreTentativesCode = 0,
    this.positionsGps = const [],
    this.messages = const [],
    this.notificationEnvoyee = false,
    this.photoSignature,
    this.latitudeDepart,
    this.longitudeDepart,
    this.latitudeArrivee,
    this.longitudeArrivee,
  });

  factory Voyage.fromJson(Map<String, dynamic> json) => _$VoyageFromJson(json);
  Map<String, dynamic> toJson() => _$VoyageToJson(this);

  VoyagesCompanion toCompanion() {
    return VoyagesCompanion(
      id: Value(id),
      name: Value(name),
      status: Value(status),
      localUuid: Value(localUuid),
      serverId: Value(serverId),
      writeDate: Value(writeDate),
      createDate: Value(createDate),
      dateDepartPrevue: Value(dateDepartPrevue),
      dateArriveePrevue: Value(dateArriveePrevue),
      dateDepartReelle: Value(dateDepartReelle),
      dateArriveeReelle: Value(dateArriveeReelle),
      compteurDepart: Value(compteurDepart),
      compteurRetour: Value(compteurRetour),
      vehicleId: Value(vehicle.id),
      chauffeurId: Value(chauffeur.id),
      cargaisonId: Value(cargaison.id),
      agenceDepartId: Value(agenceDepart.id),
      agenceArriveeId: Value(agenceArrivee.id),
      instructionsParticulieres: Value(instructionsParticulieres),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      active: Value(active),
      notes: Value(notes),
      isEnRetour: Value(isEnRetour),
      codeConfirmation: Value(codeConfirmation),
      livraisonConfirmee: Value(livraisonConfirmee),
      nombreTentativesCode: Value(nombreTentativesCode ?? 0),
      synchronise: const Value(true),
    );
  }

  // Getters utilitaires
  bool get isPlanifie => status == 'planifie';
  bool get isEnCours => status == 'en_cours';
  bool get isTermine => status == 'termine';
  bool get isEnChargement => chargements.any((c) => c.estEnCours);
  bool get isEnDechargement => dechargements.any((d) => d.estEnCours);
  bool get estEnRetour => isEnRetour;

  String get statusDisplay {
    switch (status) {
      case 'planifie':
        return 'Planifié';
      case 'en_cours':
        return 'En cours';
      case 'en_retour':
        return 'En retour';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }

  bool get peutDemarrer => isPlanifie;
  bool get peutArriver => isEnCours && !isEnRetour;
  bool get peutDemarrerRetour => isEnCours && !isEnRetour;
  bool get peutTerminer => isEnRetour;
  bool get peutCharger => isEnCours && !isEnRetour;
  bool get peutDecharger => isEnCours && !isEnRetour;

  Duration? get retard {
    if (dateArriveeReelle != null) {
      return dateArriveeReelle!.difference(dateArriveePrevue);
    }
    return null;
  }

  bool get estEnRetard {
    final retard = this.retard;
    if (retard != null) {
      return retard.inMinutes > 15; // Seuil de 15 minutes
    }
    return false;
  }

  // Position GPS actuelle (dernière position enregistrée)
  GpsPosition? get dernierePositionGps {
    if (positionsGps.isEmpty) return null;
    // TODO: Implémenter la logique de sélection de la dernière position
    return positionsGps.isNotEmpty ? positionsGps.last : null;
  }

  // Calcul de la distance parcourue (simplifié temporairement)
  double? get distanceParcourue {
    if (positionsGps.length < 2) return null;
    return 0.0; // TODO: Implémenter le calcul de distance
  }

  // Méthodes de mise à jour
  Voyage copyWith({
    int? id,
    String? name,
    String? status,
    String? localUuid,
    int? serverId,
    DateTime? writeDate,
    DateTime? createDate,
    DateTime? dateDepartPrevue,
    DateTime? dateArriveePrevue,
    DateTime? dateDepartReelle,
    DateTime? dateArriveeReelle,
    int? compteurDepart,
    int? compteurRetour,
    Vehicle? vehicle,
    Chauffeur? chauffeur,
    Cargaison? cargaison,
    Agence? agenceDepart,
    Agence? agenceArrivee,
    String? instructionsParticulieres,
    List<Chargement>? chargements,
    List<Dechargement>? dechargements,
    DateTime? createdAt,
    DateTime? updatedAt,
  bool? active,
  String? notes,
    bool? isEnRetour,
    String? codeConfirmation,
    bool? livraisonConfirmee,
    DateTime? heureRetard,
    int? nombreTentativesCode,
    List<GpsPosition>? positionsGps,
    List<Message>? messages,
    bool? notificationEnvoyee,
    String? photoSignature,
    double? latitudeDepart,
    double? longitudeDepart,
    double? latitudeArrivee,
    double? longitudeArrivee,
  }) {
    return Voyage(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      createDate: createDate ?? this.createDate,
      dateDepartPrevue: dateDepartPrevue ?? this.dateDepartPrevue,
      dateArriveePrevue: dateArriveePrevue ?? this.dateArriveePrevue,
      dateDepartReelle: dateDepartReelle ?? this.dateDepartReelle,
      dateArriveeReelle: dateArriveeReelle ?? this.dateArriveeReelle,
      compteurDepart: compteurDepart ?? this.compteurDepart,
      compteurRetour: compteurRetour ?? this.compteurRetour,
      vehicle: vehicle ?? this.vehicle,
      chauffeur: chauffeur ?? this.chauffeur,
      cargaison: cargaison ?? this.cargaison,
      agenceDepart: agenceDepart ?? this.agenceDepart,
      agenceArrivee: agenceArrivee ?? this.agenceArrivee,
      instructionsParticulieres: instructionsParticulieres ?? this.instructionsParticulieres,
      chargements: chargements ?? this.chargements,
      dechargements: dechargements ?? this.dechargements,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
  active: active ?? this.active,
  notes: notes ?? this.notes,
      isEnRetour: isEnRetour ?? this.isEnRetour,
      codeConfirmation: codeConfirmation ?? this.codeConfirmation,
      livraisonConfirmee: livraisonConfirmee ?? this.livraisonConfirmee,
      heureRetard: heureRetard ?? this.heureRetard,
      nombreTentativesCode: nombreTentativesCode ?? this.nombreTentativesCode,
      positionsGps: positionsGps ?? this.positionsGps,
      messages: messages ?? this.messages,
      notificationEnvoyee: notificationEnvoyee ?? this.notificationEnvoyee,
      photoSignature: photoSignature ?? this.photoSignature,
      latitudeDepart: latitudeDepart ?? this.latitudeDepart,
      longitudeDepart: longitudeDepart ?? this.longitudeDepart,
      latitudeArrivee: latitudeArrivee ?? this.latitudeArrivee,
      longitudeArrivee: longitudeArrivee ?? this.longitudeArrivee,
    );
  }
}

@JsonSerializable()
class Vehicle {
  final int id;
  final String name;
  final String licensePlate;
  final TypeVehicule typeVehicule;
  final TypeCarrosserie typeCarrosserie;
  final double? ptac; // Poids Total Autorisé en Charge
  final double? tonnage;
  final double? consommation100km;
  final double? capaciteReservoir;
  final DisponibiliteVehicule disponibilite;
  final double? odometer;
  final String? model;
  final String? brand;
  final String? couleur;
  final int? anneeConstruction;
  final String? numeroMoteur;
  final String? numeroChassis;
  final DateTime? dateDernierEntretien;
  final double? kilometrageProchainEntretien;
  final List<int> chauffeursAutorisesIds;
  final List<Document> documents;
  final DateTime createdAt;
  final DateTime updatedAt;

  Vehicle({
    required this.id,
    required this.name,
    required this.licensePlate,
    this.typeVehicule = TypeVehicule.camion,
    this.typeCarrosserie = TypeCarrosserie.plateau,
    this.ptac,
    this.tonnage,
    this.consommation100km,
    this.capaciteReservoir,
    this.disponibilite = DisponibiliteVehicule.disponible,
    this.odometer,
    this.model,
    this.brand,
    this.couleur,
    this.anneeConstruction,
    this.numeroMoteur,
    this.numeroChassis,
    this.dateDernierEntretien,
    this.kilometrageProchainEntretien,
    this.chauffeursAutorisesIds = const [],
    required this.documents,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleToJson(this);

  // Getters utilitaires
  bool get estDisponible => disponibilite == DisponibiliteVehicule.disponible;
  bool get estEnMaintenance => disponibilite == DisponibiliteVehicule.maintenance;
  bool get estEnVoyage => disponibilite == DisponibiliteVehicule.enVoyage;
  bool get estHorsService => disponibilite == DisponibiliteVehicule.horsService;

  String get typeVehiculeDisplay {
    switch (typeVehicule) {
      case TypeVehicule.camion:
        return 'Camion';
      case TypeVehicule.camionnette:
        return 'Camionnette';
      case TypeVehicule.remorque:
        return 'Remorque';
      case TypeVehicule.tracteur:
        return 'Tracteur';
      case TypeVehicule.voiture:
        return 'Voiture';
    }
  }

  String get typeCarrosserieDisplay {
    switch (typeCarrosserie) {
      case TypeCarrosserie.plateau:
        return 'Plateau';
      case TypeCarrosserie.bache:
        return 'Bâché';
      case TypeCarrosserie.fourgon:
        return 'Fourgon';
      case TypeCarrosserie.citerne:
        return 'Citerne';
      case TypeCarrosserie.frigorifique:
        return 'Frigorifique';
      case TypeCarrosserie.ampliroll:
        return 'Ampliroll';
    }
  }

  String get disponibiliteDisplay {
    switch (disponibilite) {
      case DisponibiliteVehicule.disponible:
        return 'Disponible';
      case DisponibiliteVehicule.enVoyage:
        return 'En voyage';
      case DisponibiliteVehicule.maintenance:
        return 'En maintenance';
      case DisponibiliteVehicule.horsService:
        return 'Hors service';
    }
  }

  // Vérifications de maintenance
  bool get necessiteEntretien {
    if (kilometrageProchainEntretien != null && odometer != null) {
      return odometer! >= kilometrageProchainEntretien!;
    }
    return false;
  }

  // Documents expirés
  List<Document> get documentsExpires {
    return documents.where((doc) => doc.estExpire).toList();
  }

  List<Document> get documentsExpirantBientot {
    return documents.where((doc) => doc.expireBientot && !doc.estExpire).toList();
  }

  bool get hasDocumentsProblematiques {
    return documentsExpires.isNotEmpty || documentsExpirantBientot.isNotEmpty;
  }

  // Consommation estimée
  double? calculerConsommationEstimee(double distance) {
    if (consommation100km != null) {
      return (distance * consommation100km!) / 100;
    }
    return null;
  }

  // Capacité de charge restante
  double? get capaciteChargeRestante {
    if (ptac != null && tonnage != null) {
      return ptac! - tonnage!;
    }
    return null;
  }

  // Méthode copyWith
  Vehicle copyWith({
    int? id,
    String? name,
    String? licensePlate,
    TypeVehicule? typeVehicule,
    TypeCarrosserie? typeCarrosserie,
    double? ptac,
    double? tonnage,
    double? consommation100km,
    double? capaciteReservoir,
    DisponibiliteVehicule? disponibilite,
    double? odometer,
    String? model,
    String? brand,
    String? couleur,
    int? anneeConstruction,
    String? numeroMoteur,
    String? numeroChassis,
    DateTime? dateDernierEntretien,
    double? kilometrageProchainEntretien,
    List<int>? chauffeursAutorisesIds,
    List<Document>? documents,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vehicle(
      id: id ?? this.id,
      name: name ?? this.name,
      licensePlate: licensePlate ?? this.licensePlate,
      typeVehicule: typeVehicule ?? this.typeVehicule,
      typeCarrosserie: typeCarrosserie ?? this.typeCarrosserie,
      ptac: ptac ?? this.ptac,
      tonnage: tonnage ?? this.tonnage,
      consommation100km: consommation100km ?? this.consommation100km,
      capaciteReservoir: capaciteReservoir ?? this.capaciteReservoir,
      disponibilite: disponibilite ?? this.disponibilite,
      odometer: odometer ?? this.odometer,
      model: model ?? this.model,
      brand: brand ?? this.brand,
      couleur: couleur ?? this.couleur,
      anneeConstruction: anneeConstruction ?? this.anneeConstruction,
      numeroMoteur: numeroMoteur ?? this.numeroMoteur,
      numeroChassis: numeroChassis ?? this.numeroChassis,
      dateDernierEntretien: dateDernierEntretien ?? this.dateDernierEntretien,
      kilometrageProchainEntretien: kilometrageProchainEntretien ?? this.kilometrageProchainEntretien,
      chauffeursAutorisesIds: chauffeursAutorisesIds ?? this.chauffeursAutorisesIds,
      documents: documents ?? this.documents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// Enums pour Vehicle
enum TypeVehicule {
  camion,
  camionnette,
  remorque,
  tracteur,
  voiture,
}

enum TypeCarrosserie {
  plateau,
  bache,
  fourgon,
  citerne,
  frigorifique,
  ampliroll,
}

enum DisponibiliteVehicule {
  disponible,
  enVoyage,
  maintenance,
  horsService,
}

@JsonSerializable()
class Chauffeur {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final List<Document> documents;

  Chauffeur({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    required this.documents,
  });

  factory Chauffeur.fromJson(Map<String, dynamic> json) => _$ChauffeurFromJson(json);
  Map<String, dynamic> toJson() => _$ChauffeurToJson(this);
}

@JsonSerializable()
class Cargaison {
  final int id;
  final String name;
  final String description;
  final double poidsTotal;
  final double volumeTotal;
  final List<ProduitCargaison> produits;
  final String? instructionsSpeciales;

  Cargaison({
    required this.id,
    required this.name,
    required this.description,
    required this.poidsTotal,
    required this.volumeTotal,
    required this.produits,
    this.instructionsSpeciales,
  });

  factory Cargaison.fromJson(Map<String, dynamic> json) => _$CargaisonFromJson(json);
  Map<String, dynamic> toJson() => _$CargaisonToJson(this);
}

@JsonSerializable()
class ProduitCargaison {
  final int id;
  final String name;
  final double quantitePrevue;
  final double quantiteChargee;
  final double quantiteDechargee;
  final String unite;
  final double poidsUnitaire;
  final String? instructions;

  ProduitCargaison({
    required this.id,
    required this.name,
    required this.quantitePrevue,
    this.quantiteChargee = 0,
    this.quantiteDechargee = 0,
    required this.unite,
    required this.poidsUnitaire,
    this.instructions,
  });

  factory ProduitCargaison.fromJson(Map<String, dynamic> json) => _$ProduitCargaisonFromJson(json);
  Map<String, dynamic> toJson() => _$ProduitCargaisonToJson(this);

  double get quantiteRestante => quantitePrevue - quantiteDechargee;
  bool get estCompletementCharge => quantiteChargee >= quantitePrevue;
  bool get estCompletementDecharge => quantiteDechargee >= quantitePrevue;
}

@JsonSerializable()
class Agence {
  final int id;
  final String name;
  final String adresse;
  final String? ville;
  final String? pays;
  final double? latitude;
  final double? longitude;
  final String? contact;
  final String? telephone;

  Agence({
    required this.id,
    required this.name,
    required this.adresse,
    this.ville,
    this.pays,
    this.latitude,
    this.longitude,
    this.contact,
    this.telephone,
  });

  factory Agence.fromJson(Map<String, dynamic> json) => _$AgenceFromJson(json);
  Map<String, dynamic> toJson() => _$AgenceToJson(this);
}

@JsonSerializable()
class Chargement {
  final int id;
  final String status;
  final DateTime? dateDebutReelle;
  final DateTime? dateFinReelle;
  final int? odometreChargement;
  final List<ProduitChargement> produits;
  final String? observations;

  Chargement({
    required this.id,
    required this.status,
    this.dateDebutReelle,
    this.dateFinReelle,
    this.odometreChargement,
    required this.produits,
    this.observations,
  });

  factory Chargement.fromJson(Map<String, dynamic> json) => _$ChargementFromJson(json);
  Map<String, dynamic> toJson() => _$ChargementToJson(this);

  bool get estEnCours => status == 'en_cours';
  bool get estTermine => status == 'termine';

  // Méthode copyWith pour Chargement
  Chargement copyWith({
    int? id,
    String? status,
    DateTime? dateDebutReelle,
    DateTime? dateFinReelle,
    int? odometreChargement,
    List<ProduitChargement>? produits,
    String? observations,
  }) {
    return Chargement(
      id: id ?? this.id,
      status: status ?? this.status,
      dateDebutReelle: dateDebutReelle ?? this.dateDebutReelle,
      dateFinReelle: dateFinReelle ?? this.dateFinReelle,
      odometreChargement: odometreChargement ?? this.odometreChargement,
      produits: produits ?? this.produits,
      observations: observations ?? this.observations,
    );
  }
}

@JsonSerializable()
class ProduitChargement {
  final int id;
  final String name;
  final double quantitePrevue;
  final double quantiteChargee;
  final String unite;
  final String? observations;

  ProduitChargement({
    required this.id,
    required this.name,
    required this.quantitePrevue,
    this.quantiteChargee = 0,
    required this.unite,
    this.observations,
  });

  factory ProduitChargement.fromJson(Map<String, dynamic> json) => _$ProduitChargementFromJson(json);
  Map<String, dynamic> toJson() => _$ProduitChargementToJson(this);

  // Méthode copyWith pour ProduitChargement
  ProduitChargement copyWith({
    int? id,
    String? name,
    double? quantitePrevue,
    double? quantiteChargee,
    String? unite,
    String? observations,
  }) {
    return ProduitChargement(
      id: id ?? this.id,
      name: name ?? this.name,
      quantitePrevue: quantitePrevue ?? this.quantitePrevue,
      quantiteChargee: quantiteChargee ?? this.quantiteChargee,
      unite: unite ?? this.unite,
      observations: observations ?? this.observations,
    );
  }
}

@JsonSerializable()
class Dechargement {
  final int id;
  final String status;
  final DateTime? dateDebutReelle;
  final DateTime? dateFinReelle;
  final int? odometreDechargement;
  final List<ProduitDechargement> produits;
  final String? observations;
  final bool conforme;
  final String? photoSignature;

  Dechargement({
    required this.id,
    required this.status,
    this.dateDebutReelle,
    this.dateFinReelle,
    this.odometreDechargement,
    required this.produits,
    this.observations,
    this.conforme = true,
    this.photoSignature,
  });

  factory Dechargement.fromJson(Map<String, dynamic> json) => _$DechargementFromJson(json);
  Map<String, dynamic> toJson() => _$DechargementToJson(this);

  bool get estEnCours => status == 'en_cours';
  bool get estTermine => status == 'termine';
}

@JsonSerializable()
class ProduitDechargement {
  final int id;
  final String name;
  final double quantitePrevue;
  final double quantiteDechargee;
  final String unite;
  final bool conforme;
  final String? observations;

  ProduitDechargement({
    required this.id,
    required this.name,
    required this.quantitePrevue,
    this.quantiteDechargee = 0,
    required this.unite,
    this.conforme = true,
    this.observations,
  });

  factory ProduitDechargement.fromJson(Map<String, dynamic> json) => _$ProduitDechargementFromJson(json);
  Map<String, dynamic> toJson() => _$ProduitDechargementToJson(this);
}

@JsonSerializable()
class Document {
  final int id;
  final String name;
  final String typeDocument;
  final DateTime dateExpiration;
  final String status;
  final String? url;

  Document({
    required this.id,
    required this.name,
    required this.typeDocument,
    required this.dateExpiration,
    required this.status,
    this.url,
  });

  factory Document.fromJson(Map<String, dynamic> json) => _$DocumentFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentToJson(this);

  bool get estExpire => DateTime.now().isAfter(dateExpiration);
  bool get expireBientot {
    final joursRestants = dateExpiration.difference(DateTime.now()).inDays;
    return joursRestants <= 30 && joursRestants > 0;
  }
}
