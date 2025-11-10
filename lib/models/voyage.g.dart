// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voyage.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Voyage _$VoyageFromJson(Map<String, dynamic> json) {
  // Pré-traitement du JSON avec les dates
  Map<String, dynamic> processedJson = Map<String, dynamic>.from(json);

  // Assurer que les champs requis sont présents
  if (!json.containsKey('date_depart_prevue'))
    throw FormatException('date_depart_prevue est requis');
  if (!json.containsKey('date_arrivee_prevue'))
    throw FormatException('date_arrivee_prevue est requis');

  // Convertir les dates
  processedJson['dateDepartPrevue'] = json['date_depart_prevue'];
  processedJson['dateArriveePrevue'] = json['date_arrivee_prevue'];
  processedJson['dateDepartReelle'] = json['date_depart_reelle'] == false
      ? null
      : json['date_depart_reelle'];
  processedJson['dateArriveeReelle'] = json['date_arrivee_reelle'] == false
      ? null
      : json['date_arrivee_reelle'];
  processedJson['createdAt'] = json['create_date'];
  processedJson['updatedAt'] = json['write_date'];

  return Voyage(
    id: (json['id'] as num).toInt(),
    name: json['name'] as String,
    status: json['status'] as String,
    dateDepartPrevue: DateTime.parse(
      processedJson['dateDepartPrevue'] as String,
    ),
    dateArriveePrevue: DateTime.parse(
      processedJson['dateArriveePrevue'] as String,
    ),
    dateDepartReelle:
        json['date_depart_reelle'] == false ||
            json['date_depart_reelle'] == null
        ? null
        : DateTime.parse(json['date_depart_reelle'] as String),
    dateArriveeReelle:
        json['date_arrivee_reelle'] == false ||
            json['date_arrivee_reelle'] == null
        ? null
        : DateTime.parse(json['date_arrivee_reelle'] as String),
    compteurDepart: (json['compteur_depart'] as num?)?.toInt() ?? 0,
    compteurRetour: (json['compteur_retour'] as num?)?.toInt() ?? 0,
    vehicle: Vehicle.fromJson({
      'id': json['vehicle_id'] is List
          ? json['vehicle_id'][0]
          : json['vehicle_id'],
      'name': json['vehicle_id'] is List ? json['vehicle_id'][1] : '',
    }),
    chauffeur: Chauffeur.fromJson({
      'id': json['chauffeur_id'] is List
          ? json['chauffeur_id'][0]
          : json['chauffeur_id'],
      'name': json['chauffeur_id'] is List ? json['chauffeur_id'][1] : '',
    }),
    cargaison: Cargaison.fromJson({
      'id': json['cargaison_id'] is List
          ? json['cargaison_id'][0]
          : json['cargaison_id'],
      'name': json['cargaison_id'] is List ? json['cargaison_id'][1] : '',
      'description': '',
      'poidsTotal': 0.0,
      'volumeTotal': 0.0,
      'produits': [],
    }),
    agenceDepart: Voyage._parseAgenceFromJson(json['agence_depart_ids']),
    agenceArrivee: Voyage._parseAgenceFromJson(json['agence_arrivee_ids']),
    instructionsParticulieres: json['instructionsParticulieres'] as String?,
    chargements: (json['chargements'] as List<dynamic>)
        .map((e) => Chargement.fromJson(e as Map<String, dynamic>))
        .toList(),
    dechargements: (json['dechargements'] as List<dynamic>)
        .map((e) => Dechargement.fromJson(e as Map<String, dynamic>))
        .toList(),
    createdAt: DateTime.parse(processedJson['createdAt'] as String),
    updatedAt: DateTime.parse(processedJson['updatedAt'] as String),
    isEnRetour: json['isEnRetour'] as bool? ?? false,
    codeConfirmation: json['codeConfirmation'] as String?,
    livraisonConfirmee: json['livraisonConfirmee'] as bool? ?? false,
    heureRetard: json['heureRetard'] == null
        ? null
        : DateTime.parse(json['heureRetard'] as String),
    nombreTentativesCode: (json['nombreTentativesCode'] as num?)?.toInt() ?? 0,
    positionsGps:
        (json['positionsGps'] as List<dynamic>?)
            ?.map((e) => GpsPosition.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const [],
    messages:
        (json['messages'] as List<dynamic>?)
            ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const [],
    notificationEnvoyee: json['notificationEnvoyee'] as bool? ?? false,
    photoSignature: json['photoSignature'] as String?,
    latitudeDepart: (json['latitudeDepart'] as num?)?.toDouble(),
    longitudeDepart: (json['longitudeDepart'] as num?)?.toDouble(),
    latitudeArrivee: (json['latitudeArrivee'] as num?)?.toDouble(),
    longitudeArrivee: (json['longitudeArrivee'] as num?)?.toDouble(),
  );
}

Map<String, dynamic> _$VoyageToJson(Voyage instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': instance.status,
  'date_depart_prevue': instance.dateDepartPrevue.toIso8601String(),
  'date_arrivee_prevue': instance.dateArriveePrevue.toIso8601String(),
  'dateDepartReelle': instance.dateDepartReelle?.toIso8601String(),
  'dateArriveeReelle': instance.dateArriveeReelle?.toIso8601String(),
  'compteurDepart': instance.compteurDepart,
  'compteurRetour': instance.compteurRetour,
  'vehicle_id': instance.vehicle,
  'chauffeur_id': instance.chauffeur,
  'cargaison_id': instance.cargaison,
  'agence_depart_ids': instance.agenceDepart,
  'agence_arrivee_ids': instance.agenceArrivee,
  'instructionsParticulieres': instance.instructionsParticulieres,
  'chargements': instance.chargements,
  'dechargements': instance.dechargements,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isEnRetour': instance.isEnRetour,
  'codeConfirmation': instance.codeConfirmation,
  'livraisonConfirmee': instance.livraisonConfirmee,
  'heureRetard': instance.heureRetard?.toIso8601String(),
  'nombreTentativesCode': instance.nombreTentativesCode,
  'positionsGps': instance.positionsGps,
  'messages': instance.messages,
  'notificationEnvoyee': instance.notificationEnvoyee,
  'photoSignature': instance.photoSignature,
  'latitudeDepart': instance.latitudeDepart,
  'longitudeDepart': instance.longitudeDepart,
  'latitudeArrivee': instance.latitudeArrivee,
  'longitudeArrivee': instance.longitudeArrivee,
};

Vehicle _$VehicleFromJson(Map<String, dynamic> json) => Vehicle(
  id: Vehicle._idFromJson(json['id']),
  name: json['name'] as String? ?? '',
  licensePlate: json['licensePlate'] as String? ?? '',
  typeVehicule:
      $enumDecodeNullable(_$TypeVehiculeEnumMap, json['typeVehicule']) ??
      TypeVehicule.camion,
  typeCarrosserie:
      $enumDecodeNullable(_$TypeCarrosserieEnumMap, json['typeCarrosserie']) ??
      TypeCarrosserie.plateau,
  ptac: (json['ptac'] as num?)?.toDouble(),
  tonnage: (json['tonnage'] as num?)?.toDouble(),
  consommation100km: (json['consommation100km'] as num?)?.toDouble(),
  capaciteReservoir: (json['capaciteReservoir'] as num?)?.toDouble(),
  disponibilite:
      $enumDecodeNullable(
        _$DisponibiliteVehiculeEnumMap,
        json['disponibilite'],
      ) ??
      DisponibiliteVehicule.disponible,
  odometer: (json['odometer'] as num?)?.toDouble(),
  model: json['model'] as String?,
  brand: json['brand'] as String?,
  couleur: json['couleur'] as String?,
  anneeConstruction: (json['anneeConstruction'] as num?)?.toInt(),
  numeroMoteur: json['numeroMoteur'] as String?,
  numeroChassis: json['numeroChassis'] as String?,
  dateDernierEntretien: json['dateDernierEntretien'] == null
      ? null
      : DateTime.parse(json['dateDernierEntretien'] as String),
  kilometrageProchainEntretien: (json['kilometrageProchainEntretien'] as num?)
      ?.toDouble(),
  chauffeursAutorisesIds:
      (json['chauffeursAutorisesIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  documents:
      (json['documents'] == null ? [] : json['documents'] as List<dynamic>)
          .map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList(),
  createdAt: _parseDateOrNow(json['createdAt']),
  updatedAt: _parseDateOrNow(json['updatedAt']),
);
DateTime _parseDateOrNow(dynamic value) {
  if (value == null) return DateTime.now();
  final str = value.toString();
  if (str.isEmpty) return DateTime.now();
  try {
    return DateTime.parse(str);
  } catch (_) {
    return DateTime.now();
  }
}

Map<String, dynamic> _$VehicleToJson(Vehicle instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'licensePlate': instance.licensePlate,
  'typeVehicule': _$TypeVehiculeEnumMap[instance.typeVehicule]!,
  'typeCarrosserie': _$TypeCarrosserieEnumMap[instance.typeCarrosserie]!,
  'ptac': instance.ptac,
  'tonnage': instance.tonnage,
  'consommation100km': instance.consommation100km,
  'capaciteReservoir': instance.capaciteReservoir,
  'disponibilite': _$DisponibiliteVehiculeEnumMap[instance.disponibilite]!,
  'odometer': instance.odometer,
  'model': instance.model,
  'brand': instance.brand,
  'couleur': instance.couleur,
  'anneeConstruction': instance.anneeConstruction,
  'numeroMoteur': instance.numeroMoteur,
  'numeroChassis': instance.numeroChassis,
  'dateDernierEntretien': instance.dateDernierEntretien?.toIso8601String(),
  'kilometrageProchainEntretien': instance.kilometrageProchainEntretien,
  'chauffeursAutorisesIds': instance.chauffeursAutorisesIds,
  'documents': instance.documents,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$TypeVehiculeEnumMap = {
  TypeVehicule.camion: 'camion',
  TypeVehicule.camionnette: 'camionnette',
  TypeVehicule.remorque: 'remorque',
  TypeVehicule.tracteur: 'tracteur',
  TypeVehicule.voiture: 'voiture',
};

const _$TypeCarrosserieEnumMap = {
  TypeCarrosserie.plateau: 'plateau',
  TypeCarrosserie.bache: 'bache',
  TypeCarrosserie.fourgon: 'fourgon',
  TypeCarrosserie.citerne: 'citerne',
  TypeCarrosserie.frigorifique: 'frigorifique',
  TypeCarrosserie.ampliroll: 'ampliroll',
};

const _$DisponibiliteVehiculeEnumMap = {
  DisponibiliteVehicule.disponible: 'disponible',
  DisponibiliteVehicule.enVoyage: 'enVoyage',
  DisponibiliteVehicule.maintenance: 'maintenance',
  DisponibiliteVehicule.horsService: 'horsService',
};

Chauffeur _$ChauffeurFromJson(Map<String, dynamic> json) => Chauffeur(
  id: Vehicle._idFromJson(json['id']),
  name: json['name'] as String? ?? '',
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  documents:
      (json['documents'] == null ? [] : json['documents'] as List<dynamic>)
          .map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$ChauffeurToJson(Chauffeur instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'documents': instance.documents,
};

Cargaison _$CargaisonFromJson(Map<String, dynamic> json) => Cargaison(
  id: Vehicle._idFromJson(json['id']),
  name: json['name'] as String? ?? '',
  description: json['description'] as String,
  poidsTotal: (json['poidsTotal'] as num).toDouble(),
  volumeTotal: (json['volumeTotal'] as num).toDouble(),
  produits: (json['produits'] as List<dynamic>)
      .map((e) => ProduitCargaison.fromJson(e as Map<String, dynamic>))
      .toList(),
  instructionsSpeciales: json['instructionsSpeciales'] as String?,
);

Map<String, dynamic> _$CargaisonToJson(Cargaison instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'poidsTotal': instance.poidsTotal,
  'volumeTotal': instance.volumeTotal,
  'produits': instance.produits,
  'instructionsSpeciales': instance.instructionsSpeciales,
};

ProduitCargaison _$ProduitCargaisonFromJson(Map<String, dynamic> json) =>
    ProduitCargaison(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      quantitePrevue: (json['quantitePrevue'] as num).toDouble(),
      quantiteChargee: (json['quantiteChargee'] as num?)?.toDouble() ?? 0,
      quantiteDechargee: (json['quantiteDechargee'] as num?)?.toDouble() ?? 0,
      unite: json['unite'] as String,
      poidsUnitaire: (json['poidsUnitaire'] as num).toDouble(),
      instructions: json['instructions'] as String?,
    );

Map<String, dynamic> _$ProduitCargaisonToJson(ProduitCargaison instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantitePrevue': instance.quantitePrevue,
      'quantiteChargee': instance.quantiteChargee,
      'quantiteDechargee': instance.quantiteDechargee,
      'unite': instance.unite,
      'poidsUnitaire': instance.poidsUnitaire,
      'instructions': instance.instructions,
    };

Agence _$AgenceFromJson(Map<String, dynamic> json) => Agence(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  adresse: json['adresse'] as String,
  ville: json['ville'] as String?,
  pays: json['pays'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  contact: json['contact'] as String?,
  telephone: json['telephone'] as String?,
);

Map<String, dynamic> _$AgenceToJson(Agence instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'adresse': instance.adresse,
  'ville': instance.ville,
  'pays': instance.pays,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'contact': instance.contact,
  'telephone': instance.telephone,
};

Chargement _$ChargementFromJson(Map<String, dynamic> json) => Chargement(
  id: (json['id'] as num).toInt(),
  status: json['status'] as String,
  dateDebutReelle: json['dateDebutReelle'] == null
      ? null
      : DateTime.parse(json['dateDebutReelle'] as String),
  dateFinReelle: json['dateFinReelle'] == null
      ? null
      : DateTime.parse(json['dateFinReelle'] as String),
  odometreChargement: (json['odometreChargement'] as num?)?.toInt(),
  produits: (json['produits'] as List<dynamic>)
      .map((e) => ProduitChargement.fromJson(e as Map<String, dynamic>))
      .toList(),
  observations: json['observations'] as String?,
);

Map<String, dynamic> _$ChargementToJson(Chargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'dateDebutReelle': instance.dateDebutReelle?.toIso8601String(),
      'dateFinReelle': instance.dateFinReelle?.toIso8601String(),
      'odometreChargement': instance.odometreChargement,
      'produits': instance.produits,
      'observations': instance.observations,
    };

ProduitChargement _$ProduitChargementFromJson(Map<String, dynamic> json) =>
    ProduitChargement(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      quantitePrevue: (json['quantitePrevue'] as num).toDouble(),
      quantiteChargee: (json['quantiteChargee'] as num?)?.toDouble() ?? 0,
      unite: json['unite'] as String,
      observations: json['observations'] as String?,
    );

Map<String, dynamic> _$ProduitChargementToJson(ProduitChargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantitePrevue': instance.quantitePrevue,
      'quantiteChargee': instance.quantiteChargee,
      'unite': instance.unite,
      'observations': instance.observations,
    };

Dechargement _$DechargementFromJson(Map<String, dynamic> json) => Dechargement(
  id: (json['id'] as num).toInt(),
  status: json['status'] as String,
  dateDebutReelle: json['dateDebutReelle'] == null
      ? null
      : DateTime.parse(json['dateDebutReelle'] as String),
  dateFinReelle: json['dateFinReelle'] == null
      ? null
      : DateTime.parse(json['dateFinReelle'] as String),
  odometreDechargement: (json['odometreDechargement'] as num?)?.toInt(),
  produits: (json['produits'] as List<dynamic>)
      .map((e) => ProduitDechargement.fromJson(e as Map<String, dynamic>))
      .toList(),
  observations: json['observations'] as String?,
  conforme: json['conforme'] as bool? ?? true,
  photoSignature: json['photoSignature'] as String?,
);

Map<String, dynamic> _$DechargementToJson(Dechargement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'dateDebutReelle': instance.dateDebutReelle?.toIso8601String(),
      'dateFinReelle': instance.dateFinReelle?.toIso8601String(),
      'odometreDechargement': instance.odometreDechargement,
      'produits': instance.produits,
      'observations': instance.observations,
      'conforme': instance.conforme,
      'photoSignature': instance.photoSignature,
    };

ProduitDechargement _$ProduitDechargementFromJson(Map<String, dynamic> json) =>
    ProduitDechargement(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      quantitePrevue: (json['quantitePrevue'] as num).toDouble(),
      quantiteDechargee: (json['quantiteDechargee'] as num?)?.toDouble() ?? 0,
      unite: json['unite'] as String,
      conforme: json['conforme'] as bool? ?? true,
      observations: json['observations'] as String?,
    );

Map<String, dynamic> _$ProduitDechargementToJson(
  ProduitDechargement instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'quantitePrevue': instance.quantitePrevue,
  'quantiteDechargee': instance.quantiteDechargee,
  'unite': instance.unite,
  'conforme': instance.conforme,
  'observations': instance.observations,
};

Document _$DocumentFromJson(Map<String, dynamic> json) => Document(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  typeDocument: json['typeDocument'] as String,
  dateExpiration: DateTime.parse(json['dateExpiration'] as String),
  status: json['status'] as String,
  url: json['url'] as String?,
);

Map<String, dynamic> _$DocumentToJson(Document instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'typeDocument': instance.typeDocument,
  'dateExpiration': instance.dateExpiration.toIso8601String(),
  'status': instance.status,
  'url': instance.url,
};
