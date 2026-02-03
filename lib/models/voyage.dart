import 'dart:convert';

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
  @JsonKey(name: 'date_depart_prevue', required: true)
  final DateTime dateDepartPrevue;
  @JsonKey(name: 'date_arrivee_prevue', required: true)
  final DateTime dateArriveePrevue;
  @JsonKey(defaultValue: null)
  final DateTime? dateDepartReelle;
  @JsonKey(defaultValue: null)
  final DateTime? dateArriveeReelle;
  @JsonKey(defaultValue: 0)
  final int? compteurDepart;
  @JsonKey(defaultValue: 0)
  final int? compteurRetour;
  @JsonKey(name: 'vehicle_id')
  final Vehicle vehicle;
  @JsonKey(name: 'chauffeur_id')
  final Chauffeur chauffeur;
  @JsonKey(name: 'cargaison_id')
  final Cargaison cargaison;
  @JsonKey(name: 'agence_depart_ids', fromJson: _parseAgencesFromJson)
  final List<Agence> agencesDepart;
  @JsonKey(name: 'agence_arrivee_ids', fromJson: _parseAgencesFromJson)
  final List<Agence> agencesArrivee;

  static List<Agence> _parseAgencesFromJson(dynamic json) {
    if (json == null || json == '' || json == false) {
      return [];
    }

    // Si c'est déjà une liste d'Agence (cas rare), on la retourne
    if (json is List<Agence>) {
      return json;
    }

    // Si c'est une liste vide
    if (json is List && json.isEmpty) {
      return [];
    }

    final List<Agence> agences = [];
    dynamic agenceIdJson;
    Map<String, dynamic>? agenceData;

    // Cas enrichi { id: ..., data: {...} }
    if (json is Map && json.containsKey('id')) {
      agenceIdJson = json['id'];
      agenceData = json['data'] as Map<String, dynamic>?;
    } else {
      agenceIdJson = json;
    }

    // Cas 1: C'est une liste d'IDs (comme [1185, 1188, 1189, 827])
    if (agenceIdJson is List) {
      for (var item in agenceIdJson) {
        // Chaque item peut être:
        // - Un nombre (1185)
        // - Une chaîne numérique ("1185")
        // - Une liste [id, nom]
        // - Un objet enrichi

        int? agenceId;
        String? agenceName;
        double? latitude;
        double? longitude;

        if (item is List && item.isNotEmpty) {
          // Format [id, nom]
          final first = item[0];
          agenceId = first is int ? first : int.tryParse(first.toString());

          if (item.length > 1 && item[1] is String) {
            agenceName = item[1] as String;
          }
        } else if (item is int) {
          agenceId = item;
        } else if (item is String) {
          // Pourrait être "1185" ou "1185, NomAgence"
          if (item.contains(',')) {
            final parts = item.split(',');
            agenceId = int.tryParse(parts[0].trim());
            if (parts.length > 1) {
              agenceName = parts[1].trim();
            }
          } else {
            agenceId = int.tryParse(item);
          }
        } else if (item is Map) {
          // Objet enrichi
          final id = item['id'];
          agenceId = id is int ? id : int.tryParse(id?.toString() ?? '');

          if (item['name'] is String) {
            agenceName = item['name'] as String;
          }

          latitude = (item['latitude'] as num?)?.toDouble();
          longitude = (item['longitude'] as num?)?.toDouble();
        }

        if (agenceId != null) {
          // Données enrichies (si disponibles)
          if (agenceData != null) {
            latitude ??= (agenceData['latitude'] as num?)?.toDouble();
            longitude ??= (agenceData['longitude'] as num?)?.toDouble();
            if (agenceData['name'] is String && agenceName == null) {
              agenceName = agenceData['name'];
            }
          }

          final agence = Agence(
            id: agenceId,
            name: agenceName ?? 'Agence $agenceId',
            adresse: '',
            latitude: latitude,
            longitude: longitude,
          );

          // Éviter les doublons
          if (!agences.any((a) => a.id == agenceId)) {
            agences.add(agence);
          }
        }
      }
    }
    // Cas 2: C'est un seul ID (pour compatibilité avec l'ancien format)
    else {
      int? agenceId;
      String? agenceName;
      double? latitude;
      double? longitude;

      // Cas "12,34"
      if (agenceIdJson is String && agenceIdJson.contains(',')) {
        agenceId = int.tryParse(agenceIdJson.split(',').first);
        final parts = agenceIdJson.split(',');
        if (parts.length > 1) {
          agenceName = parts[1].trim();
        }
      }
      // Cas int ou string numérique
      else {
        agenceId = agenceIdJson is int
            ? agenceIdJson
            : int.tryParse(agenceIdJson.toString());
      }

      if (agenceId != null) {
        // Données enrichies
        if (agenceData != null) {
          latitude = (agenceData['latitude'] as num?)?.toDouble();
          longitude = (agenceData['longitude'] as num?)?.toDouble();
          if (agenceData['name'] is String) {
            agenceName = agenceData['name'];
          }
        }

        final agence = Agence(
          id: agenceId,
          name: agenceName ?? 'Agence $agenceId',
          adresse: '',
          latitude: latitude,
          longitude: longitude,
        );
        agences.add(agence);
      }
    }

    return agences;
  }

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
    required this.agencesDepart,
    required this.agencesArrivee,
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

  factory Voyage.fromJson(Map<String, dynamic> json) {
    try {
      print('🔄 Début du parsing Voyage: ${json['id']}');
      var cleanedJson = Map<String, dynamic>.from(json);

      // Vérification des champs requis
      if (!cleanedJson.containsKey('id'))
        throw FormatException('Champ id manquant');
      if (!cleanedJson.containsKey('name'))
        throw FormatException('Champ name manquant');
      if (!cleanedJson.containsKey('status'))
        throw FormatException('Champ status manquant');

      try {
        // Parsing et nettoyage des dates
        print('  📅 Parsing des dates...');
        if (cleanedJson['date_depart_prevue'] == null)
          throw FormatException('date_depart_prevue est requis');
        if (cleanedJson['date_arrivee_prevue'] == null)
          throw FormatException('date_arrivee_prevue est requis');

        // Gérer les valeurs false pour les dates réelles
        if (cleanedJson['date_depart_reelle'] == false)
          cleanedJson['date_depart_reelle'] = null;
        if (cleanedJson['date_arrivee_reelle'] == false)
          cleanedJson['date_arrivee_reelle'] = null;
      } catch (e) {
        print('❌ Erreur lors du parsing des dates: $e');
        rethrow;
      }

      try {
        // Parsing et nettoyage des relations
        print('  🔗 Parsing des relations...');
        if (cleanedJson['vehicle_id'] == null)
          throw FormatException('vehicle_id est requis');
        if (cleanedJson['chauffeur_id'] == null)
          throw FormatException('chauffeur_id est requis');
        if (cleanedJson['cargaison_id'] == null)
          throw FormatException('cargaison_id est requis');

        // S'assurer que les champs requis ont des valeurs par défaut
        cleanedJson['create_date'] ??= DateTime.now().toIso8601String();
        cleanedJson['write_date'] ??= DateTime.now().toIso8601String();
        cleanedJson['instructions_particulieres'] ??= '';
        cleanedJson['chargements'] ??= [];
        cleanedJson['dechargements'] ??= [];
        cleanedJson['messages'] ??= [];
        cleanedJson['positionsGps'] ??= [];
        cleanedJson['isEnRetour'] ??= false;
        cleanedJson['livraisonConfirmee'] ??= false;
        cleanedJson['notificationEnvoyee'] ??= false;

        // Convertir les compteurs en entiers
        if (cleanedJson['compteur_depart'] is double) {
          cleanedJson['compteur_depart'] = cleanedJson['compteur_depart']
              .toInt();
        }
        if (cleanedJson['compteur_retour'] is double) {
          cleanedJson['compteur_retour'] = cleanedJson['compteur_retour']
              .toInt();
        }

        // Enrichir les données des agences avec les coordonnées GPS si disponibles
        if (cleanedJson.containsKey('agence_depart_data')) {
          final agenceData = cleanedJson['agence_depart_data'] as Map<String, dynamic>?;
          if (agenceData != null && cleanedJson['agence_depart_ids'] != null) {
            // Créer un objet enrichi pour l'agence de départ
            cleanedJson['agence_depart_ids'] = {
              'id': cleanedJson['agence_depart_ids'],
              'data': agenceData,
            };
          }
          cleanedJson.remove('agence_depart_data');
        }
        
        if (cleanedJson.containsKey('agence_arrivee_data')) {
          final agenceData = cleanedJson['agence_arrivee_data'] as Map<String, dynamic>?;
          if (agenceData != null && cleanedJson['agence_arrivee_ids'] != null) {
            // Créer un objet enrichi pour l'agence d'arrivée
            cleanedJson['agence_arrivee_ids'] = {
              'id': cleanedJson['agence_arrivee_ids'],
              'data': agenceData,
            };
          }
          cleanedJson.remove('agence_arrivee_data');
        }
        
        // Normaliser aussi les clés en camelCase attendues par certains parseurs
        // (compatibilité avec d'anciennes versions générées)
        cleanedJson['dateDepartPrevue'] =
            cleanedJson['date_depart_prevue'] ?? cleanedJson['dateDepartPrevue'];
        cleanedJson['dateArriveePrevue'] = cleanedJson['date_arrivee_prevue'] ??
            cleanedJson['dateArriveePrevue'];
        cleanedJson['dateDepartReelle'] =
            cleanedJson['date_depart_reelle'] == false
                ? null
                : (cleanedJson['date_depart_reelle'] ??
                    cleanedJson['dateDepartReelle']);
        cleanedJson['dateArriveeReelle'] =
            cleanedJson['date_arrivee_reelle'] == false
                ? null
                : (cleanedJson['date_arrivee_reelle'] ??
                    cleanedJson['dateArriveeReelle']);
        cleanedJson['compteurDepart'] =
            cleanedJson['compteur_depart'] ?? cleanedJson['compteurDepart'];
        cleanedJson['compteurRetour'] =
            cleanedJson['compteur_retour'] ?? cleanedJson['compteurRetour'];
        cleanedJson['createdAt'] =
            cleanedJson['create_date'] ?? cleanedJson['createdAt'];
        cleanedJson['updatedAt'] =
            cleanedJson['write_date'] ?? cleanedJson['updatedAt'];
        // Normaliser `instructions_particulieres` — certains endpoints renvoient
        // `false` (bool) au lieu d'une chaîne. Garantir une String ou null.
        final dynamic _rawInstructions = cleanedJson['instructions_particulieres'] ??
            cleanedJson['instructionsParticulieres'];
        if (_rawInstructions is bool) {
          // false -> empty string, true -> 'true'
          cleanedJson['instructionsParticulieres'] = _rawInstructions ? 'true' : '';
        } else if (_rawInstructions == null) {
          cleanedJson['instructionsParticulieres'] = '';
        } else {
          cleanedJson['instructionsParticulieres'] = _rawInstructions.toString();
        }

        print('JSON nettoyé: $cleanedJson');
      } catch (e) {
        print('❌ Erreur lors du parsing des relations: $e');
        rethrow;
      }

      try {
        final voyage = _$VoyageFromJson(cleanedJson);
        print('✅ Parsing Voyage réussi');
        return voyage;
      } catch (e) {
        // Fallback de compat: construire l'objet manuellement si les clés "required" ne correspondent pas
        final String err = e.toString();
        final bool isMissingRequired =
            err.contains('MissingRequiredKeysException') ||
            err.contains('Required keys are missing');
        if (!isMissingRequired) rethrow;

        DateTime _parseDate(dynamic v) {
          if (v == null || v == false) return DateTime.now();
          final s = v.toString();
          DateTime? dt = DateTime.tryParse(s);
          if (dt != null) return dt;
          if (s.contains(' ')) {
            dt = DateTime.tryParse(s.replaceFirst(' ', 'T'));
            if (dt != null) return dt;
          }
          return DateTime.now();
        }

        int? _asInt(dynamic v) {
          if (v == null) return null;
          if (v is int) return v;
          if (v is double) return v.toInt();
          return int.tryParse(v.toString());
        }

        final vehicle = Vehicle(
          id: _asInt(cleanedJson['vehicle_id']) ?? 0,
          name: (cleanedJson['vehicle_name'] ?? '').toString(),
          licensePlate: '',
          documents: const [],
          createdAt: _parseDate(cleanedJson['create_date']),
          updatedAt: _parseDate(cleanedJson['write_date']),
        );
        final chauffeur = Chauffeur(
          id: _asInt(cleanedJson['chauffeur_id']) ?? 0,
          name: (cleanedJson['chauffeur_name'] ?? '').toString(),
          documents: const [],
        );
        final cargaison = Cargaison(
          id: _asInt(cleanedJson['cargaison_id']) ?? 0,
          name: (cleanedJson['cargaison_name'] ?? '').toString(),
          description:
              (cleanedJson['cargaison_name'] ?? '').toString(),
          poidsTotal: 0.0,
          volumeTotal: 0.0,
          produits: const [],
        );

        final voyage = Voyage(
          id: _asInt(cleanedJson['id']) ?? 0,
          name: (cleanedJson['name'] ?? '').toString(),
          status: (cleanedJson['status'] ?? '').toString(),
          dateDepartPrevue:
              _parseDate(cleanedJson['date_depart_prevue'] ?? cleanedJson['dateDepartPrevue']),
          dateArriveePrevue:
              _parseDate(cleanedJson['date_arrivee_prevue'] ?? cleanedJson['dateArriveePrevue']),
          dateDepartReelle: cleanedJson['date_depart_reelle'] == false
              ? null
              : (cleanedJson['date_depart_reelle'] != null
                  ? _parseDate(cleanedJson['date_depart_reelle'])
                  : null),
          dateArriveeReelle: cleanedJson['date_arrivee_reelle'] == false
              ? null
              : (cleanedJson['date_arrivee_reelle'] != null
                  ? _parseDate(cleanedJson['date_arrivee_reelle'])
                  : null),
          compteurDepart: _asInt(cleanedJson['compteur_depart']) ?? 0,
          compteurRetour: _asInt(cleanedJson['compteur_retour']) ?? 0,
          vehicle: vehicle,
          chauffeur: chauffeur,
          cargaison: cargaison,
          agencesDepart: Voyage._parseAgencesFromJson(
            cleanedJson['agence_depart_ids'],
          ),
          agencesArrivee: Voyage._parseAgencesFromJson(
            cleanedJson['agence_arrivee_ids'],
          ),
          instructionsParticulieres:
              (cleanedJson['instructions_particulieres'] ?? '').toString(),
          chargements: const [],
          dechargements: const [],
          createdAt: _parseDate(cleanedJson['create_date']),
          updatedAt: _parseDate(cleanedJson['write_date']),
          isEnRetour:
              (cleanedJson['isEnRetour'] as bool?) ?? false,
          livraisonConfirmee:
              (cleanedJson['livraisonConfirmee'] as bool?) ?? false,
          positionsGps: const [],
          messages: const [],
          notificationEnvoyee:
              (cleanedJson['notificationEnvoyee'] as bool?) ?? false,
        );
        print('✅ Parsing Voyage réussi via fallback');
        return voyage;
      }
    } catch (e, stackTrace) {
      print('❌ Erreur lors du parsing du Voyage:');
      print('  JSON: $json');
      print('  Erreur: $e');
      print('  StackTrace: $stackTrace');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => _$VoyageToJson(this);

  VoyagesCompanion toCompanion() {
    // Convertir les listes d'agences en JSON pour stockage
    final agencesDepartJson = agencesDepart.map((a) => {
      'id': a.id,
      'name': a.name, // Stocker le nom avec l'ID
      if (a.latitude != null) 'latitude': a.latitude,
      if (a.longitude != null) 'longitude': a.longitude,
    }).toList();

    final agencesArriveeJson = agencesArrivee.map((a) => {
      'id': a.id,
      'name': a.name, // Stocker le nom avec l'ID
      if (a.latitude != null) 'latitude': a.latitude,
      if (a.longitude != null) 'longitude': a.longitude,
    }).toList();


    // Pour la rétrocompatibilité, garder aussi les premières agences
    final firstAgenceDepart = agencesDepart.isNotEmpty ? agencesDepart.first : null;
    final firstAgenceArrivee = agencesArrivee.isNotEmpty ? agencesArrivee.first : null;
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
      vehicleName: Value(vehicle.name), // Sauvegarder le nom du véhicule
      chauffeurId: Value(chauffeur.id),
      chauffeurName: Value(chauffeur.name), // Sauvegarder le nom du chauffeur
      cargaisonId: Value(cargaison.id),
      cargaisonName: Value(cargaison.name), // Sauvegarder le nom de la cargaison
      agenceDepartId: Value(firstAgenceDepart?.id),
      agenceDepartName: Value(firstAgenceDepart?.name), // Ici, utilisez le nom de l'agence
      agenceArriveeId: Value(firstAgenceArrivee?.id),
      agenceArriveeName: Value(firstAgenceArrivee?.name), // Ici, utilisez le nom de l'agence
      agenceDepartIds: Value(jsonEncode(agencesDepartJson)),
      agenceArriveeIds: Value(jsonEncode(agencesArriveeJson)),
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
  bool get isArrivee => status == 'arrivee';
  bool get isRetour => status == 'retour';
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
      case 'arrivee':
        return 'Arrivée';
      case 'retour':
        return 'En retour';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }

  bool get peutDemarrer => isPlanifie;
  bool get peutArriver => isEnCours;
  bool get peutDemarrerRetour => isArrivee;
  bool get peutTerminer => isRetour;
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
    List<Agence>? agencesDepart,        // Changé ici
    List<Agence>? agencesArrivee,       // Changé ici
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
      agencesDepart: agencesDepart ?? this.agencesDepart,        // Changé ici
      agencesArrivee: agencesArrivee ?? this.agencesArrivee,     // Changé ici
      instructionsParticulieres:
          instructionsParticulieres ?? this.instructionsParticulieres,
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
  @JsonKey(fromJson: _idFromJson)
  final int id;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(defaultValue: '')
  final String licensePlate;

  static int _idFromJson(dynamic json) {
    if (json is List && json.isNotEmpty) {
      return json[0] as int;
    } else if (json is int) {
      return json;
    } else if (json is String) {
      return int.parse(json);
    }
    throw FormatException('Invalid ID format: $json');
  }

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

  factory Vehicle.fromJson(Map<String, dynamic> json) =>
      _$VehicleFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleToJson(this);

  // Getters utilitaires
  bool get estDisponible => disponibilite == DisponibiliteVehicule.disponible;
  bool get estEnMaintenance =>
      disponibilite == DisponibiliteVehicule.maintenance;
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
    return documents
        .where((doc) => doc.expireBientot && !doc.estExpire)
        .toList();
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
      kilometrageProchainEntretien:
          kilometrageProchainEntretien ?? this.kilometrageProchainEntretien,
      chauffeursAutorisesIds:
          chauffeursAutorisesIds ?? this.chauffeursAutorisesIds,
      documents: documents ?? this.documents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// Enums pour Vehicle
enum TypeVehicule { camion, camionnette, remorque, tracteur, voiture }

enum TypeCarrosserie {
  plateau,
  bache,
  fourgon,
  citerne,
  frigorifique,
  ampliroll,
}

enum DisponibiliteVehicule { disponible, enVoyage, maintenance, horsService }

@JsonSerializable()
class Chauffeur {
  @JsonKey(fromJson: Vehicle._idFromJson)
  final int id;
  @JsonKey(defaultValue: '')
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

  factory Chauffeur.fromJson(Map<String, dynamic> json) =>
      _$ChauffeurFromJson(json);
  Map<String, dynamic> toJson() => _$ChauffeurToJson(this);
}

@JsonSerializable()
class Cargaison {
  @JsonKey(fromJson: Vehicle._idFromJson)
  final int id;
  @JsonKey(defaultValue: '')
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

  factory Cargaison.fromJson(Map<String, dynamic> json) =>
      _$CargaisonFromJson(json);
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

  factory ProduitCargaison.fromJson(Map<String, dynamic> json) =>
      _$ProduitCargaisonFromJson(json);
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

  // Ajoute cette méthode pour permettre l'enrichissement
  Agence copyWith({
    int? id,
    String? name,
    String? adresse,
    String? ville,
    String? pays,
    double? latitude,
    double? longitude,
    String? contact,
    String? telephone,
  }) {
    return Agence(
      id: id ?? this.id,
      name: name ?? this.name,
      adresse: adresse ?? this.adresse,
      ville: ville ?? this.ville,
      pays: pays ?? this.pays,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      contact: contact ?? this.contact,
      telephone: telephone ?? this.telephone,
    );
  }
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

  factory Chargement.fromJson(Map<String, dynamic> json) =>
      _$ChargementFromJson(json);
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

  factory ProduitChargement.fromJson(Map<String, dynamic> json) =>
      _$ProduitChargementFromJson(json);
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

  factory Dechargement.fromJson(Map<String, dynamic> json) =>
      _$DechargementFromJson(json);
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

  factory ProduitDechargement.fromJson(Map<String, dynamic> json) =>
      _$ProduitDechargementFromJson(json);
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

  factory Document.fromJson(Map<String, dynamic> json) =>
      _$DocumentFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentToJson(this);

  bool get estExpire => DateTime.now().isAfter(dateExpiration);
  bool get expireBientot {
    final joursRestants = dateExpiration.difference(DateTime.now()).inDays;
    return joursRestants <= 30 && joursRestants > 0;
  }
}
