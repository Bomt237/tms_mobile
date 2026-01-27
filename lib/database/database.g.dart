// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $VoyagesTable extends Voyages with TableInfo<$VoyagesTable, VoyageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoyagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createDateMeta = const VerificationMeta(
    'createDate',
  );
  @override
  late final GeneratedColumn<DateTime> createDate = GeneratedColumn<DateTime>(
    'create_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateDepartPrevueMeta = const VerificationMeta(
    'dateDepartPrevue',
  );
  @override
  late final GeneratedColumn<DateTime> dateDepartPrevue =
      GeneratedColumn<DateTime>(
        'date_depart_prevue',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dateArriveePrevueMeta = const VerificationMeta(
    'dateArriveePrevue',
  );
  @override
  late final GeneratedColumn<DateTime> dateArriveePrevue =
      GeneratedColumn<DateTime>(
        'date_arrivee_prevue',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dateDepartReelleMeta = const VerificationMeta(
    'dateDepartReelle',
  );
  @override
  late final GeneratedColumn<DateTime> dateDepartReelle =
      GeneratedColumn<DateTime>(
        'date_depart_reelle',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dateArriveeReelleMeta = const VerificationMeta(
    'dateArriveeReelle',
  );
  @override
  late final GeneratedColumn<DateTime> dateArriveeReelle =
      GeneratedColumn<DateTime>(
        'date_arrivee_reelle',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _compteurDepartMeta = const VerificationMeta(
    'compteurDepart',
  );
  @override
  late final GeneratedColumn<int> compteurDepart = GeneratedColumn<int>(
    'compteur_depart',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _compteurRetourMeta = const VerificationMeta(
    'compteurRetour',
  );
  @override
  late final GeneratedColumn<int> compteurRetour = GeneratedColumn<int>(
    'compteur_retour',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleNameMeta = const VerificationMeta(
    'vehicleName',
  );
  @override
  late final GeneratedColumn<String> vehicleName = GeneratedColumn<String>(
    'vehicle_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chauffeurIdMeta = const VerificationMeta(
    'chauffeurId',
  );
  @override
  late final GeneratedColumn<int> chauffeurId = GeneratedColumn<int>(
    'chauffeur_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chauffeurNameMeta = const VerificationMeta(
    'chauffeurName',
  );
  @override
  late final GeneratedColumn<String> chauffeurName = GeneratedColumn<String>(
    'chauffeur_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transporteurIdMeta = const VerificationMeta(
    'transporteurId',
  );
  @override
  late final GeneratedColumn<int> transporteurId = GeneratedColumn<int>(
    'transporteur_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cargaisonIdMeta = const VerificationMeta(
    'cargaisonId',
  );
  @override
  late final GeneratedColumn<int> cargaisonId = GeneratedColumn<int>(
    'cargaison_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cargaisonNameMeta = const VerificationMeta(
    'cargaisonName',
  );
  @override
  late final GeneratedColumn<String> cargaisonName = GeneratedColumn<String>(
    'cargaison_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceDepartIdMeta = const VerificationMeta(
    'agenceDepartId',
  );
  @override
  late final GeneratedColumn<int> agenceDepartId = GeneratedColumn<int>(
    'agence_depart_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceDepartNameMeta = const VerificationMeta(
    'agenceDepartName',
  );
  @override
  late final GeneratedColumn<String> agenceDepartName = GeneratedColumn<String>(
    'agence_depart_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceArriveeIdMeta = const VerificationMeta(
    'agenceArriveeId',
  );
  @override
  late final GeneratedColumn<int> agenceArriveeId = GeneratedColumn<int>(
    'agence_arrivee_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceArriveeNameMeta = const VerificationMeta(
    'agenceArriveeName',
  );
  @override
  late final GeneratedColumn<String> agenceArriveeName =
      GeneratedColumn<String>(
        'agence_arrivee_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _agenceDepartIdsMeta = const VerificationMeta(
    'agenceDepartIds',
  );
  @override
  late final GeneratedColumn<String> agenceDepartIds = GeneratedColumn<String>(
    'agence_depart_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _zoneDeportIdsMeta = const VerificationMeta(
    'zoneDeportIds',
  );
  @override
  late final GeneratedColumn<String> zoneDeportIds = GeneratedColumn<String>(
    'zone_deport_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceArriveeIdsMeta = const VerificationMeta(
    'agenceArriveeIds',
  );
  @override
  late final GeneratedColumn<String> agenceArriveeIds = GeneratedColumn<String>(
    'agence_arrivee_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _zoneArriveeIdsMeta = const VerificationMeta(
    'zoneArriveeIds',
  );
  @override
  late final GeneratedColumn<String> zoneArriveeIds = GeneratedColumn<String>(
    'zone_arrivee_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instructionsParticulieresMeta =
      const VerificationMeta('instructionsParticulieres');
  @override
  late final GeneratedColumn<String> instructionsParticulieres =
      GeneratedColumn<String>(
        'instructions_particulieres',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceParcourueMeta = const VerificationMeta(
    'distanceParcourue',
  );
  @override
  late final GeneratedColumn<double> distanceParcourue =
      GeneratedColumn<double>(
        'distance_parcourue',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _routePlanifieeMeta = const VerificationMeta(
    'routePlanifiee',
  );
  @override
  late final GeneratedColumn<String> routePlanifiee = GeneratedColumn<String>(
    'route_planifiee',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEnRetourMeta = const VerificationMeta(
    'isEnRetour',
  );
  @override
  late final GeneratedColumn<bool> isEnRetour = GeneratedColumn<bool>(
    'is_en_retour',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_en_retour" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _codeConfirmationMeta = const VerificationMeta(
    'codeConfirmation',
  );
  @override
  late final GeneratedColumn<String> codeConfirmation = GeneratedColumn<String>(
    'code_confirmation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _livraisonConfirmeeMeta =
      const VerificationMeta('livraisonConfirmee');
  @override
  late final GeneratedColumn<bool> livraisonConfirmee = GeneratedColumn<bool>(
    'livraison_confirmee',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("livraison_confirmee" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _heureRetardMeta = const VerificationMeta(
    'heureRetard',
  );
  @override
  late final GeneratedColumn<DateTime> heureRetard = GeneratedColumn<DateTime>(
    'heure_retard',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreTentativesCodeMeta =
      const VerificationMeta('nombreTentativesCode');
  @override
  late final GeneratedColumn<int> nombreTentativesCode = GeneratedColumn<int>(
    'nombre_tentatives_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notificationEnvoyeeMeta =
      const VerificationMeta('notificationEnvoyee');
  @override
  late final GeneratedColumn<bool> notificationEnvoyee = GeneratedColumn<bool>(
    'notification_envoyee',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notification_envoyee" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _photoSignatureMeta = const VerificationMeta(
    'photoSignature',
  );
  @override
  late final GeneratedColumn<String> photoSignature = GeneratedColumn<String>(
    'photo_signature',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeDepartMeta = const VerificationMeta(
    'latitudeDepart',
  );
  @override
  late final GeneratedColumn<double> latitudeDepart = GeneratedColumn<double>(
    'latitude_depart',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeDepartMeta = const VerificationMeta(
    'longitudeDepart',
  );
  @override
  late final GeneratedColumn<double> longitudeDepart = GeneratedColumn<double>(
    'longitude_depart',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeArriveeMeta = const VerificationMeta(
    'latitudeArrivee',
  );
  @override
  late final GeneratedColumn<double> latitudeArrivee = GeneratedColumn<double>(
    'latitude_arrivee',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeArriveeMeta = const VerificationMeta(
    'longitudeArrivee',
  );
  @override
  late final GeneratedColumn<double> longitudeArrivee = GeneratedColumn<double>(
    'longitude_arrivee',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revenuVoyageMeta = const VerificationMeta(
    'revenuVoyage',
  );
  @override
  late final GeneratedColumn<double> revenuVoyage = GeneratedColumn<double>(
    'revenu_voyage',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyIdMeta = const VerificationMeta(
    'currencyId',
  );
  @override
  late final GeneratedColumn<int> currencyId = GeneratedColumn<int>(
    'currency_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    name,
    status,
    writeDate,
    createDate,
    dateDepartPrevue,
    dateArriveePrevue,
    dateDepartReelle,
    dateArriveeReelle,
    compteurDepart,
    compteurRetour,
    vehicleId,
    vehicleName,
    chauffeurId,
    chauffeurName,
    transporteurId,
    cargaisonId,
    cargaisonName,
    agenceDepartId,
    agenceDepartName,
    agenceArriveeId,
    agenceArriveeName,
    agenceDepartIds,
    zoneDeportIds,
    agenceArriveeIds,
    zoneArriveeIds,
    instructionsParticulieres,
    createdAt,
    updatedAt,
    distanceParcourue,
    routePlanifiee,
    isEnRetour,
    codeConfirmation,
    livraisonConfirmee,
    heureRetard,
    nombreTentativesCode,
    notificationEnvoyee,
    photoSignature,
    latitudeDepart,
    longitudeDepart,
    latitudeArrivee,
    longitudeArrivee,
    revenuVoyage,
    currencyId,
    synchronise,
    active,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voyages';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoyageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('create_date')) {
      context.handle(
        _createDateMeta,
        createDate.isAcceptableOrUnknown(data['create_date']!, _createDateMeta),
      );
    }
    if (data.containsKey('date_depart_prevue')) {
      context.handle(
        _dateDepartPrevueMeta,
        dateDepartPrevue.isAcceptableOrUnknown(
          data['date_depart_prevue']!,
          _dateDepartPrevueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateDepartPrevueMeta);
    }
    if (data.containsKey('date_arrivee_prevue')) {
      context.handle(
        _dateArriveePrevueMeta,
        dateArriveePrevue.isAcceptableOrUnknown(
          data['date_arrivee_prevue']!,
          _dateArriveePrevueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateArriveePrevueMeta);
    }
    if (data.containsKey('date_depart_reelle')) {
      context.handle(
        _dateDepartReelleMeta,
        dateDepartReelle.isAcceptableOrUnknown(
          data['date_depart_reelle']!,
          _dateDepartReelleMeta,
        ),
      );
    }
    if (data.containsKey('date_arrivee_reelle')) {
      context.handle(
        _dateArriveeReelleMeta,
        dateArriveeReelle.isAcceptableOrUnknown(
          data['date_arrivee_reelle']!,
          _dateArriveeReelleMeta,
        ),
      );
    }
    if (data.containsKey('compteur_depart')) {
      context.handle(
        _compteurDepartMeta,
        compteurDepart.isAcceptableOrUnknown(
          data['compteur_depart']!,
          _compteurDepartMeta,
        ),
      );
    }
    if (data.containsKey('compteur_retour')) {
      context.handle(
        _compteurRetourMeta,
        compteurRetour.isAcceptableOrUnknown(
          data['compteur_retour']!,
          _compteurRetourMeta,
        ),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('vehicle_name')) {
      context.handle(
        _vehicleNameMeta,
        vehicleName.isAcceptableOrUnknown(
          data['vehicle_name']!,
          _vehicleNameMeta,
        ),
      );
    }
    if (data.containsKey('chauffeur_id')) {
      context.handle(
        _chauffeurIdMeta,
        chauffeurId.isAcceptableOrUnknown(
          data['chauffeur_id']!,
          _chauffeurIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chauffeurIdMeta);
    }
    if (data.containsKey('chauffeur_name')) {
      context.handle(
        _chauffeurNameMeta,
        chauffeurName.isAcceptableOrUnknown(
          data['chauffeur_name']!,
          _chauffeurNameMeta,
        ),
      );
    }
    if (data.containsKey('transporteur_id')) {
      context.handle(
        _transporteurIdMeta,
        transporteurId.isAcceptableOrUnknown(
          data['transporteur_id']!,
          _transporteurIdMeta,
        ),
      );
    }
    if (data.containsKey('cargaison_id')) {
      context.handle(
        _cargaisonIdMeta,
        cargaisonId.isAcceptableOrUnknown(
          data['cargaison_id']!,
          _cargaisonIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cargaisonIdMeta);
    }
    if (data.containsKey('cargaison_name')) {
      context.handle(
        _cargaisonNameMeta,
        cargaisonName.isAcceptableOrUnknown(
          data['cargaison_name']!,
          _cargaisonNameMeta,
        ),
      );
    }
    if (data.containsKey('agence_depart_id')) {
      context.handle(
        _agenceDepartIdMeta,
        agenceDepartId.isAcceptableOrUnknown(
          data['agence_depart_id']!,
          _agenceDepartIdMeta,
        ),
      );
    }
    if (data.containsKey('agence_depart_name')) {
      context.handle(
        _agenceDepartNameMeta,
        agenceDepartName.isAcceptableOrUnknown(
          data['agence_depart_name']!,
          _agenceDepartNameMeta,
        ),
      );
    }
    if (data.containsKey('agence_arrivee_id')) {
      context.handle(
        _agenceArriveeIdMeta,
        agenceArriveeId.isAcceptableOrUnknown(
          data['agence_arrivee_id']!,
          _agenceArriveeIdMeta,
        ),
      );
    }
    if (data.containsKey('agence_arrivee_name')) {
      context.handle(
        _agenceArriveeNameMeta,
        agenceArriveeName.isAcceptableOrUnknown(
          data['agence_arrivee_name']!,
          _agenceArriveeNameMeta,
        ),
      );
    }
    if (data.containsKey('agence_depart_ids')) {
      context.handle(
        _agenceDepartIdsMeta,
        agenceDepartIds.isAcceptableOrUnknown(
          data['agence_depart_ids']!,
          _agenceDepartIdsMeta,
        ),
      );
    }
    if (data.containsKey('zone_deport_ids')) {
      context.handle(
        _zoneDeportIdsMeta,
        zoneDeportIds.isAcceptableOrUnknown(
          data['zone_deport_ids']!,
          _zoneDeportIdsMeta,
        ),
      );
    }
    if (data.containsKey('agence_arrivee_ids')) {
      context.handle(
        _agenceArriveeIdsMeta,
        agenceArriveeIds.isAcceptableOrUnknown(
          data['agence_arrivee_ids']!,
          _agenceArriveeIdsMeta,
        ),
      );
    }
    if (data.containsKey('zone_arrivee_ids')) {
      context.handle(
        _zoneArriveeIdsMeta,
        zoneArriveeIds.isAcceptableOrUnknown(
          data['zone_arrivee_ids']!,
          _zoneArriveeIdsMeta,
        ),
      );
    }
    if (data.containsKey('instructions_particulieres')) {
      context.handle(
        _instructionsParticulieresMeta,
        instructionsParticulieres.isAcceptableOrUnknown(
          data['instructions_particulieres']!,
          _instructionsParticulieresMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('distance_parcourue')) {
      context.handle(
        _distanceParcourueMeta,
        distanceParcourue.isAcceptableOrUnknown(
          data['distance_parcourue']!,
          _distanceParcourueMeta,
        ),
      );
    }
    if (data.containsKey('route_planifiee')) {
      context.handle(
        _routePlanifieeMeta,
        routePlanifiee.isAcceptableOrUnknown(
          data['route_planifiee']!,
          _routePlanifieeMeta,
        ),
      );
    }
    if (data.containsKey('is_en_retour')) {
      context.handle(
        _isEnRetourMeta,
        isEnRetour.isAcceptableOrUnknown(
          data['is_en_retour']!,
          _isEnRetourMeta,
        ),
      );
    }
    if (data.containsKey('code_confirmation')) {
      context.handle(
        _codeConfirmationMeta,
        codeConfirmation.isAcceptableOrUnknown(
          data['code_confirmation']!,
          _codeConfirmationMeta,
        ),
      );
    }
    if (data.containsKey('livraison_confirmee')) {
      context.handle(
        _livraisonConfirmeeMeta,
        livraisonConfirmee.isAcceptableOrUnknown(
          data['livraison_confirmee']!,
          _livraisonConfirmeeMeta,
        ),
      );
    }
    if (data.containsKey('heure_retard')) {
      context.handle(
        _heureRetardMeta,
        heureRetard.isAcceptableOrUnknown(
          data['heure_retard']!,
          _heureRetardMeta,
        ),
      );
    }
    if (data.containsKey('nombre_tentatives_code')) {
      context.handle(
        _nombreTentativesCodeMeta,
        nombreTentativesCode.isAcceptableOrUnknown(
          data['nombre_tentatives_code']!,
          _nombreTentativesCodeMeta,
        ),
      );
    }
    if (data.containsKey('notification_envoyee')) {
      context.handle(
        _notificationEnvoyeeMeta,
        notificationEnvoyee.isAcceptableOrUnknown(
          data['notification_envoyee']!,
          _notificationEnvoyeeMeta,
        ),
      );
    }
    if (data.containsKey('photo_signature')) {
      context.handle(
        _photoSignatureMeta,
        photoSignature.isAcceptableOrUnknown(
          data['photo_signature']!,
          _photoSignatureMeta,
        ),
      );
    }
    if (data.containsKey('latitude_depart')) {
      context.handle(
        _latitudeDepartMeta,
        latitudeDepart.isAcceptableOrUnknown(
          data['latitude_depart']!,
          _latitudeDepartMeta,
        ),
      );
    }
    if (data.containsKey('longitude_depart')) {
      context.handle(
        _longitudeDepartMeta,
        longitudeDepart.isAcceptableOrUnknown(
          data['longitude_depart']!,
          _longitudeDepartMeta,
        ),
      );
    }
    if (data.containsKey('latitude_arrivee')) {
      context.handle(
        _latitudeArriveeMeta,
        latitudeArrivee.isAcceptableOrUnknown(
          data['latitude_arrivee']!,
          _latitudeArriveeMeta,
        ),
      );
    }
    if (data.containsKey('longitude_arrivee')) {
      context.handle(
        _longitudeArriveeMeta,
        longitudeArrivee.isAcceptableOrUnknown(
          data['longitude_arrivee']!,
          _longitudeArriveeMeta,
        ),
      );
    }
    if (data.containsKey('revenu_voyage')) {
      context.handle(
        _revenuVoyageMeta,
        revenuVoyage.isAcceptableOrUnknown(
          data['revenu_voyage']!,
          _revenuVoyageMeta,
        ),
      );
    }
    if (data.containsKey('currency_id')) {
      context.handle(
        _currencyIdMeta,
        currencyId.isAcceptableOrUnknown(data['currency_id']!, _currencyIdMeta),
      );
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoyageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoyageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      createDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}create_date'],
      ),
      dateDepartPrevue: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_depart_prevue'],
      )!,
      dateArriveePrevue: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_arrivee_prevue'],
      )!,
      dateDepartReelle: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_depart_reelle'],
      ),
      dateArriveeReelle: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_arrivee_reelle'],
      ),
      compteurDepart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}compteur_depart'],
      ),
      compteurRetour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}compteur_retour'],
      ),
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      )!,
      vehicleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_name'],
      ),
      chauffeurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chauffeur_id'],
      )!,
      chauffeurName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chauffeur_name'],
      ),
      transporteurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transporteur_id'],
      ),
      cargaisonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cargaison_id'],
      )!,
      cargaisonName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cargaison_name'],
      ),
      agenceDepartId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}agence_depart_id'],
      ),
      agenceDepartName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_depart_name'],
      ),
      agenceArriveeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}agence_arrivee_id'],
      ),
      agenceArriveeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_arrivee_name'],
      ),
      agenceDepartIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_depart_ids'],
      ),
      zoneDeportIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_deport_ids'],
      ),
      agenceArriveeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_arrivee_ids'],
      ),
      zoneArriveeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_arrivee_ids'],
      ),
      instructionsParticulieres: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions_particulieres'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      distanceParcourue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_parcourue'],
      ),
      routePlanifiee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_planifiee'],
      ),
      isEnRetour: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_en_retour'],
      )!,
      codeConfirmation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code_confirmation'],
      ),
      livraisonConfirmee: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}livraison_confirmee'],
      )!,
      heureRetard: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}heure_retard'],
      ),
      nombreTentativesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nombre_tentatives_code'],
      )!,
      notificationEnvoyee: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notification_envoyee'],
      )!,
      photoSignature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_signature'],
      ),
      latitudeDepart: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude_depart'],
      ),
      longitudeDepart: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude_depart'],
      ),
      latitudeArrivee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude_arrivee'],
      ),
      longitudeArrivee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude_arrivee'],
      ),
      revenuVoyage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}revenu_voyage'],
      ),
      currencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_id'],
      ),
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $VoyagesTable createAlias(String alias) {
    return $VoyagesTable(attachedDatabase, alias);
  }
}

class VoyageData extends DataClass implements Insertable<VoyageData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final String name;
  final String status;
  final DateTime? writeDate;
  final DateTime? createDate;
  final DateTime dateDepartPrevue;
  final DateTime dateArriveePrevue;
  final DateTime? dateDepartReelle;
  final DateTime? dateArriveeReelle;
  final int? compteurDepart;
  final int? compteurRetour;
  final int vehicleId;
  final String? vehicleName;
  final int chauffeurId;
  final String? chauffeurName;
  final int? transporteurId;
  final int cargaisonId;
  final String? cargaisonName;
  final int? agenceDepartId;
  final String? agenceDepartName;
  final int? agenceArriveeId;
  final String? agenceArriveeName;
  final String? agenceDepartIds;
  final String? zoneDeportIds;
  final String? agenceArriveeIds;
  final String? zoneArriveeIds;
  final String? instructionsParticulieres;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? distanceParcourue;
  final String? routePlanifiee;
  final bool isEnRetour;
  final String? codeConfirmation;
  final bool livraisonConfirmee;
  final DateTime? heureRetard;
  final int nombreTentativesCode;
  final bool notificationEnvoyee;
  final String? photoSignature;
  final double? latitudeDepart;
  final double? longitudeDepart;
  final double? latitudeArrivee;
  final double? longitudeArrivee;
  final double? revenuVoyage;
  final int? currencyId;
  final bool synchronise;
  final bool active;
  final String? notes;
  const VoyageData({
    required this.id,
    this.localUuid,
    this.serverId,
    required this.name,
    required this.status,
    this.writeDate,
    this.createDate,
    required this.dateDepartPrevue,
    required this.dateArriveePrevue,
    this.dateDepartReelle,
    this.dateArriveeReelle,
    this.compteurDepart,
    this.compteurRetour,
    required this.vehicleId,
    this.vehicleName,
    required this.chauffeurId,
    this.chauffeurName,
    this.transporteurId,
    required this.cargaisonId,
    this.cargaisonName,
    this.agenceDepartId,
    this.agenceDepartName,
    this.agenceArriveeId,
    this.agenceArriveeName,
    this.agenceDepartIds,
    this.zoneDeportIds,
    this.agenceArriveeIds,
    this.zoneArriveeIds,
    this.instructionsParticulieres,
    required this.createdAt,
    required this.updatedAt,
    this.distanceParcourue,
    this.routePlanifiee,
    required this.isEnRetour,
    this.codeConfirmation,
    required this.livraisonConfirmee,
    this.heureRetard,
    required this.nombreTentativesCode,
    required this.notificationEnvoyee,
    this.photoSignature,
    this.latitudeDepart,
    this.longitudeDepart,
    this.latitudeArrivee,
    this.longitudeArrivee,
    this.revenuVoyage,
    this.currencyId,
    required this.synchronise,
    required this.active,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['name'] = Variable<String>(name);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    if (!nullToAbsent || createDate != null) {
      map['create_date'] = Variable<DateTime>(createDate);
    }
    map['date_depart_prevue'] = Variable<DateTime>(dateDepartPrevue);
    map['date_arrivee_prevue'] = Variable<DateTime>(dateArriveePrevue);
    if (!nullToAbsent || dateDepartReelle != null) {
      map['date_depart_reelle'] = Variable<DateTime>(dateDepartReelle);
    }
    if (!nullToAbsent || dateArriveeReelle != null) {
      map['date_arrivee_reelle'] = Variable<DateTime>(dateArriveeReelle);
    }
    if (!nullToAbsent || compteurDepart != null) {
      map['compteur_depart'] = Variable<int>(compteurDepart);
    }
    if (!nullToAbsent || compteurRetour != null) {
      map['compteur_retour'] = Variable<int>(compteurRetour);
    }
    map['vehicle_id'] = Variable<int>(vehicleId);
    if (!nullToAbsent || vehicleName != null) {
      map['vehicle_name'] = Variable<String>(vehicleName);
    }
    map['chauffeur_id'] = Variable<int>(chauffeurId);
    if (!nullToAbsent || chauffeurName != null) {
      map['chauffeur_name'] = Variable<String>(chauffeurName);
    }
    if (!nullToAbsent || transporteurId != null) {
      map['transporteur_id'] = Variable<int>(transporteurId);
    }
    map['cargaison_id'] = Variable<int>(cargaisonId);
    if (!nullToAbsent || cargaisonName != null) {
      map['cargaison_name'] = Variable<String>(cargaisonName);
    }
    if (!nullToAbsent || agenceDepartId != null) {
      map['agence_depart_id'] = Variable<int>(agenceDepartId);
    }
    if (!nullToAbsent || agenceDepartName != null) {
      map['agence_depart_name'] = Variable<String>(agenceDepartName);
    }
    if (!nullToAbsent || agenceArriveeId != null) {
      map['agence_arrivee_id'] = Variable<int>(agenceArriveeId);
    }
    if (!nullToAbsent || agenceArriveeName != null) {
      map['agence_arrivee_name'] = Variable<String>(agenceArriveeName);
    }
    if (!nullToAbsent || agenceDepartIds != null) {
      map['agence_depart_ids'] = Variable<String>(agenceDepartIds);
    }
    if (!nullToAbsent || zoneDeportIds != null) {
      map['zone_deport_ids'] = Variable<String>(zoneDeportIds);
    }
    if (!nullToAbsent || agenceArriveeIds != null) {
      map['agence_arrivee_ids'] = Variable<String>(agenceArriveeIds);
    }
    if (!nullToAbsent || zoneArriveeIds != null) {
      map['zone_arrivee_ids'] = Variable<String>(zoneArriveeIds);
    }
    if (!nullToAbsent || instructionsParticulieres != null) {
      map['instructions_particulieres'] = Variable<String>(
        instructionsParticulieres,
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || distanceParcourue != null) {
      map['distance_parcourue'] = Variable<double>(distanceParcourue);
    }
    if (!nullToAbsent || routePlanifiee != null) {
      map['route_planifiee'] = Variable<String>(routePlanifiee);
    }
    map['is_en_retour'] = Variable<bool>(isEnRetour);
    if (!nullToAbsent || codeConfirmation != null) {
      map['code_confirmation'] = Variable<String>(codeConfirmation);
    }
    map['livraison_confirmee'] = Variable<bool>(livraisonConfirmee);
    if (!nullToAbsent || heureRetard != null) {
      map['heure_retard'] = Variable<DateTime>(heureRetard);
    }
    map['nombre_tentatives_code'] = Variable<int>(nombreTentativesCode);
    map['notification_envoyee'] = Variable<bool>(notificationEnvoyee);
    if (!nullToAbsent || photoSignature != null) {
      map['photo_signature'] = Variable<String>(photoSignature);
    }
    if (!nullToAbsent || latitudeDepart != null) {
      map['latitude_depart'] = Variable<double>(latitudeDepart);
    }
    if (!nullToAbsent || longitudeDepart != null) {
      map['longitude_depart'] = Variable<double>(longitudeDepart);
    }
    if (!nullToAbsent || latitudeArrivee != null) {
      map['latitude_arrivee'] = Variable<double>(latitudeArrivee);
    }
    if (!nullToAbsent || longitudeArrivee != null) {
      map['longitude_arrivee'] = Variable<double>(longitudeArrivee);
    }
    if (!nullToAbsent || revenuVoyage != null) {
      map['revenu_voyage'] = Variable<double>(revenuVoyage);
    }
    if (!nullToAbsent || currencyId != null) {
      map['currency_id'] = Variable<int>(currencyId);
    }
    map['synchronise'] = Variable<bool>(synchronise);
    map['active'] = Variable<bool>(active);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  VoyagesCompanion toCompanion(bool nullToAbsent) {
    return VoyagesCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      name: Value(name),
      status: Value(status),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      createDate: createDate == null && nullToAbsent
          ? const Value.absent()
          : Value(createDate),
      dateDepartPrevue: Value(dateDepartPrevue),
      dateArriveePrevue: Value(dateArriveePrevue),
      dateDepartReelle: dateDepartReelle == null && nullToAbsent
          ? const Value.absent()
          : Value(dateDepartReelle),
      dateArriveeReelle: dateArriveeReelle == null && nullToAbsent
          ? const Value.absent()
          : Value(dateArriveeReelle),
      compteurDepart: compteurDepart == null && nullToAbsent
          ? const Value.absent()
          : Value(compteurDepart),
      compteurRetour: compteurRetour == null && nullToAbsent
          ? const Value.absent()
          : Value(compteurRetour),
      vehicleId: Value(vehicleId),
      vehicleName: vehicleName == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleName),
      chauffeurId: Value(chauffeurId),
      chauffeurName: chauffeurName == null && nullToAbsent
          ? const Value.absent()
          : Value(chauffeurName),
      transporteurId: transporteurId == null && nullToAbsent
          ? const Value.absent()
          : Value(transporteurId),
      cargaisonId: Value(cargaisonId),
      cargaisonName: cargaisonName == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaisonName),
      agenceDepartId: agenceDepartId == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceDepartId),
      agenceDepartName: agenceDepartName == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceDepartName),
      agenceArriveeId: agenceArriveeId == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceArriveeId),
      agenceArriveeName: agenceArriveeName == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceArriveeName),
      agenceDepartIds: agenceDepartIds == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceDepartIds),
      zoneDeportIds: zoneDeportIds == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneDeportIds),
      agenceArriveeIds: agenceArriveeIds == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceArriveeIds),
      zoneArriveeIds: zoneArriveeIds == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneArriveeIds),
      instructionsParticulieres:
          instructionsParticulieres == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionsParticulieres),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      distanceParcourue: distanceParcourue == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceParcourue),
      routePlanifiee: routePlanifiee == null && nullToAbsent
          ? const Value.absent()
          : Value(routePlanifiee),
      isEnRetour: Value(isEnRetour),
      codeConfirmation: codeConfirmation == null && nullToAbsent
          ? const Value.absent()
          : Value(codeConfirmation),
      livraisonConfirmee: Value(livraisonConfirmee),
      heureRetard: heureRetard == null && nullToAbsent
          ? const Value.absent()
          : Value(heureRetard),
      nombreTentativesCode: Value(nombreTentativesCode),
      notificationEnvoyee: Value(notificationEnvoyee),
      photoSignature: photoSignature == null && nullToAbsent
          ? const Value.absent()
          : Value(photoSignature),
      latitudeDepart: latitudeDepart == null && nullToAbsent
          ? const Value.absent()
          : Value(latitudeDepart),
      longitudeDepart: longitudeDepart == null && nullToAbsent
          ? const Value.absent()
          : Value(longitudeDepart),
      latitudeArrivee: latitudeArrivee == null && nullToAbsent
          ? const Value.absent()
          : Value(latitudeArrivee),
      longitudeArrivee: longitudeArrivee == null && nullToAbsent
          ? const Value.absent()
          : Value(longitudeArrivee),
      revenuVoyage: revenuVoyage == null && nullToAbsent
          ? const Value.absent()
          : Value(revenuVoyage),
      currencyId: currencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(currencyId),
      synchronise: Value(synchronise),
      active: Value(active),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory VoyageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoyageData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      name: serializer.fromJson<String>(json['name']),
      status: serializer.fromJson<String>(json['status']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      createDate: serializer.fromJson<DateTime?>(json['createDate']),
      dateDepartPrevue: serializer.fromJson<DateTime>(json['dateDepartPrevue']),
      dateArriveePrevue: serializer.fromJson<DateTime>(
        json['dateArriveePrevue'],
      ),
      dateDepartReelle: serializer.fromJson<DateTime?>(
        json['dateDepartReelle'],
      ),
      dateArriveeReelle: serializer.fromJson<DateTime?>(
        json['dateArriveeReelle'],
      ),
      compteurDepart: serializer.fromJson<int?>(json['compteurDepart']),
      compteurRetour: serializer.fromJson<int?>(json['compteurRetour']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      vehicleName: serializer.fromJson<String?>(json['vehicleName']),
      chauffeurId: serializer.fromJson<int>(json['chauffeurId']),
      chauffeurName: serializer.fromJson<String?>(json['chauffeurName']),
      transporteurId: serializer.fromJson<int?>(json['transporteurId']),
      cargaisonId: serializer.fromJson<int>(json['cargaisonId']),
      cargaisonName: serializer.fromJson<String?>(json['cargaisonName']),
      agenceDepartId: serializer.fromJson<int?>(json['agenceDepartId']),
      agenceDepartName: serializer.fromJson<String?>(json['agenceDepartName']),
      agenceArriveeId: serializer.fromJson<int?>(json['agenceArriveeId']),
      agenceArriveeName: serializer.fromJson<String?>(
        json['agenceArriveeName'],
      ),
      agenceDepartIds: serializer.fromJson<String?>(json['agenceDepartIds']),
      zoneDeportIds: serializer.fromJson<String?>(json['zoneDeportIds']),
      agenceArriveeIds: serializer.fromJson<String?>(json['agenceArriveeIds']),
      zoneArriveeIds: serializer.fromJson<String?>(json['zoneArriveeIds']),
      instructionsParticulieres: serializer.fromJson<String?>(
        json['instructionsParticulieres'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      distanceParcourue: serializer.fromJson<double?>(
        json['distanceParcourue'],
      ),
      routePlanifiee: serializer.fromJson<String?>(json['routePlanifiee']),
      isEnRetour: serializer.fromJson<bool>(json['isEnRetour']),
      codeConfirmation: serializer.fromJson<String?>(json['codeConfirmation']),
      livraisonConfirmee: serializer.fromJson<bool>(json['livraisonConfirmee']),
      heureRetard: serializer.fromJson<DateTime?>(json['heureRetard']),
      nombreTentativesCode: serializer.fromJson<int>(
        json['nombreTentativesCode'],
      ),
      notificationEnvoyee: serializer.fromJson<bool>(
        json['notificationEnvoyee'],
      ),
      photoSignature: serializer.fromJson<String?>(json['photoSignature']),
      latitudeDepart: serializer.fromJson<double?>(json['latitudeDepart']),
      longitudeDepart: serializer.fromJson<double?>(json['longitudeDepart']),
      latitudeArrivee: serializer.fromJson<double?>(json['latitudeArrivee']),
      longitudeArrivee: serializer.fromJson<double?>(json['longitudeArrivee']),
      revenuVoyage: serializer.fromJson<double?>(json['revenuVoyage']),
      currencyId: serializer.fromJson<int?>(json['currencyId']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      active: serializer.fromJson<bool>(json['active']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'name': serializer.toJson<String>(name),
      'status': serializer.toJson<String>(status),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'createDate': serializer.toJson<DateTime?>(createDate),
      'dateDepartPrevue': serializer.toJson<DateTime>(dateDepartPrevue),
      'dateArriveePrevue': serializer.toJson<DateTime>(dateArriveePrevue),
      'dateDepartReelle': serializer.toJson<DateTime?>(dateDepartReelle),
      'dateArriveeReelle': serializer.toJson<DateTime?>(dateArriveeReelle),
      'compteurDepart': serializer.toJson<int?>(compteurDepart),
      'compteurRetour': serializer.toJson<int?>(compteurRetour),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'vehicleName': serializer.toJson<String?>(vehicleName),
      'chauffeurId': serializer.toJson<int>(chauffeurId),
      'chauffeurName': serializer.toJson<String?>(chauffeurName),
      'transporteurId': serializer.toJson<int?>(transporteurId),
      'cargaisonId': serializer.toJson<int>(cargaisonId),
      'cargaisonName': serializer.toJson<String?>(cargaisonName),
      'agenceDepartId': serializer.toJson<int?>(agenceDepartId),
      'agenceDepartName': serializer.toJson<String?>(agenceDepartName),
      'agenceArriveeId': serializer.toJson<int?>(agenceArriveeId),
      'agenceArriveeName': serializer.toJson<String?>(agenceArriveeName),
      'agenceDepartIds': serializer.toJson<String?>(agenceDepartIds),
      'zoneDeportIds': serializer.toJson<String?>(zoneDeportIds),
      'agenceArriveeIds': serializer.toJson<String?>(agenceArriveeIds),
      'zoneArriveeIds': serializer.toJson<String?>(zoneArriveeIds),
      'instructionsParticulieres': serializer.toJson<String?>(
        instructionsParticulieres,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'distanceParcourue': serializer.toJson<double?>(distanceParcourue),
      'routePlanifiee': serializer.toJson<String?>(routePlanifiee),
      'isEnRetour': serializer.toJson<bool>(isEnRetour),
      'codeConfirmation': serializer.toJson<String?>(codeConfirmation),
      'livraisonConfirmee': serializer.toJson<bool>(livraisonConfirmee),
      'heureRetard': serializer.toJson<DateTime?>(heureRetard),
      'nombreTentativesCode': serializer.toJson<int>(nombreTentativesCode),
      'notificationEnvoyee': serializer.toJson<bool>(notificationEnvoyee),
      'photoSignature': serializer.toJson<String?>(photoSignature),
      'latitudeDepart': serializer.toJson<double?>(latitudeDepart),
      'longitudeDepart': serializer.toJson<double?>(longitudeDepart),
      'latitudeArrivee': serializer.toJson<double?>(latitudeArrivee),
      'longitudeArrivee': serializer.toJson<double?>(longitudeArrivee),
      'revenuVoyage': serializer.toJson<double?>(revenuVoyage),
      'currencyId': serializer.toJson<int?>(currencyId),
      'synchronise': serializer.toJson<bool>(synchronise),
      'active': serializer.toJson<bool>(active),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  VoyageData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    String? name,
    String? status,
    Value<DateTime?> writeDate = const Value.absent(),
    Value<DateTime?> createDate = const Value.absent(),
    DateTime? dateDepartPrevue,
    DateTime? dateArriveePrevue,
    Value<DateTime?> dateDepartReelle = const Value.absent(),
    Value<DateTime?> dateArriveeReelle = const Value.absent(),
    Value<int?> compteurDepart = const Value.absent(),
    Value<int?> compteurRetour = const Value.absent(),
    int? vehicleId,
    Value<String?> vehicleName = const Value.absent(),
    int? chauffeurId,
    Value<String?> chauffeurName = const Value.absent(),
    Value<int?> transporteurId = const Value.absent(),
    int? cargaisonId,
    Value<String?> cargaisonName = const Value.absent(),
    Value<int?> agenceDepartId = const Value.absent(),
    Value<String?> agenceDepartName = const Value.absent(),
    Value<int?> agenceArriveeId = const Value.absent(),
    Value<String?> agenceArriveeName = const Value.absent(),
    Value<String?> agenceDepartIds = const Value.absent(),
    Value<String?> zoneDeportIds = const Value.absent(),
    Value<String?> agenceArriveeIds = const Value.absent(),
    Value<String?> zoneArriveeIds = const Value.absent(),
    Value<String?> instructionsParticulieres = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<double?> distanceParcourue = const Value.absent(),
    Value<String?> routePlanifiee = const Value.absent(),
    bool? isEnRetour,
    Value<String?> codeConfirmation = const Value.absent(),
    bool? livraisonConfirmee,
    Value<DateTime?> heureRetard = const Value.absent(),
    int? nombreTentativesCode,
    bool? notificationEnvoyee,
    Value<String?> photoSignature = const Value.absent(),
    Value<double?> latitudeDepart = const Value.absent(),
    Value<double?> longitudeDepart = const Value.absent(),
    Value<double?> latitudeArrivee = const Value.absent(),
    Value<double?> longitudeArrivee = const Value.absent(),
    Value<double?> revenuVoyage = const Value.absent(),
    Value<int?> currencyId = const Value.absent(),
    bool? synchronise,
    bool? active,
    Value<String?> notes = const Value.absent(),
  }) => VoyageData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    name: name ?? this.name,
    status: status ?? this.status,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    createDate: createDate.present ? createDate.value : this.createDate,
    dateDepartPrevue: dateDepartPrevue ?? this.dateDepartPrevue,
    dateArriveePrevue: dateArriveePrevue ?? this.dateArriveePrevue,
    dateDepartReelle: dateDepartReelle.present
        ? dateDepartReelle.value
        : this.dateDepartReelle,
    dateArriveeReelle: dateArriveeReelle.present
        ? dateArriveeReelle.value
        : this.dateArriveeReelle,
    compteurDepart: compteurDepart.present
        ? compteurDepart.value
        : this.compteurDepart,
    compteurRetour: compteurRetour.present
        ? compteurRetour.value
        : this.compteurRetour,
    vehicleId: vehicleId ?? this.vehicleId,
    vehicleName: vehicleName.present ? vehicleName.value : this.vehicleName,
    chauffeurId: chauffeurId ?? this.chauffeurId,
    chauffeurName: chauffeurName.present
        ? chauffeurName.value
        : this.chauffeurName,
    transporteurId: transporteurId.present
        ? transporteurId.value
        : this.transporteurId,
    cargaisonId: cargaisonId ?? this.cargaisonId,
    cargaisonName: cargaisonName.present
        ? cargaisonName.value
        : this.cargaisonName,
    agenceDepartId: agenceDepartId.present
        ? agenceDepartId.value
        : this.agenceDepartId,
    agenceDepartName: agenceDepartName.present
        ? agenceDepartName.value
        : this.agenceDepartName,
    agenceArriveeId: agenceArriveeId.present
        ? agenceArriveeId.value
        : this.agenceArriveeId,
    agenceArriveeName: agenceArriveeName.present
        ? agenceArriveeName.value
        : this.agenceArriveeName,
    agenceDepartIds: agenceDepartIds.present
        ? agenceDepartIds.value
        : this.agenceDepartIds,
    zoneDeportIds: zoneDeportIds.present
        ? zoneDeportIds.value
        : this.zoneDeportIds,
    agenceArriveeIds: agenceArriveeIds.present
        ? agenceArriveeIds.value
        : this.agenceArriveeIds,
    zoneArriveeIds: zoneArriveeIds.present
        ? zoneArriveeIds.value
        : this.zoneArriveeIds,
    instructionsParticulieres: instructionsParticulieres.present
        ? instructionsParticulieres.value
        : this.instructionsParticulieres,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    distanceParcourue: distanceParcourue.present
        ? distanceParcourue.value
        : this.distanceParcourue,
    routePlanifiee: routePlanifiee.present
        ? routePlanifiee.value
        : this.routePlanifiee,
    isEnRetour: isEnRetour ?? this.isEnRetour,
    codeConfirmation: codeConfirmation.present
        ? codeConfirmation.value
        : this.codeConfirmation,
    livraisonConfirmee: livraisonConfirmee ?? this.livraisonConfirmee,
    heureRetard: heureRetard.present ? heureRetard.value : this.heureRetard,
    nombreTentativesCode: nombreTentativesCode ?? this.nombreTentativesCode,
    notificationEnvoyee: notificationEnvoyee ?? this.notificationEnvoyee,
    photoSignature: photoSignature.present
        ? photoSignature.value
        : this.photoSignature,
    latitudeDepart: latitudeDepart.present
        ? latitudeDepart.value
        : this.latitudeDepart,
    longitudeDepart: longitudeDepart.present
        ? longitudeDepart.value
        : this.longitudeDepart,
    latitudeArrivee: latitudeArrivee.present
        ? latitudeArrivee.value
        : this.latitudeArrivee,
    longitudeArrivee: longitudeArrivee.present
        ? longitudeArrivee.value
        : this.longitudeArrivee,
    revenuVoyage: revenuVoyage.present ? revenuVoyage.value : this.revenuVoyage,
    currencyId: currencyId.present ? currencyId.value : this.currencyId,
    synchronise: synchronise ?? this.synchronise,
    active: active ?? this.active,
    notes: notes.present ? notes.value : this.notes,
  );
  VoyageData copyWithCompanion(VoyagesCompanion data) {
    return VoyageData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      name: data.name.present ? data.name.value : this.name,
      status: data.status.present ? data.status.value : this.status,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      createDate: data.createDate.present
          ? data.createDate.value
          : this.createDate,
      dateDepartPrevue: data.dateDepartPrevue.present
          ? data.dateDepartPrevue.value
          : this.dateDepartPrevue,
      dateArriveePrevue: data.dateArriveePrevue.present
          ? data.dateArriveePrevue.value
          : this.dateArriveePrevue,
      dateDepartReelle: data.dateDepartReelle.present
          ? data.dateDepartReelle.value
          : this.dateDepartReelle,
      dateArriveeReelle: data.dateArriveeReelle.present
          ? data.dateArriveeReelle.value
          : this.dateArriveeReelle,
      compteurDepart: data.compteurDepart.present
          ? data.compteurDepart.value
          : this.compteurDepart,
      compteurRetour: data.compteurRetour.present
          ? data.compteurRetour.value
          : this.compteurRetour,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      vehicleName: data.vehicleName.present
          ? data.vehicleName.value
          : this.vehicleName,
      chauffeurId: data.chauffeurId.present
          ? data.chauffeurId.value
          : this.chauffeurId,
      chauffeurName: data.chauffeurName.present
          ? data.chauffeurName.value
          : this.chauffeurName,
      transporteurId: data.transporteurId.present
          ? data.transporteurId.value
          : this.transporteurId,
      cargaisonId: data.cargaisonId.present
          ? data.cargaisonId.value
          : this.cargaisonId,
      cargaisonName: data.cargaisonName.present
          ? data.cargaisonName.value
          : this.cargaisonName,
      agenceDepartId: data.agenceDepartId.present
          ? data.agenceDepartId.value
          : this.agenceDepartId,
      agenceDepartName: data.agenceDepartName.present
          ? data.agenceDepartName.value
          : this.agenceDepartName,
      agenceArriveeId: data.agenceArriveeId.present
          ? data.agenceArriveeId.value
          : this.agenceArriveeId,
      agenceArriveeName: data.agenceArriveeName.present
          ? data.agenceArriveeName.value
          : this.agenceArriveeName,
      agenceDepartIds: data.agenceDepartIds.present
          ? data.agenceDepartIds.value
          : this.agenceDepartIds,
      zoneDeportIds: data.zoneDeportIds.present
          ? data.zoneDeportIds.value
          : this.zoneDeportIds,
      agenceArriveeIds: data.agenceArriveeIds.present
          ? data.agenceArriveeIds.value
          : this.agenceArriveeIds,
      zoneArriveeIds: data.zoneArriveeIds.present
          ? data.zoneArriveeIds.value
          : this.zoneArriveeIds,
      instructionsParticulieres: data.instructionsParticulieres.present
          ? data.instructionsParticulieres.value
          : this.instructionsParticulieres,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      distanceParcourue: data.distanceParcourue.present
          ? data.distanceParcourue.value
          : this.distanceParcourue,
      routePlanifiee: data.routePlanifiee.present
          ? data.routePlanifiee.value
          : this.routePlanifiee,
      isEnRetour: data.isEnRetour.present
          ? data.isEnRetour.value
          : this.isEnRetour,
      codeConfirmation: data.codeConfirmation.present
          ? data.codeConfirmation.value
          : this.codeConfirmation,
      livraisonConfirmee: data.livraisonConfirmee.present
          ? data.livraisonConfirmee.value
          : this.livraisonConfirmee,
      heureRetard: data.heureRetard.present
          ? data.heureRetard.value
          : this.heureRetard,
      nombreTentativesCode: data.nombreTentativesCode.present
          ? data.nombreTentativesCode.value
          : this.nombreTentativesCode,
      notificationEnvoyee: data.notificationEnvoyee.present
          ? data.notificationEnvoyee.value
          : this.notificationEnvoyee,
      photoSignature: data.photoSignature.present
          ? data.photoSignature.value
          : this.photoSignature,
      latitudeDepart: data.latitudeDepart.present
          ? data.latitudeDepart.value
          : this.latitudeDepart,
      longitudeDepart: data.longitudeDepart.present
          ? data.longitudeDepart.value
          : this.longitudeDepart,
      latitudeArrivee: data.latitudeArrivee.present
          ? data.latitudeArrivee.value
          : this.latitudeArrivee,
      longitudeArrivee: data.longitudeArrivee.present
          ? data.longitudeArrivee.value
          : this.longitudeArrivee,
      revenuVoyage: data.revenuVoyage.present
          ? data.revenuVoyage.value
          : this.revenuVoyage,
      currencyId: data.currencyId.present
          ? data.currencyId.value
          : this.currencyId,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      active: data.active.present ? data.active.value : this.active,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoyageData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('writeDate: $writeDate, ')
          ..write('createDate: $createDate, ')
          ..write('dateDepartPrevue: $dateDepartPrevue, ')
          ..write('dateArriveePrevue: $dateArriveePrevue, ')
          ..write('dateDepartReelle: $dateDepartReelle, ')
          ..write('dateArriveeReelle: $dateArriveeReelle, ')
          ..write('compteurDepart: $compteurDepart, ')
          ..write('compteurRetour: $compteurRetour, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('vehicleName: $vehicleName, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('chauffeurName: $chauffeurName, ')
          ..write('transporteurId: $transporteurId, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('cargaisonName: $cargaisonName, ')
          ..write('agenceDepartId: $agenceDepartId, ')
          ..write('agenceDepartName: $agenceDepartName, ')
          ..write('agenceArriveeId: $agenceArriveeId, ')
          ..write('agenceArriveeName: $agenceArriveeName, ')
          ..write('agenceDepartIds: $agenceDepartIds, ')
          ..write('zoneDeportIds: $zoneDeportIds, ')
          ..write('agenceArriveeIds: $agenceArriveeIds, ')
          ..write('zoneArriveeIds: $zoneArriveeIds, ')
          ..write('instructionsParticulieres: $instructionsParticulieres, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('distanceParcourue: $distanceParcourue, ')
          ..write('routePlanifiee: $routePlanifiee, ')
          ..write('isEnRetour: $isEnRetour, ')
          ..write('codeConfirmation: $codeConfirmation, ')
          ..write('livraisonConfirmee: $livraisonConfirmee, ')
          ..write('heureRetard: $heureRetard, ')
          ..write('nombreTentativesCode: $nombreTentativesCode, ')
          ..write('notificationEnvoyee: $notificationEnvoyee, ')
          ..write('photoSignature: $photoSignature, ')
          ..write('latitudeDepart: $latitudeDepart, ')
          ..write('longitudeDepart: $longitudeDepart, ')
          ..write('latitudeArrivee: $latitudeArrivee, ')
          ..write('longitudeArrivee: $longitudeArrivee, ')
          ..write('revenuVoyage: $revenuVoyage, ')
          ..write('currencyId: $currencyId, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    localUuid,
    serverId,
    name,
    status,
    writeDate,
    createDate,
    dateDepartPrevue,
    dateArriveePrevue,
    dateDepartReelle,
    dateArriveeReelle,
    compteurDepart,
    compteurRetour,
    vehicleId,
    vehicleName,
    chauffeurId,
    chauffeurName,
    transporteurId,
    cargaisonId,
    cargaisonName,
    agenceDepartId,
    agenceDepartName,
    agenceArriveeId,
    agenceArriveeName,
    agenceDepartIds,
    zoneDeportIds,
    agenceArriveeIds,
    zoneArriveeIds,
    instructionsParticulieres,
    createdAt,
    updatedAt,
    distanceParcourue,
    routePlanifiee,
    isEnRetour,
    codeConfirmation,
    livraisonConfirmee,
    heureRetard,
    nombreTentativesCode,
    notificationEnvoyee,
    photoSignature,
    latitudeDepart,
    longitudeDepart,
    latitudeArrivee,
    longitudeArrivee,
    revenuVoyage,
    currencyId,
    synchronise,
    active,
    notes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoyageData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.name == this.name &&
          other.status == this.status &&
          other.writeDate == this.writeDate &&
          other.createDate == this.createDate &&
          other.dateDepartPrevue == this.dateDepartPrevue &&
          other.dateArriveePrevue == this.dateArriveePrevue &&
          other.dateDepartReelle == this.dateDepartReelle &&
          other.dateArriveeReelle == this.dateArriveeReelle &&
          other.compteurDepart == this.compteurDepart &&
          other.compteurRetour == this.compteurRetour &&
          other.vehicleId == this.vehicleId &&
          other.vehicleName == this.vehicleName &&
          other.chauffeurId == this.chauffeurId &&
          other.chauffeurName == this.chauffeurName &&
          other.transporteurId == this.transporteurId &&
          other.cargaisonId == this.cargaisonId &&
          other.cargaisonName == this.cargaisonName &&
          other.agenceDepartId == this.agenceDepartId &&
          other.agenceDepartName == this.agenceDepartName &&
          other.agenceArriveeId == this.agenceArriveeId &&
          other.agenceArriveeName == this.agenceArriveeName &&
          other.agenceDepartIds == this.agenceDepartIds &&
          other.zoneDeportIds == this.zoneDeportIds &&
          other.agenceArriveeIds == this.agenceArriveeIds &&
          other.zoneArriveeIds == this.zoneArriveeIds &&
          other.instructionsParticulieres == this.instructionsParticulieres &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.distanceParcourue == this.distanceParcourue &&
          other.routePlanifiee == this.routePlanifiee &&
          other.isEnRetour == this.isEnRetour &&
          other.codeConfirmation == this.codeConfirmation &&
          other.livraisonConfirmee == this.livraisonConfirmee &&
          other.heureRetard == this.heureRetard &&
          other.nombreTentativesCode == this.nombreTentativesCode &&
          other.notificationEnvoyee == this.notificationEnvoyee &&
          other.photoSignature == this.photoSignature &&
          other.latitudeDepart == this.latitudeDepart &&
          other.longitudeDepart == this.longitudeDepart &&
          other.latitudeArrivee == this.latitudeArrivee &&
          other.longitudeArrivee == this.longitudeArrivee &&
          other.revenuVoyage == this.revenuVoyage &&
          other.currencyId == this.currencyId &&
          other.synchronise == this.synchronise &&
          other.active == this.active &&
          other.notes == this.notes);
}

class VoyagesCompanion extends UpdateCompanion<VoyageData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<String> name;
  final Value<String> status;
  final Value<DateTime?> writeDate;
  final Value<DateTime?> createDate;
  final Value<DateTime> dateDepartPrevue;
  final Value<DateTime> dateArriveePrevue;
  final Value<DateTime?> dateDepartReelle;
  final Value<DateTime?> dateArriveeReelle;
  final Value<int?> compteurDepart;
  final Value<int?> compteurRetour;
  final Value<int> vehicleId;
  final Value<String?> vehicleName;
  final Value<int> chauffeurId;
  final Value<String?> chauffeurName;
  final Value<int?> transporteurId;
  final Value<int> cargaisonId;
  final Value<String?> cargaisonName;
  final Value<int?> agenceDepartId;
  final Value<String?> agenceDepartName;
  final Value<int?> agenceArriveeId;
  final Value<String?> agenceArriveeName;
  final Value<String?> agenceDepartIds;
  final Value<String?> zoneDeportIds;
  final Value<String?> agenceArriveeIds;
  final Value<String?> zoneArriveeIds;
  final Value<String?> instructionsParticulieres;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<double?> distanceParcourue;
  final Value<String?> routePlanifiee;
  final Value<bool> isEnRetour;
  final Value<String?> codeConfirmation;
  final Value<bool> livraisonConfirmee;
  final Value<DateTime?> heureRetard;
  final Value<int> nombreTentativesCode;
  final Value<bool> notificationEnvoyee;
  final Value<String?> photoSignature;
  final Value<double?> latitudeDepart;
  final Value<double?> longitudeDepart;
  final Value<double?> latitudeArrivee;
  final Value<double?> longitudeArrivee;
  final Value<double?> revenuVoyage;
  final Value<int?> currencyId;
  final Value<bool> synchronise;
  final Value<bool> active;
  final Value<String?> notes;
  const VoyagesCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.name = const Value.absent(),
    this.status = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.createDate = const Value.absent(),
    this.dateDepartPrevue = const Value.absent(),
    this.dateArriveePrevue = const Value.absent(),
    this.dateDepartReelle = const Value.absent(),
    this.dateArriveeReelle = const Value.absent(),
    this.compteurDepart = const Value.absent(),
    this.compteurRetour = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.vehicleName = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    this.chauffeurName = const Value.absent(),
    this.transporteurId = const Value.absent(),
    this.cargaisonId = const Value.absent(),
    this.cargaisonName = const Value.absent(),
    this.agenceDepartId = const Value.absent(),
    this.agenceDepartName = const Value.absent(),
    this.agenceArriveeId = const Value.absent(),
    this.agenceArriveeName = const Value.absent(),
    this.agenceDepartIds = const Value.absent(),
    this.zoneDeportIds = const Value.absent(),
    this.agenceArriveeIds = const Value.absent(),
    this.zoneArriveeIds = const Value.absent(),
    this.instructionsParticulieres = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.distanceParcourue = const Value.absent(),
    this.routePlanifiee = const Value.absent(),
    this.isEnRetour = const Value.absent(),
    this.codeConfirmation = const Value.absent(),
    this.livraisonConfirmee = const Value.absent(),
    this.heureRetard = const Value.absent(),
    this.nombreTentativesCode = const Value.absent(),
    this.notificationEnvoyee = const Value.absent(),
    this.photoSignature = const Value.absent(),
    this.latitudeDepart = const Value.absent(),
    this.longitudeDepart = const Value.absent(),
    this.latitudeArrivee = const Value.absent(),
    this.longitudeArrivee = const Value.absent(),
    this.revenuVoyage = const Value.absent(),
    this.currencyId = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
    this.notes = const Value.absent(),
  });
  VoyagesCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    required String name,
    required String status,
    this.writeDate = const Value.absent(),
    this.createDate = const Value.absent(),
    required DateTime dateDepartPrevue,
    required DateTime dateArriveePrevue,
    this.dateDepartReelle = const Value.absent(),
    this.dateArriveeReelle = const Value.absent(),
    this.compteurDepart = const Value.absent(),
    this.compteurRetour = const Value.absent(),
    required int vehicleId,
    this.vehicleName = const Value.absent(),
    required int chauffeurId,
    this.chauffeurName = const Value.absent(),
    this.transporteurId = const Value.absent(),
    required int cargaisonId,
    this.cargaisonName = const Value.absent(),
    this.agenceDepartId = const Value.absent(),
    this.agenceDepartName = const Value.absent(),
    this.agenceArriveeId = const Value.absent(),
    this.agenceArriveeName = const Value.absent(),
    this.agenceDepartIds = const Value.absent(),
    this.zoneDeportIds = const Value.absent(),
    this.agenceArriveeIds = const Value.absent(),
    this.zoneArriveeIds = const Value.absent(),
    this.instructionsParticulieres = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.distanceParcourue = const Value.absent(),
    this.routePlanifiee = const Value.absent(),
    this.isEnRetour = const Value.absent(),
    this.codeConfirmation = const Value.absent(),
    this.livraisonConfirmee = const Value.absent(),
    this.heureRetard = const Value.absent(),
    this.nombreTentativesCode = const Value.absent(),
    this.notificationEnvoyee = const Value.absent(),
    this.photoSignature = const Value.absent(),
    this.latitudeDepart = const Value.absent(),
    this.longitudeDepart = const Value.absent(),
    this.latitudeArrivee = const Value.absent(),
    this.longitudeArrivee = const Value.absent(),
    this.revenuVoyage = const Value.absent(),
    this.currencyId = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       status = Value(status),
       dateDepartPrevue = Value(dateDepartPrevue),
       dateArriveePrevue = Value(dateArriveePrevue),
       vehicleId = Value(vehicleId),
       chauffeurId = Value(chauffeurId),
       cargaisonId = Value(cargaisonId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VoyageData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<String>? name,
    Expression<String>? status,
    Expression<DateTime>? writeDate,
    Expression<DateTime>? createDate,
    Expression<DateTime>? dateDepartPrevue,
    Expression<DateTime>? dateArriveePrevue,
    Expression<DateTime>? dateDepartReelle,
    Expression<DateTime>? dateArriveeReelle,
    Expression<int>? compteurDepart,
    Expression<int>? compteurRetour,
    Expression<int>? vehicleId,
    Expression<String>? vehicleName,
    Expression<int>? chauffeurId,
    Expression<String>? chauffeurName,
    Expression<int>? transporteurId,
    Expression<int>? cargaisonId,
    Expression<String>? cargaisonName,
    Expression<int>? agenceDepartId,
    Expression<String>? agenceDepartName,
    Expression<int>? agenceArriveeId,
    Expression<String>? agenceArriveeName,
    Expression<String>? agenceDepartIds,
    Expression<String>? zoneDeportIds,
    Expression<String>? agenceArriveeIds,
    Expression<String>? zoneArriveeIds,
    Expression<String>? instructionsParticulieres,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<double>? distanceParcourue,
    Expression<String>? routePlanifiee,
    Expression<bool>? isEnRetour,
    Expression<String>? codeConfirmation,
    Expression<bool>? livraisonConfirmee,
    Expression<DateTime>? heureRetard,
    Expression<int>? nombreTentativesCode,
    Expression<bool>? notificationEnvoyee,
    Expression<String>? photoSignature,
    Expression<double>? latitudeDepart,
    Expression<double>? longitudeDepart,
    Expression<double>? latitudeArrivee,
    Expression<double>? longitudeArrivee,
    Expression<double>? revenuVoyage,
    Expression<int>? currencyId,
    Expression<bool>? synchronise,
    Expression<bool>? active,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (writeDate != null) 'write_date': writeDate,
      if (createDate != null) 'create_date': createDate,
      if (dateDepartPrevue != null) 'date_depart_prevue': dateDepartPrevue,
      if (dateArriveePrevue != null) 'date_arrivee_prevue': dateArriveePrevue,
      if (dateDepartReelle != null) 'date_depart_reelle': dateDepartReelle,
      if (dateArriveeReelle != null) 'date_arrivee_reelle': dateArriveeReelle,
      if (compteurDepart != null) 'compteur_depart': compteurDepart,
      if (compteurRetour != null) 'compteur_retour': compteurRetour,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (vehicleName != null) 'vehicle_name': vehicleName,
      if (chauffeurId != null) 'chauffeur_id': chauffeurId,
      if (chauffeurName != null) 'chauffeur_name': chauffeurName,
      if (transporteurId != null) 'transporteur_id': transporteurId,
      if (cargaisonId != null) 'cargaison_id': cargaisonId,
      if (cargaisonName != null) 'cargaison_name': cargaisonName,
      if (agenceDepartId != null) 'agence_depart_id': agenceDepartId,
      if (agenceDepartName != null) 'agence_depart_name': agenceDepartName,
      if (agenceArriveeId != null) 'agence_arrivee_id': agenceArriveeId,
      if (agenceArriveeName != null) 'agence_arrivee_name': agenceArriveeName,
      if (agenceDepartIds != null) 'agence_depart_ids': agenceDepartIds,
      if (zoneDeportIds != null) 'zone_deport_ids': zoneDeportIds,
      if (agenceArriveeIds != null) 'agence_arrivee_ids': agenceArriveeIds,
      if (zoneArriveeIds != null) 'zone_arrivee_ids': zoneArriveeIds,
      if (instructionsParticulieres != null)
        'instructions_particulieres': instructionsParticulieres,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (distanceParcourue != null) 'distance_parcourue': distanceParcourue,
      if (routePlanifiee != null) 'route_planifiee': routePlanifiee,
      if (isEnRetour != null) 'is_en_retour': isEnRetour,
      if (codeConfirmation != null) 'code_confirmation': codeConfirmation,
      if (livraisonConfirmee != null) 'livraison_confirmee': livraisonConfirmee,
      if (heureRetard != null) 'heure_retard': heureRetard,
      if (nombreTentativesCode != null)
        'nombre_tentatives_code': nombreTentativesCode,
      if (notificationEnvoyee != null)
        'notification_envoyee': notificationEnvoyee,
      if (photoSignature != null) 'photo_signature': photoSignature,
      if (latitudeDepart != null) 'latitude_depart': latitudeDepart,
      if (longitudeDepart != null) 'longitude_depart': longitudeDepart,
      if (latitudeArrivee != null) 'latitude_arrivee': latitudeArrivee,
      if (longitudeArrivee != null) 'longitude_arrivee': longitudeArrivee,
      if (revenuVoyage != null) 'revenu_voyage': revenuVoyage,
      if (currencyId != null) 'currency_id': currencyId,
      if (synchronise != null) 'synchronise': synchronise,
      if (active != null) 'active': active,
      if (notes != null) 'notes': notes,
    });
  }

  VoyagesCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<String>? name,
    Value<String>? status,
    Value<DateTime?>? writeDate,
    Value<DateTime?>? createDate,
    Value<DateTime>? dateDepartPrevue,
    Value<DateTime>? dateArriveePrevue,
    Value<DateTime?>? dateDepartReelle,
    Value<DateTime?>? dateArriveeReelle,
    Value<int?>? compteurDepart,
    Value<int?>? compteurRetour,
    Value<int>? vehicleId,
    Value<String?>? vehicleName,
    Value<int>? chauffeurId,
    Value<String?>? chauffeurName,
    Value<int?>? transporteurId,
    Value<int>? cargaisonId,
    Value<String?>? cargaisonName,
    Value<int?>? agenceDepartId,
    Value<String?>? agenceDepartName,
    Value<int?>? agenceArriveeId,
    Value<String?>? agenceArriveeName,
    Value<String?>? agenceDepartIds,
    Value<String?>? zoneDeportIds,
    Value<String?>? agenceArriveeIds,
    Value<String?>? zoneArriveeIds,
    Value<String?>? instructionsParticulieres,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<double?>? distanceParcourue,
    Value<String?>? routePlanifiee,
    Value<bool>? isEnRetour,
    Value<String?>? codeConfirmation,
    Value<bool>? livraisonConfirmee,
    Value<DateTime?>? heureRetard,
    Value<int>? nombreTentativesCode,
    Value<bool>? notificationEnvoyee,
    Value<String?>? photoSignature,
    Value<double?>? latitudeDepart,
    Value<double?>? longitudeDepart,
    Value<double?>? latitudeArrivee,
    Value<double?>? longitudeArrivee,
    Value<double?>? revenuVoyage,
    Value<int?>? currencyId,
    Value<bool>? synchronise,
    Value<bool>? active,
    Value<String?>? notes,
  }) {
    return VoyagesCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      status: status ?? this.status,
      writeDate: writeDate ?? this.writeDate,
      createDate: createDate ?? this.createDate,
      dateDepartPrevue: dateDepartPrevue ?? this.dateDepartPrevue,
      dateArriveePrevue: dateArriveePrevue ?? this.dateArriveePrevue,
      dateDepartReelle: dateDepartReelle ?? this.dateDepartReelle,
      dateArriveeReelle: dateArriveeReelle ?? this.dateArriveeReelle,
      compteurDepart: compteurDepart ?? this.compteurDepart,
      compteurRetour: compteurRetour ?? this.compteurRetour,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleName: vehicleName ?? this.vehicleName,
      chauffeurId: chauffeurId ?? this.chauffeurId,
      chauffeurName: chauffeurName ?? this.chauffeurName,
      transporteurId: transporteurId ?? this.transporteurId,
      cargaisonId: cargaisonId ?? this.cargaisonId,
      cargaisonName: cargaisonName ?? this.cargaisonName,
      agenceDepartId: agenceDepartId ?? this.agenceDepartId,
      agenceDepartName: agenceDepartName ?? this.agenceDepartName,
      agenceArriveeId: agenceArriveeId ?? this.agenceArriveeId,
      agenceArriveeName: agenceArriveeName ?? this.agenceArriveeName,
      agenceDepartIds: agenceDepartIds ?? this.agenceDepartIds,
      zoneDeportIds: zoneDeportIds ?? this.zoneDeportIds,
      agenceArriveeIds: agenceArriveeIds ?? this.agenceArriveeIds,
      zoneArriveeIds: zoneArriveeIds ?? this.zoneArriveeIds,
      instructionsParticulieres:
          instructionsParticulieres ?? this.instructionsParticulieres,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      distanceParcourue: distanceParcourue ?? this.distanceParcourue,
      routePlanifiee: routePlanifiee ?? this.routePlanifiee,
      isEnRetour: isEnRetour ?? this.isEnRetour,
      codeConfirmation: codeConfirmation ?? this.codeConfirmation,
      livraisonConfirmee: livraisonConfirmee ?? this.livraisonConfirmee,
      heureRetard: heureRetard ?? this.heureRetard,
      nombreTentativesCode: nombreTentativesCode ?? this.nombreTentativesCode,
      notificationEnvoyee: notificationEnvoyee ?? this.notificationEnvoyee,
      photoSignature: photoSignature ?? this.photoSignature,
      latitudeDepart: latitudeDepart ?? this.latitudeDepart,
      longitudeDepart: longitudeDepart ?? this.longitudeDepart,
      latitudeArrivee: latitudeArrivee ?? this.latitudeArrivee,
      longitudeArrivee: longitudeArrivee ?? this.longitudeArrivee,
      revenuVoyage: revenuVoyage ?? this.revenuVoyage,
      currencyId: currencyId ?? this.currencyId,
      synchronise: synchronise ?? this.synchronise,
      active: active ?? this.active,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (createDate.present) {
      map['create_date'] = Variable<DateTime>(createDate.value);
    }
    if (dateDepartPrevue.present) {
      map['date_depart_prevue'] = Variable<DateTime>(dateDepartPrevue.value);
    }
    if (dateArriveePrevue.present) {
      map['date_arrivee_prevue'] = Variable<DateTime>(dateArriveePrevue.value);
    }
    if (dateDepartReelle.present) {
      map['date_depart_reelle'] = Variable<DateTime>(dateDepartReelle.value);
    }
    if (dateArriveeReelle.present) {
      map['date_arrivee_reelle'] = Variable<DateTime>(dateArriveeReelle.value);
    }
    if (compteurDepart.present) {
      map['compteur_depart'] = Variable<int>(compteurDepart.value);
    }
    if (compteurRetour.present) {
      map['compteur_retour'] = Variable<int>(compteurRetour.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (vehicleName.present) {
      map['vehicle_name'] = Variable<String>(vehicleName.value);
    }
    if (chauffeurId.present) {
      map['chauffeur_id'] = Variable<int>(chauffeurId.value);
    }
    if (chauffeurName.present) {
      map['chauffeur_name'] = Variable<String>(chauffeurName.value);
    }
    if (transporteurId.present) {
      map['transporteur_id'] = Variable<int>(transporteurId.value);
    }
    if (cargaisonId.present) {
      map['cargaison_id'] = Variable<int>(cargaisonId.value);
    }
    if (cargaisonName.present) {
      map['cargaison_name'] = Variable<String>(cargaisonName.value);
    }
    if (agenceDepartId.present) {
      map['agence_depart_id'] = Variable<int>(agenceDepartId.value);
    }
    if (agenceDepartName.present) {
      map['agence_depart_name'] = Variable<String>(agenceDepartName.value);
    }
    if (agenceArriveeId.present) {
      map['agence_arrivee_id'] = Variable<int>(agenceArriveeId.value);
    }
    if (agenceArriveeName.present) {
      map['agence_arrivee_name'] = Variable<String>(agenceArriveeName.value);
    }
    if (agenceDepartIds.present) {
      map['agence_depart_ids'] = Variable<String>(agenceDepartIds.value);
    }
    if (zoneDeportIds.present) {
      map['zone_deport_ids'] = Variable<String>(zoneDeportIds.value);
    }
    if (agenceArriveeIds.present) {
      map['agence_arrivee_ids'] = Variable<String>(agenceArriveeIds.value);
    }
    if (zoneArriveeIds.present) {
      map['zone_arrivee_ids'] = Variable<String>(zoneArriveeIds.value);
    }
    if (instructionsParticulieres.present) {
      map['instructions_particulieres'] = Variable<String>(
        instructionsParticulieres.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (distanceParcourue.present) {
      map['distance_parcourue'] = Variable<double>(distanceParcourue.value);
    }
    if (routePlanifiee.present) {
      map['route_planifiee'] = Variable<String>(routePlanifiee.value);
    }
    if (isEnRetour.present) {
      map['is_en_retour'] = Variable<bool>(isEnRetour.value);
    }
    if (codeConfirmation.present) {
      map['code_confirmation'] = Variable<String>(codeConfirmation.value);
    }
    if (livraisonConfirmee.present) {
      map['livraison_confirmee'] = Variable<bool>(livraisonConfirmee.value);
    }
    if (heureRetard.present) {
      map['heure_retard'] = Variable<DateTime>(heureRetard.value);
    }
    if (nombreTentativesCode.present) {
      map['nombre_tentatives_code'] = Variable<int>(nombreTentativesCode.value);
    }
    if (notificationEnvoyee.present) {
      map['notification_envoyee'] = Variable<bool>(notificationEnvoyee.value);
    }
    if (photoSignature.present) {
      map['photo_signature'] = Variable<String>(photoSignature.value);
    }
    if (latitudeDepart.present) {
      map['latitude_depart'] = Variable<double>(latitudeDepart.value);
    }
    if (longitudeDepart.present) {
      map['longitude_depart'] = Variable<double>(longitudeDepart.value);
    }
    if (latitudeArrivee.present) {
      map['latitude_arrivee'] = Variable<double>(latitudeArrivee.value);
    }
    if (longitudeArrivee.present) {
      map['longitude_arrivee'] = Variable<double>(longitudeArrivee.value);
    }
    if (revenuVoyage.present) {
      map['revenu_voyage'] = Variable<double>(revenuVoyage.value);
    }
    if (currencyId.present) {
      map['currency_id'] = Variable<int>(currencyId.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoyagesCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('writeDate: $writeDate, ')
          ..write('createDate: $createDate, ')
          ..write('dateDepartPrevue: $dateDepartPrevue, ')
          ..write('dateArriveePrevue: $dateArriveePrevue, ')
          ..write('dateDepartReelle: $dateDepartReelle, ')
          ..write('dateArriveeReelle: $dateArriveeReelle, ')
          ..write('compteurDepart: $compteurDepart, ')
          ..write('compteurRetour: $compteurRetour, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('vehicleName: $vehicleName, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('chauffeurName: $chauffeurName, ')
          ..write('transporteurId: $transporteurId, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('cargaisonName: $cargaisonName, ')
          ..write('agenceDepartId: $agenceDepartId, ')
          ..write('agenceDepartName: $agenceDepartName, ')
          ..write('agenceArriveeId: $agenceArriveeId, ')
          ..write('agenceArriveeName: $agenceArriveeName, ')
          ..write('agenceDepartIds: $agenceDepartIds, ')
          ..write('zoneDeportIds: $zoneDeportIds, ')
          ..write('agenceArriveeIds: $agenceArriveeIds, ')
          ..write('zoneArriveeIds: $zoneArriveeIds, ')
          ..write('instructionsParticulieres: $instructionsParticulieres, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('distanceParcourue: $distanceParcourue, ')
          ..write('routePlanifiee: $routePlanifiee, ')
          ..write('isEnRetour: $isEnRetour, ')
          ..write('codeConfirmation: $codeConfirmation, ')
          ..write('livraisonConfirmee: $livraisonConfirmee, ')
          ..write('heureRetard: $heureRetard, ')
          ..write('nombreTentativesCode: $nombreTentativesCode, ')
          ..write('notificationEnvoyee: $notificationEnvoyee, ')
          ..write('photoSignature: $photoSignature, ')
          ..write('latitudeDepart: $latitudeDepart, ')
          ..write('longitudeDepart: $longitudeDepart, ')
          ..write('latitudeArrivee: $latitudeArrivee, ')
          ..write('longitudeArrivee: $longitudeArrivee, ')
          ..write('revenuVoyage: $revenuVoyage, ')
          ..write('currencyId: $currencyId, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $VehiclesTable extends Vehicles
    with TableInfo<$VehiclesTable, VehicleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licensePlateMeta = const VerificationMeta(
    'licensePlate',
  );
  @override
  late final GeneratedColumn<String> licensePlate = GeneratedColumn<String>(
    'license_plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeVehiculeMeta = const VerificationMeta(
    'typeVehicule',
  );
  @override
  late final GeneratedColumn<String> typeVehicule = GeneratedColumn<String>(
    'type_vehicule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeCarrosserieMeta = const VerificationMeta(
    'typeCarrosserie',
  );
  @override
  late final GeneratedColumn<String> typeCarrosserie = GeneratedColumn<String>(
    'type_carrosserie',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ptacMeta = const VerificationMeta('ptac');
  @override
  late final GeneratedColumn<double> ptac = GeneratedColumn<double>(
    'ptac',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tonnageMeta = const VerificationMeta(
    'tonnage',
  );
  @override
  late final GeneratedColumn<double> tonnage = GeneratedColumn<double>(
    'tonnage',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consommation100kmMeta = const VerificationMeta(
    'consommation100km',
  );
  @override
  late final GeneratedColumn<double> consommation100km =
      GeneratedColumn<double>(
        'consommation100km',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _capaciteReservoirMeta = const VerificationMeta(
    'capaciteReservoir',
  );
  @override
  late final GeneratedColumn<double> capaciteReservoir =
      GeneratedColumn<double>(
        'capacite_reservoir',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _disponibiliteMeta = const VerificationMeta(
    'disponibilite',
  );
  @override
  late final GeneratedColumn<String> disponibilite = GeneratedColumn<String>(
    'disponibilite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerMeta = const VerificationMeta(
    'odometer',
  );
  @override
  late final GeneratedColumn<double> odometer = GeneratedColumn<double>(
    'odometer',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _couleurMeta = const VerificationMeta(
    'couleur',
  );
  @override
  late final GeneratedColumn<String> couleur = GeneratedColumn<String>(
    'couleur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anneeConstructionMeta = const VerificationMeta(
    'anneeConstruction',
  );
  @override
  late final GeneratedColumn<int> anneeConstruction = GeneratedColumn<int>(
    'annee_construction',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroMoteurMeta = const VerificationMeta(
    'numeroMoteur',
  );
  @override
  late final GeneratedColumn<String> numeroMoteur = GeneratedColumn<String>(
    'numero_moteur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroChassisMeta = const VerificationMeta(
    'numeroChassis',
  );
  @override
  late final GeneratedColumn<String> numeroChassis = GeneratedColumn<String>(
    'numero_chassis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateDernierEntretienMeta =
      const VerificationMeta('dateDernierEntretien');
  @override
  late final GeneratedColumn<DateTime> dateDernierEntretien =
      GeneratedColumn<DateTime>(
        'date_dernier_entretien',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _kilometrageProchainEntretienMeta =
      const VerificationMeta('kilometrageProchainEntretien');
  @override
  late final GeneratedColumn<double> kilometrageProchainEntretien =
      GeneratedColumn<double>(
        'kilometrage_prochain_entretien',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    writeDate,
    name,
    licensePlate,
    typeVehicule,
    typeCarrosserie,
    ptac,
    tonnage,
    consommation100km,
    capaciteReservoir,
    disponibilite,
    odometer,
    model,
    brand,
    couleur,
    anneeConstruction,
    numeroMoteur,
    numeroChassis,
    dateDernierEntretien,
    kilometrageProchainEntretien,
    createdAt,
    updatedAt,
    synchronise,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('license_plate')) {
      context.handle(
        _licensePlateMeta,
        licensePlate.isAcceptableOrUnknown(
          data['license_plate']!,
          _licensePlateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licensePlateMeta);
    }
    if (data.containsKey('type_vehicule')) {
      context.handle(
        _typeVehiculeMeta,
        typeVehicule.isAcceptableOrUnknown(
          data['type_vehicule']!,
          _typeVehiculeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeVehiculeMeta);
    }
    if (data.containsKey('type_carrosserie')) {
      context.handle(
        _typeCarrosserieMeta,
        typeCarrosserie.isAcceptableOrUnknown(
          data['type_carrosserie']!,
          _typeCarrosserieMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeCarrosserieMeta);
    }
    if (data.containsKey('ptac')) {
      context.handle(
        _ptacMeta,
        ptac.isAcceptableOrUnknown(data['ptac']!, _ptacMeta),
      );
    }
    if (data.containsKey('tonnage')) {
      context.handle(
        _tonnageMeta,
        tonnage.isAcceptableOrUnknown(data['tonnage']!, _tonnageMeta),
      );
    }
    if (data.containsKey('consommation100km')) {
      context.handle(
        _consommation100kmMeta,
        consommation100km.isAcceptableOrUnknown(
          data['consommation100km']!,
          _consommation100kmMeta,
        ),
      );
    }
    if (data.containsKey('capacite_reservoir')) {
      context.handle(
        _capaciteReservoirMeta,
        capaciteReservoir.isAcceptableOrUnknown(
          data['capacite_reservoir']!,
          _capaciteReservoirMeta,
        ),
      );
    }
    if (data.containsKey('disponibilite')) {
      context.handle(
        _disponibiliteMeta,
        disponibilite.isAcceptableOrUnknown(
          data['disponibilite']!,
          _disponibiliteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_disponibiliteMeta);
    }
    if (data.containsKey('odometer')) {
      context.handle(
        _odometerMeta,
        odometer.isAcceptableOrUnknown(data['odometer']!, _odometerMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('couleur')) {
      context.handle(
        _couleurMeta,
        couleur.isAcceptableOrUnknown(data['couleur']!, _couleurMeta),
      );
    }
    if (data.containsKey('annee_construction')) {
      context.handle(
        _anneeConstructionMeta,
        anneeConstruction.isAcceptableOrUnknown(
          data['annee_construction']!,
          _anneeConstructionMeta,
        ),
      );
    }
    if (data.containsKey('numero_moteur')) {
      context.handle(
        _numeroMoteurMeta,
        numeroMoteur.isAcceptableOrUnknown(
          data['numero_moteur']!,
          _numeroMoteurMeta,
        ),
      );
    }
    if (data.containsKey('numero_chassis')) {
      context.handle(
        _numeroChassisMeta,
        numeroChassis.isAcceptableOrUnknown(
          data['numero_chassis']!,
          _numeroChassisMeta,
        ),
      );
    }
    if (data.containsKey('date_dernier_entretien')) {
      context.handle(
        _dateDernierEntretienMeta,
        dateDernierEntretien.isAcceptableOrUnknown(
          data['date_dernier_entretien']!,
          _dateDernierEntretienMeta,
        ),
      );
    }
    if (data.containsKey('kilometrage_prochain_entretien')) {
      context.handle(
        _kilometrageProchainEntretienMeta,
        kilometrageProchainEntretien.isAcceptableOrUnknown(
          data['kilometrage_prochain_entretien']!,
          _kilometrageProchainEntretienMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      licensePlate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_plate'],
      )!,
      typeVehicule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_vehicule'],
      )!,
      typeCarrosserie: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_carrosserie'],
      )!,
      ptac: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ptac'],
      ),
      tonnage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tonnage'],
      ),
      consommation100km: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}consommation100km'],
      ),
      capaciteReservoir: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}capacite_reservoir'],
      ),
      disponibilite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disponibilite'],
      )!,
      odometer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}odometer'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      couleur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}couleur'],
      ),
      anneeConstruction: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}annee_construction'],
      ),
      numeroMoteur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero_moteur'],
      ),
      numeroChassis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero_chassis'],
      ),
      dateDernierEntretien: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_dernier_entretien'],
      ),
      kilometrageProchainEntretien: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kilometrage_prochain_entretien'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class VehicleData extends DataClass implements Insertable<VehicleData> {
  final int id;
  final int? serverId;
  final DateTime? writeDate;
  final String name;
  final String licensePlate;
  final String typeVehicule;
  final String typeCarrosserie;
  final double? ptac;
  final double? tonnage;
  final double? consommation100km;
  final double? capaciteReservoir;
  final String disponibilite;
  final double? odometer;
  final String? model;
  final String? brand;
  final String? couleur;
  final int? anneeConstruction;
  final String? numeroMoteur;
  final String? numeroChassis;
  final DateTime? dateDernierEntretien;
  final double? kilometrageProchainEntretien;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool synchronise;
  final bool active;
  const VehicleData({
    required this.id,
    this.serverId,
    this.writeDate,
    required this.name,
    required this.licensePlate,
    required this.typeVehicule,
    required this.typeCarrosserie,
    this.ptac,
    this.tonnage,
    this.consommation100km,
    this.capaciteReservoir,
    required this.disponibilite,
    this.odometer,
    this.model,
    this.brand,
    this.couleur,
    this.anneeConstruction,
    this.numeroMoteur,
    this.numeroChassis,
    this.dateDernierEntretien,
    this.kilometrageProchainEntretien,
    required this.createdAt,
    required this.updatedAt,
    required this.synchronise,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    map['name'] = Variable<String>(name);
    map['license_plate'] = Variable<String>(licensePlate);
    map['type_vehicule'] = Variable<String>(typeVehicule);
    map['type_carrosserie'] = Variable<String>(typeCarrosserie);
    if (!nullToAbsent || ptac != null) {
      map['ptac'] = Variable<double>(ptac);
    }
    if (!nullToAbsent || tonnage != null) {
      map['tonnage'] = Variable<double>(tonnage);
    }
    if (!nullToAbsent || consommation100km != null) {
      map['consommation100km'] = Variable<double>(consommation100km);
    }
    if (!nullToAbsent || capaciteReservoir != null) {
      map['capacite_reservoir'] = Variable<double>(capaciteReservoir);
    }
    map['disponibilite'] = Variable<String>(disponibilite);
    if (!nullToAbsent || odometer != null) {
      map['odometer'] = Variable<double>(odometer);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || couleur != null) {
      map['couleur'] = Variable<String>(couleur);
    }
    if (!nullToAbsent || anneeConstruction != null) {
      map['annee_construction'] = Variable<int>(anneeConstruction);
    }
    if (!nullToAbsent || numeroMoteur != null) {
      map['numero_moteur'] = Variable<String>(numeroMoteur);
    }
    if (!nullToAbsent || numeroChassis != null) {
      map['numero_chassis'] = Variable<String>(numeroChassis);
    }
    if (!nullToAbsent || dateDernierEntretien != null) {
      map['date_dernier_entretien'] = Variable<DateTime>(dateDernierEntretien);
    }
    if (!nullToAbsent || kilometrageProchainEntretien != null) {
      map['kilometrage_prochain_entretien'] = Variable<double>(
        kilometrageProchainEntretien,
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['synchronise'] = Variable<bool>(synchronise);
    map['active'] = Variable<bool>(active);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      name: Value(name),
      licensePlate: Value(licensePlate),
      typeVehicule: Value(typeVehicule),
      typeCarrosserie: Value(typeCarrosserie),
      ptac: ptac == null && nullToAbsent ? const Value.absent() : Value(ptac),
      tonnage: tonnage == null && nullToAbsent
          ? const Value.absent()
          : Value(tonnage),
      consommation100km: consommation100km == null && nullToAbsent
          ? const Value.absent()
          : Value(consommation100km),
      capaciteReservoir: capaciteReservoir == null && nullToAbsent
          ? const Value.absent()
          : Value(capaciteReservoir),
      disponibilite: Value(disponibilite),
      odometer: odometer == null && nullToAbsent
          ? const Value.absent()
          : Value(odometer),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      couleur: couleur == null && nullToAbsent
          ? const Value.absent()
          : Value(couleur),
      anneeConstruction: anneeConstruction == null && nullToAbsent
          ? const Value.absent()
          : Value(anneeConstruction),
      numeroMoteur: numeroMoteur == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroMoteur),
      numeroChassis: numeroChassis == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroChassis),
      dateDernierEntretien: dateDernierEntretien == null && nullToAbsent
          ? const Value.absent()
          : Value(dateDernierEntretien),
      kilometrageProchainEntretien:
          kilometrageProchainEntretien == null && nullToAbsent
          ? const Value.absent()
          : Value(kilometrageProchainEntretien),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      synchronise: Value(synchronise),
      active: Value(active),
    );
  }

  factory VehicleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleData(
      id: serializer.fromJson<int>(json['id']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      name: serializer.fromJson<String>(json['name']),
      licensePlate: serializer.fromJson<String>(json['licensePlate']),
      typeVehicule: serializer.fromJson<String>(json['typeVehicule']),
      typeCarrosserie: serializer.fromJson<String>(json['typeCarrosserie']),
      ptac: serializer.fromJson<double?>(json['ptac']),
      tonnage: serializer.fromJson<double?>(json['tonnage']),
      consommation100km: serializer.fromJson<double?>(
        json['consommation100km'],
      ),
      capaciteReservoir: serializer.fromJson<double?>(
        json['capaciteReservoir'],
      ),
      disponibilite: serializer.fromJson<String>(json['disponibilite']),
      odometer: serializer.fromJson<double?>(json['odometer']),
      model: serializer.fromJson<String?>(json['model']),
      brand: serializer.fromJson<String?>(json['brand']),
      couleur: serializer.fromJson<String?>(json['couleur']),
      anneeConstruction: serializer.fromJson<int?>(json['anneeConstruction']),
      numeroMoteur: serializer.fromJson<String?>(json['numeroMoteur']),
      numeroChassis: serializer.fromJson<String?>(json['numeroChassis']),
      dateDernierEntretien: serializer.fromJson<DateTime?>(
        json['dateDernierEntretien'],
      ),
      kilometrageProchainEntretien: serializer.fromJson<double?>(
        json['kilometrageProchainEntretien'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'name': serializer.toJson<String>(name),
      'licensePlate': serializer.toJson<String>(licensePlate),
      'typeVehicule': serializer.toJson<String>(typeVehicule),
      'typeCarrosserie': serializer.toJson<String>(typeCarrosserie),
      'ptac': serializer.toJson<double?>(ptac),
      'tonnage': serializer.toJson<double?>(tonnage),
      'consommation100km': serializer.toJson<double?>(consommation100km),
      'capaciteReservoir': serializer.toJson<double?>(capaciteReservoir),
      'disponibilite': serializer.toJson<String>(disponibilite),
      'odometer': serializer.toJson<double?>(odometer),
      'model': serializer.toJson<String?>(model),
      'brand': serializer.toJson<String?>(brand),
      'couleur': serializer.toJson<String?>(couleur),
      'anneeConstruction': serializer.toJson<int?>(anneeConstruction),
      'numeroMoteur': serializer.toJson<String?>(numeroMoteur),
      'numeroChassis': serializer.toJson<String?>(numeroChassis),
      'dateDernierEntretien': serializer.toJson<DateTime?>(
        dateDernierEntretien,
      ),
      'kilometrageProchainEntretien': serializer.toJson<double?>(
        kilometrageProchainEntretien,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'synchronise': serializer.toJson<bool>(synchronise),
      'active': serializer.toJson<bool>(active),
    };
  }

  VehicleData copyWith({
    int? id,
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    String? name,
    String? licensePlate,
    String? typeVehicule,
    String? typeCarrosserie,
    Value<double?> ptac = const Value.absent(),
    Value<double?> tonnage = const Value.absent(),
    Value<double?> consommation100km = const Value.absent(),
    Value<double?> capaciteReservoir = const Value.absent(),
    String? disponibilite,
    Value<double?> odometer = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<String?> couleur = const Value.absent(),
    Value<int?> anneeConstruction = const Value.absent(),
    Value<String?> numeroMoteur = const Value.absent(),
    Value<String?> numeroChassis = const Value.absent(),
    Value<DateTime?> dateDernierEntretien = const Value.absent(),
    Value<double?> kilometrageProchainEntretien = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? synchronise,
    bool? active,
  }) => VehicleData(
    id: id ?? this.id,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    name: name ?? this.name,
    licensePlate: licensePlate ?? this.licensePlate,
    typeVehicule: typeVehicule ?? this.typeVehicule,
    typeCarrosserie: typeCarrosserie ?? this.typeCarrosserie,
    ptac: ptac.present ? ptac.value : this.ptac,
    tonnage: tonnage.present ? tonnage.value : this.tonnage,
    consommation100km: consommation100km.present
        ? consommation100km.value
        : this.consommation100km,
    capaciteReservoir: capaciteReservoir.present
        ? capaciteReservoir.value
        : this.capaciteReservoir,
    disponibilite: disponibilite ?? this.disponibilite,
    odometer: odometer.present ? odometer.value : this.odometer,
    model: model.present ? model.value : this.model,
    brand: brand.present ? brand.value : this.brand,
    couleur: couleur.present ? couleur.value : this.couleur,
    anneeConstruction: anneeConstruction.present
        ? anneeConstruction.value
        : this.anneeConstruction,
    numeroMoteur: numeroMoteur.present ? numeroMoteur.value : this.numeroMoteur,
    numeroChassis: numeroChassis.present
        ? numeroChassis.value
        : this.numeroChassis,
    dateDernierEntretien: dateDernierEntretien.present
        ? dateDernierEntretien.value
        : this.dateDernierEntretien,
    kilometrageProchainEntretien: kilometrageProchainEntretien.present
        ? kilometrageProchainEntretien.value
        : this.kilometrageProchainEntretien,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    synchronise: synchronise ?? this.synchronise,
    active: active ?? this.active,
  );
  VehicleData copyWithCompanion(VehiclesCompanion data) {
    return VehicleData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      name: data.name.present ? data.name.value : this.name,
      licensePlate: data.licensePlate.present
          ? data.licensePlate.value
          : this.licensePlate,
      typeVehicule: data.typeVehicule.present
          ? data.typeVehicule.value
          : this.typeVehicule,
      typeCarrosserie: data.typeCarrosserie.present
          ? data.typeCarrosserie.value
          : this.typeCarrosserie,
      ptac: data.ptac.present ? data.ptac.value : this.ptac,
      tonnage: data.tonnage.present ? data.tonnage.value : this.tonnage,
      consommation100km: data.consommation100km.present
          ? data.consommation100km.value
          : this.consommation100km,
      capaciteReservoir: data.capaciteReservoir.present
          ? data.capaciteReservoir.value
          : this.capaciteReservoir,
      disponibilite: data.disponibilite.present
          ? data.disponibilite.value
          : this.disponibilite,
      odometer: data.odometer.present ? data.odometer.value : this.odometer,
      model: data.model.present ? data.model.value : this.model,
      brand: data.brand.present ? data.brand.value : this.brand,
      couleur: data.couleur.present ? data.couleur.value : this.couleur,
      anneeConstruction: data.anneeConstruction.present
          ? data.anneeConstruction.value
          : this.anneeConstruction,
      numeroMoteur: data.numeroMoteur.present
          ? data.numeroMoteur.value
          : this.numeroMoteur,
      numeroChassis: data.numeroChassis.present
          ? data.numeroChassis.value
          : this.numeroChassis,
      dateDernierEntretien: data.dateDernierEntretien.present
          ? data.dateDernierEntretien.value
          : this.dateDernierEntretien,
      kilometrageProchainEntretien: data.kilometrageProchainEntretien.present
          ? data.kilometrageProchainEntretien.value
          : this.kilometrageProchainEntretien,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('name: $name, ')
          ..write('licensePlate: $licensePlate, ')
          ..write('typeVehicule: $typeVehicule, ')
          ..write('typeCarrosserie: $typeCarrosserie, ')
          ..write('ptac: $ptac, ')
          ..write('tonnage: $tonnage, ')
          ..write('consommation100km: $consommation100km, ')
          ..write('capaciteReservoir: $capaciteReservoir, ')
          ..write('disponibilite: $disponibilite, ')
          ..write('odometer: $odometer, ')
          ..write('model: $model, ')
          ..write('brand: $brand, ')
          ..write('couleur: $couleur, ')
          ..write('anneeConstruction: $anneeConstruction, ')
          ..write('numeroMoteur: $numeroMoteur, ')
          ..write('numeroChassis: $numeroChassis, ')
          ..write('dateDernierEntretien: $dateDernierEntretien, ')
          ..write(
            'kilometrageProchainEntretien: $kilometrageProchainEntretien, ',
          )
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    serverId,
    writeDate,
    name,
    licensePlate,
    typeVehicule,
    typeCarrosserie,
    ptac,
    tonnage,
    consommation100km,
    capaciteReservoir,
    disponibilite,
    odometer,
    model,
    brand,
    couleur,
    anneeConstruction,
    numeroMoteur,
    numeroChassis,
    dateDernierEntretien,
    kilometrageProchainEntretien,
    createdAt,
    updatedAt,
    synchronise,
    active,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.name == this.name &&
          other.licensePlate == this.licensePlate &&
          other.typeVehicule == this.typeVehicule &&
          other.typeCarrosserie == this.typeCarrosserie &&
          other.ptac == this.ptac &&
          other.tonnage == this.tonnage &&
          other.consommation100km == this.consommation100km &&
          other.capaciteReservoir == this.capaciteReservoir &&
          other.disponibilite == this.disponibilite &&
          other.odometer == this.odometer &&
          other.model == this.model &&
          other.brand == this.brand &&
          other.couleur == this.couleur &&
          other.anneeConstruction == this.anneeConstruction &&
          other.numeroMoteur == this.numeroMoteur &&
          other.numeroChassis == this.numeroChassis &&
          other.dateDernierEntretien == this.dateDernierEntretien &&
          other.kilometrageProchainEntretien ==
              this.kilometrageProchainEntretien &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.synchronise == this.synchronise &&
          other.active == this.active);
}

class VehiclesCompanion extends UpdateCompanion<VehicleData> {
  final Value<int> id;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<String> name;
  final Value<String> licensePlate;
  final Value<String> typeVehicule;
  final Value<String> typeCarrosserie;
  final Value<double?> ptac;
  final Value<double?> tonnage;
  final Value<double?> consommation100km;
  final Value<double?> capaciteReservoir;
  final Value<String> disponibilite;
  final Value<double?> odometer;
  final Value<String?> model;
  final Value<String?> brand;
  final Value<String?> couleur;
  final Value<int?> anneeConstruction;
  final Value<String?> numeroMoteur;
  final Value<String?> numeroChassis;
  final Value<DateTime?> dateDernierEntretien;
  final Value<double?> kilometrageProchainEntretien;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> synchronise;
  final Value<bool> active;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.name = const Value.absent(),
    this.licensePlate = const Value.absent(),
    this.typeVehicule = const Value.absent(),
    this.typeCarrosserie = const Value.absent(),
    this.ptac = const Value.absent(),
    this.tonnage = const Value.absent(),
    this.consommation100km = const Value.absent(),
    this.capaciteReservoir = const Value.absent(),
    this.disponibilite = const Value.absent(),
    this.odometer = const Value.absent(),
    this.model = const Value.absent(),
    this.brand = const Value.absent(),
    this.couleur = const Value.absent(),
    this.anneeConstruction = const Value.absent(),
    this.numeroMoteur = const Value.absent(),
    this.numeroChassis = const Value.absent(),
    this.dateDernierEntretien = const Value.absent(),
    this.kilometrageProchainEntretien = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
  });
  VehiclesCompanion.insert({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    required String name,
    required String licensePlate,
    required String typeVehicule,
    required String typeCarrosserie,
    this.ptac = const Value.absent(),
    this.tonnage = const Value.absent(),
    this.consommation100km = const Value.absent(),
    this.capaciteReservoir = const Value.absent(),
    required String disponibilite,
    this.odometer = const Value.absent(),
    this.model = const Value.absent(),
    this.brand = const Value.absent(),
    this.couleur = const Value.absent(),
    this.anneeConstruction = const Value.absent(),
    this.numeroMoteur = const Value.absent(),
    this.numeroChassis = const Value.absent(),
    this.dateDernierEntretien = const Value.absent(),
    this.kilometrageProchainEntretien = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
  }) : name = Value(name),
       licensePlate = Value(licensePlate),
       typeVehicule = Value(typeVehicule),
       typeCarrosserie = Value(typeCarrosserie),
       disponibilite = Value(disponibilite),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VehicleData> custom({
    Expression<int>? id,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<String>? name,
    Expression<String>? licensePlate,
    Expression<String>? typeVehicule,
    Expression<String>? typeCarrosserie,
    Expression<double>? ptac,
    Expression<double>? tonnage,
    Expression<double>? consommation100km,
    Expression<double>? capaciteReservoir,
    Expression<String>? disponibilite,
    Expression<double>? odometer,
    Expression<String>? model,
    Expression<String>? brand,
    Expression<String>? couleur,
    Expression<int>? anneeConstruction,
    Expression<String>? numeroMoteur,
    Expression<String>? numeroChassis,
    Expression<DateTime>? dateDernierEntretien,
    Expression<double>? kilometrageProchainEntretien,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? synchronise,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (name != null) 'name': name,
      if (licensePlate != null) 'license_plate': licensePlate,
      if (typeVehicule != null) 'type_vehicule': typeVehicule,
      if (typeCarrosserie != null) 'type_carrosserie': typeCarrosserie,
      if (ptac != null) 'ptac': ptac,
      if (tonnage != null) 'tonnage': tonnage,
      if (consommation100km != null) 'consommation100km': consommation100km,
      if (capaciteReservoir != null) 'capacite_reservoir': capaciteReservoir,
      if (disponibilite != null) 'disponibilite': disponibilite,
      if (odometer != null) 'odometer': odometer,
      if (model != null) 'model': model,
      if (brand != null) 'brand': brand,
      if (couleur != null) 'couleur': couleur,
      if (anneeConstruction != null) 'annee_construction': anneeConstruction,
      if (numeroMoteur != null) 'numero_moteur': numeroMoteur,
      if (numeroChassis != null) 'numero_chassis': numeroChassis,
      if (dateDernierEntretien != null)
        'date_dernier_entretien': dateDernierEntretien,
      if (kilometrageProchainEntretien != null)
        'kilometrage_prochain_entretien': kilometrageProchainEntretien,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (synchronise != null) 'synchronise': synchronise,
      if (active != null) 'active': active,
    });
  }

  VehiclesCompanion copyWith({
    Value<int>? id,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<String>? name,
    Value<String>? licensePlate,
    Value<String>? typeVehicule,
    Value<String>? typeCarrosserie,
    Value<double?>? ptac,
    Value<double?>? tonnage,
    Value<double?>? consommation100km,
    Value<double?>? capaciteReservoir,
    Value<String>? disponibilite,
    Value<double?>? odometer,
    Value<String?>? model,
    Value<String?>? brand,
    Value<String?>? couleur,
    Value<int?>? anneeConstruction,
    Value<String?>? numeroMoteur,
    Value<String?>? numeroChassis,
    Value<DateTime?>? dateDernierEntretien,
    Value<double?>? kilometrageProchainEntretien,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? synchronise,
    Value<bool>? active,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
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
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      synchronise: synchronise ?? this.synchronise,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (licensePlate.present) {
      map['license_plate'] = Variable<String>(licensePlate.value);
    }
    if (typeVehicule.present) {
      map['type_vehicule'] = Variable<String>(typeVehicule.value);
    }
    if (typeCarrosserie.present) {
      map['type_carrosserie'] = Variable<String>(typeCarrosserie.value);
    }
    if (ptac.present) {
      map['ptac'] = Variable<double>(ptac.value);
    }
    if (tonnage.present) {
      map['tonnage'] = Variable<double>(tonnage.value);
    }
    if (consommation100km.present) {
      map['consommation100km'] = Variable<double>(consommation100km.value);
    }
    if (capaciteReservoir.present) {
      map['capacite_reservoir'] = Variable<double>(capaciteReservoir.value);
    }
    if (disponibilite.present) {
      map['disponibilite'] = Variable<String>(disponibilite.value);
    }
    if (odometer.present) {
      map['odometer'] = Variable<double>(odometer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (couleur.present) {
      map['couleur'] = Variable<String>(couleur.value);
    }
    if (anneeConstruction.present) {
      map['annee_construction'] = Variable<int>(anneeConstruction.value);
    }
    if (numeroMoteur.present) {
      map['numero_moteur'] = Variable<String>(numeroMoteur.value);
    }
    if (numeroChassis.present) {
      map['numero_chassis'] = Variable<String>(numeroChassis.value);
    }
    if (dateDernierEntretien.present) {
      map['date_dernier_entretien'] = Variable<DateTime>(
        dateDernierEntretien.value,
      );
    }
    if (kilometrageProchainEntretien.present) {
      map['kilometrage_prochain_entretien'] = Variable<double>(
        kilometrageProchainEntretien.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('name: $name, ')
          ..write('licensePlate: $licensePlate, ')
          ..write('typeVehicule: $typeVehicule, ')
          ..write('typeCarrosserie: $typeCarrosserie, ')
          ..write('ptac: $ptac, ')
          ..write('tonnage: $tonnage, ')
          ..write('consommation100km: $consommation100km, ')
          ..write('capaciteReservoir: $capaciteReservoir, ')
          ..write('disponibilite: $disponibilite, ')
          ..write('odometer: $odometer, ')
          ..write('model: $model, ')
          ..write('brand: $brand, ')
          ..write('couleur: $couleur, ')
          ..write('anneeConstruction: $anneeConstruction, ')
          ..write('numeroMoteur: $numeroMoteur, ')
          ..write('numeroChassis: $numeroChassis, ')
          ..write('dateDernierEntretien: $dateDernierEntretien, ')
          ..write(
            'kilometrageProchainEntretien: $kilometrageProchainEntretien, ',
          )
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $IncidentsTable extends Incidents
    with TableInfo<$IncidentsTable, IncidentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncidentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chauffeurIdMeta = const VerificationMeta(
    'chauffeurId',
  );
  @override
  late final GeneratedColumn<int> chauffeurId = GeneratedColumn<int>(
    'chauffeur_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeIncidentMeta = const VerificationMeta(
    'typeIncident',
  );
  @override
  late final GeneratedColumn<String> typeIncident = GeneratedColumn<String>(
    'type_incident',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _graviteMeta = const VerificationMeta(
    'gravite',
  );
  @override
  late final GeneratedColumn<String> gravite = GeneratedColumn<String>(
    'gravite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIncidentMeta = const VerificationMeta(
    'dateIncident',
  );
  @override
  late final GeneratedColumn<DateTime> dateIncident = GeneratedColumn<DateTime>(
    'date_incident',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fichierPathMeta = const VerificationMeta(
    'fichierPath',
  );
  @override
  late final GeneratedColumn<String> fichierPath = GeneratedColumn<String>(
    'fichier_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fichierUrlMeta = const VerificationMeta(
    'fichierUrl',
  );
  @override
  late final GeneratedColumn<String> fichierUrl = GeneratedColumn<String>(
    'fichier_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lieuIncidentMeta = const VerificationMeta(
    'lieuIncident',
  );
  @override
  late final GeneratedColumn<String> lieuIncident = GeneratedColumn<String>(
    'lieu_incident',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observationsMeta = const VerificationMeta(
    'observations',
  );
  @override
  late final GeneratedColumn<String> observations = GeneratedColumn<String>(
    'observations',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationEnvoyeeMeta =
      const VerificationMeta('notificationEnvoyee');
  @override
  late final GeneratedColumn<bool> notificationEnvoyee = GeneratedColumn<bool>(
    'notification_envoyee',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notification_envoyee" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _videoPathMeta = const VerificationMeta(
    'videoPath',
  );
  @override
  late final GeneratedColumn<String> videoPath = GeneratedColumn<String>(
    'video_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    vehicleId,
    chauffeurId,
    typeIncident,
    gravite,
    dateIncident,
    latitude,
    longitude,
    description,
    fichierPath,
    fichierUrl,
    status,
    createdAt,
    updatedAt,
    lieuIncident,
    observations,
    notificationEnvoyee,
    synchronise,
    photoPath,
    videoPath,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'incidents';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncidentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('chauffeur_id')) {
      context.handle(
        _chauffeurIdMeta,
        chauffeurId.isAcceptableOrUnknown(
          data['chauffeur_id']!,
          _chauffeurIdMeta,
        ),
      );
    }
    if (data.containsKey('type_incident')) {
      context.handle(
        _typeIncidentMeta,
        typeIncident.isAcceptableOrUnknown(
          data['type_incident']!,
          _typeIncidentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeIncidentMeta);
    }
    if (data.containsKey('gravite')) {
      context.handle(
        _graviteMeta,
        gravite.isAcceptableOrUnknown(data['gravite']!, _graviteMeta),
      );
    } else if (isInserting) {
      context.missing(_graviteMeta);
    }
    if (data.containsKey('date_incident')) {
      context.handle(
        _dateIncidentMeta,
        dateIncident.isAcceptableOrUnknown(
          data['date_incident']!,
          _dateIncidentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateIncidentMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('fichier_path')) {
      context.handle(
        _fichierPathMeta,
        fichierPath.isAcceptableOrUnknown(
          data['fichier_path']!,
          _fichierPathMeta,
        ),
      );
    }
    if (data.containsKey('fichier_url')) {
      context.handle(
        _fichierUrlMeta,
        fichierUrl.isAcceptableOrUnknown(data['fichier_url']!, _fichierUrlMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('lieu_incident')) {
      context.handle(
        _lieuIncidentMeta,
        lieuIncident.isAcceptableOrUnknown(
          data['lieu_incident']!,
          _lieuIncidentMeta,
        ),
      );
    }
    if (data.containsKey('observations')) {
      context.handle(
        _observationsMeta,
        observations.isAcceptableOrUnknown(
          data['observations']!,
          _observationsMeta,
        ),
      );
    }
    if (data.containsKey('notification_envoyee')) {
      context.handle(
        _notificationEnvoyeeMeta,
        notificationEnvoyee.isAcceptableOrUnknown(
          data['notification_envoyee']!,
          _notificationEnvoyeeMeta,
        ),
      );
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('video_path')) {
      context.handle(
        _videoPathMeta,
        videoPath.isAcceptableOrUnknown(data['video_path']!, _videoPathMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncidentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncidentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      ),
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      ),
      chauffeurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chauffeur_id'],
      ),
      typeIncident: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_incident'],
      )!,
      gravite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gravite'],
      )!,
      dateIncident: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_incident'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      fichierPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fichier_path'],
      ),
      fichierUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fichier_url'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      lieuIncident: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lieu_incident'],
      ),
      observations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observations'],
      ),
      notificationEnvoyee: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notification_envoyee'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      videoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_path'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $IncidentsTable createAlias(String alias) {
    return $IncidentsTable(attachedDatabase, alias);
  }
}

class IncidentData extends DataClass implements Insertable<IncidentData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final int? voyageId;
  final int? vehicleId;
  final int? chauffeurId;
  final String typeIncident;
  final String gravite;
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
  final bool active;
  const IncidentData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.voyageId,
    this.vehicleId,
    this.chauffeurId,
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
    required this.notificationEnvoyee,
    required this.synchronise,
    this.photoPath,
    this.videoPath,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    if (!nullToAbsent || voyageId != null) {
      map['voyage_id'] = Variable<int>(voyageId);
    }
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<int>(vehicleId);
    }
    if (!nullToAbsent || chauffeurId != null) {
      map['chauffeur_id'] = Variable<int>(chauffeurId);
    }
    map['type_incident'] = Variable<String>(typeIncident);
    map['gravite'] = Variable<String>(gravite);
    map['date_incident'] = Variable<DateTime>(dateIncident);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || fichierPath != null) {
      map['fichier_path'] = Variable<String>(fichierPath);
    }
    if (!nullToAbsent || fichierUrl != null) {
      map['fichier_url'] = Variable<String>(fichierUrl);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lieuIncident != null) {
      map['lieu_incident'] = Variable<String>(lieuIncident);
    }
    if (!nullToAbsent || observations != null) {
      map['observations'] = Variable<String>(observations);
    }
    map['notification_envoyee'] = Variable<bool>(notificationEnvoyee);
    map['synchronise'] = Variable<bool>(synchronise);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || videoPath != null) {
      map['video_path'] = Variable<String>(videoPath);
    }
    map['active'] = Variable<bool>(active);
    return map;
  }

  IncidentsCompanion toCompanion(bool nullToAbsent) {
    return IncidentsCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      voyageId: voyageId == null && nullToAbsent
          ? const Value.absent()
          : Value(voyageId),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      chauffeurId: chauffeurId == null && nullToAbsent
          ? const Value.absent()
          : Value(chauffeurId),
      typeIncident: Value(typeIncident),
      gravite: Value(gravite),
      dateIncident: Value(dateIncident),
      latitude: Value(latitude),
      longitude: Value(longitude),
      description: Value(description),
      fichierPath: fichierPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fichierPath),
      fichierUrl: fichierUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fichierUrl),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lieuIncident: lieuIncident == null && nullToAbsent
          ? const Value.absent()
          : Value(lieuIncident),
      observations: observations == null && nullToAbsent
          ? const Value.absent()
          : Value(observations),
      notificationEnvoyee: Value(notificationEnvoyee),
      synchronise: Value(synchronise),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      videoPath: videoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(videoPath),
      active: Value(active),
    );
  }

  factory IncidentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncidentData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      voyageId: serializer.fromJson<int?>(json['voyageId']),
      vehicleId: serializer.fromJson<int?>(json['vehicleId']),
      chauffeurId: serializer.fromJson<int?>(json['chauffeurId']),
      typeIncident: serializer.fromJson<String>(json['typeIncident']),
      gravite: serializer.fromJson<String>(json['gravite']),
      dateIncident: serializer.fromJson<DateTime>(json['dateIncident']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      description: serializer.fromJson<String>(json['description']),
      fichierPath: serializer.fromJson<String?>(json['fichierPath']),
      fichierUrl: serializer.fromJson<String?>(json['fichierUrl']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lieuIncident: serializer.fromJson<String?>(json['lieuIncident']),
      observations: serializer.fromJson<String?>(json['observations']),
      notificationEnvoyee: serializer.fromJson<bool>(
        json['notificationEnvoyee'],
      ),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      videoPath: serializer.fromJson<String?>(json['videoPath']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'voyageId': serializer.toJson<int?>(voyageId),
      'vehicleId': serializer.toJson<int?>(vehicleId),
      'chauffeurId': serializer.toJson<int?>(chauffeurId),
      'typeIncident': serializer.toJson<String>(typeIncident),
      'gravite': serializer.toJson<String>(gravite),
      'dateIncident': serializer.toJson<DateTime>(dateIncident),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'description': serializer.toJson<String>(description),
      'fichierPath': serializer.toJson<String?>(fichierPath),
      'fichierUrl': serializer.toJson<String?>(fichierUrl),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lieuIncident': serializer.toJson<String?>(lieuIncident),
      'observations': serializer.toJson<String?>(observations),
      'notificationEnvoyee': serializer.toJson<bool>(notificationEnvoyee),
      'synchronise': serializer.toJson<bool>(synchronise),
      'photoPath': serializer.toJson<String?>(photoPath),
      'videoPath': serializer.toJson<String?>(videoPath),
      'active': serializer.toJson<bool>(active),
    };
  }

  IncidentData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    Value<int?> voyageId = const Value.absent(),
    Value<int?> vehicleId = const Value.absent(),
    Value<int?> chauffeurId = const Value.absent(),
    String? typeIncident,
    String? gravite,
    DateTime? dateIncident,
    double? latitude,
    double? longitude,
    String? description,
    Value<String?> fichierPath = const Value.absent(),
    Value<String?> fichierUrl = const Value.absent(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<String?> lieuIncident = const Value.absent(),
    Value<String?> observations = const Value.absent(),
    bool? notificationEnvoyee,
    bool? synchronise,
    Value<String?> photoPath = const Value.absent(),
    Value<String?> videoPath = const Value.absent(),
    bool? active,
  }) => IncidentData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    voyageId: voyageId.present ? voyageId.value : this.voyageId,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    chauffeurId: chauffeurId.present ? chauffeurId.value : this.chauffeurId,
    typeIncident: typeIncident ?? this.typeIncident,
    gravite: gravite ?? this.gravite,
    dateIncident: dateIncident ?? this.dateIncident,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    description: description ?? this.description,
    fichierPath: fichierPath.present ? fichierPath.value : this.fichierPath,
    fichierUrl: fichierUrl.present ? fichierUrl.value : this.fichierUrl,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    lieuIncident: lieuIncident.present ? lieuIncident.value : this.lieuIncident,
    observations: observations.present ? observations.value : this.observations,
    notificationEnvoyee: notificationEnvoyee ?? this.notificationEnvoyee,
    synchronise: synchronise ?? this.synchronise,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    videoPath: videoPath.present ? videoPath.value : this.videoPath,
    active: active ?? this.active,
  );
  IncidentData copyWithCompanion(IncidentsCompanion data) {
    return IncidentData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      chauffeurId: data.chauffeurId.present
          ? data.chauffeurId.value
          : this.chauffeurId,
      typeIncident: data.typeIncident.present
          ? data.typeIncident.value
          : this.typeIncident,
      gravite: data.gravite.present ? data.gravite.value : this.gravite,
      dateIncident: data.dateIncident.present
          ? data.dateIncident.value
          : this.dateIncident,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      description: data.description.present
          ? data.description.value
          : this.description,
      fichierPath: data.fichierPath.present
          ? data.fichierPath.value
          : this.fichierPath,
      fichierUrl: data.fichierUrl.present
          ? data.fichierUrl.value
          : this.fichierUrl,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lieuIncident: data.lieuIncident.present
          ? data.lieuIncident.value
          : this.lieuIncident,
      observations: data.observations.present
          ? data.observations.value
          : this.observations,
      notificationEnvoyee: data.notificationEnvoyee.present
          ? data.notificationEnvoyee.value
          : this.notificationEnvoyee,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      videoPath: data.videoPath.present ? data.videoPath.value : this.videoPath,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncidentData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('typeIncident: $typeIncident, ')
          ..write('gravite: $gravite, ')
          ..write('dateIncident: $dateIncident, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('description: $description, ')
          ..write('fichierPath: $fichierPath, ')
          ..write('fichierUrl: $fichierUrl, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lieuIncident: $lieuIncident, ')
          ..write('observations: $observations, ')
          ..write('notificationEnvoyee: $notificationEnvoyee, ')
          ..write('synchronise: $synchronise, ')
          ..write('photoPath: $photoPath, ')
          ..write('videoPath: $videoPath, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    vehicleId,
    chauffeurId,
    typeIncident,
    gravite,
    dateIncident,
    latitude,
    longitude,
    description,
    fichierPath,
    fichierUrl,
    status,
    createdAt,
    updatedAt,
    lieuIncident,
    observations,
    notificationEnvoyee,
    synchronise,
    photoPath,
    videoPath,
    active,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncidentData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.voyageId == this.voyageId &&
          other.vehicleId == this.vehicleId &&
          other.chauffeurId == this.chauffeurId &&
          other.typeIncident == this.typeIncident &&
          other.gravite == this.gravite &&
          other.dateIncident == this.dateIncident &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.description == this.description &&
          other.fichierPath == this.fichierPath &&
          other.fichierUrl == this.fichierUrl &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lieuIncident == this.lieuIncident &&
          other.observations == this.observations &&
          other.notificationEnvoyee == this.notificationEnvoyee &&
          other.synchronise == this.synchronise &&
          other.photoPath == this.photoPath &&
          other.videoPath == this.videoPath &&
          other.active == this.active);
}

class IncidentsCompanion extends UpdateCompanion<IncidentData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<int?> voyageId;
  final Value<int?> vehicleId;
  final Value<int?> chauffeurId;
  final Value<String> typeIncident;
  final Value<String> gravite;
  final Value<DateTime> dateIncident;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> description;
  final Value<String?> fichierPath;
  final Value<String?> fichierUrl;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> lieuIncident;
  final Value<String?> observations;
  final Value<bool> notificationEnvoyee;
  final Value<bool> synchronise;
  final Value<String?> photoPath;
  final Value<String?> videoPath;
  final Value<bool> active;
  const IncidentsCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    this.typeIncident = const Value.absent(),
    this.gravite = const Value.absent(),
    this.dateIncident = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.description = const Value.absent(),
    this.fichierPath = const Value.absent(),
    this.fichierUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lieuIncident = const Value.absent(),
    this.observations = const Value.absent(),
    this.notificationEnvoyee = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.videoPath = const Value.absent(),
    this.active = const Value.absent(),
  });
  IncidentsCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    required String typeIncident,
    required String gravite,
    required DateTime dateIncident,
    required double latitude,
    required double longitude,
    required String description,
    this.fichierPath = const Value.absent(),
    this.fichierUrl = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.lieuIncident = const Value.absent(),
    this.observations = const Value.absent(),
    this.notificationEnvoyee = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.videoPath = const Value.absent(),
    this.active = const Value.absent(),
  }) : typeIncident = Value(typeIncident),
       gravite = Value(gravite),
       dateIncident = Value(dateIncident),
       latitude = Value(latitude),
       longitude = Value(longitude),
       description = Value(description),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<IncidentData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<int>? voyageId,
    Expression<int>? vehicleId,
    Expression<int>? chauffeurId,
    Expression<String>? typeIncident,
    Expression<String>? gravite,
    Expression<DateTime>? dateIncident,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? description,
    Expression<String>? fichierPath,
    Expression<String>? fichierUrl,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? lieuIncident,
    Expression<String>? observations,
    Expression<bool>? notificationEnvoyee,
    Expression<bool>? synchronise,
    Expression<String>? photoPath,
    Expression<String>? videoPath,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (voyageId != null) 'voyage_id': voyageId,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (chauffeurId != null) 'chauffeur_id': chauffeurId,
      if (typeIncident != null) 'type_incident': typeIncident,
      if (gravite != null) 'gravite': gravite,
      if (dateIncident != null) 'date_incident': dateIncident,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (description != null) 'description': description,
      if (fichierPath != null) 'fichier_path': fichierPath,
      if (fichierUrl != null) 'fichier_url': fichierUrl,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lieuIncident != null) 'lieu_incident': lieuIncident,
      if (observations != null) 'observations': observations,
      if (notificationEnvoyee != null)
        'notification_envoyee': notificationEnvoyee,
      if (synchronise != null) 'synchronise': synchronise,
      if (photoPath != null) 'photo_path': photoPath,
      if (videoPath != null) 'video_path': videoPath,
      if (active != null) 'active': active,
    });
  }

  IncidentsCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<int?>? voyageId,
    Value<int?>? vehicleId,
    Value<int?>? chauffeurId,
    Value<String>? typeIncident,
    Value<String>? gravite,
    Value<DateTime>? dateIncident,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String>? description,
    Value<String?>? fichierPath,
    Value<String?>? fichierUrl,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String?>? lieuIncident,
    Value<String?>? observations,
    Value<bool>? notificationEnvoyee,
    Value<bool>? synchronise,
    Value<String?>? photoPath,
    Value<String?>? videoPath,
    Value<bool>? active,
  }) {
    return IncidentsCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      vehicleId: vehicleId ?? this.vehicleId,
      chauffeurId: chauffeurId ?? this.chauffeurId,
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (chauffeurId.present) {
      map['chauffeur_id'] = Variable<int>(chauffeurId.value);
    }
    if (typeIncident.present) {
      map['type_incident'] = Variable<String>(typeIncident.value);
    }
    if (gravite.present) {
      map['gravite'] = Variable<String>(gravite.value);
    }
    if (dateIncident.present) {
      map['date_incident'] = Variable<DateTime>(dateIncident.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (fichierPath.present) {
      map['fichier_path'] = Variable<String>(fichierPath.value);
    }
    if (fichierUrl.present) {
      map['fichier_url'] = Variable<String>(fichierUrl.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lieuIncident.present) {
      map['lieu_incident'] = Variable<String>(lieuIncident.value);
    }
    if (observations.present) {
      map['observations'] = Variable<String>(observations.value);
    }
    if (notificationEnvoyee.present) {
      map['notification_envoyee'] = Variable<bool>(notificationEnvoyee.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (videoPath.present) {
      map['video_path'] = Variable<String>(videoPath.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncidentsCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('typeIncident: $typeIncident, ')
          ..write('gravite: $gravite, ')
          ..write('dateIncident: $dateIncident, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('description: $description, ')
          ..write('fichierPath: $fichierPath, ')
          ..write('fichierUrl: $fichierUrl, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lieuIncident: $lieuIncident, ')
          ..write('observations: $observations, ')
          ..write('notificationEnvoyee: $notificationEnvoyee, ')
          ..write('synchronise: $synchronise, ')
          ..write('photoPath: $photoPath, ')
          ..write('videoPath: $videoPath, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $DepensesTable extends Depenses
    with TableInfo<$DepensesTable, DepenseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeDepenseMeta = const VerificationMeta(
    'typeDepense',
  );
  @override
  late final GeneratedColumn<String> typeDepense = GeneratedColumn<String>(
    'type_depense',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateDepenseMeta = const VerificationMeta(
    'dateDepense',
  );
  @override
  late final GeneratedColumn<DateTime> dateDepense = GeneratedColumn<DateTime>(
    'date_depense',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montantHtMeta = const VerificationMeta(
    'montantHt',
  );
  @override
  late final GeneratedColumn<double> montantHt = GeneratedColumn<double>(
    'montant_ht',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montantTvaMeta = const VerificationMeta(
    'montantTva',
  );
  @override
  late final GeneratedColumn<double> montantTva = GeneratedColumn<double>(
    'montant_tva',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _montantTtcMeta = const VerificationMeta(
    'montantTtc',
  );
  @override
  late final GeneratedColumn<double> montantTtc = GeneratedColumn<double>(
    'montant_ttc',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyIdMeta = const VerificationMeta(
    'currencyId',
  );
  @override
  late final GeneratedColumn<int> currencyId = GeneratedColumn<int>(
    'currency_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _litreCarburantMeta = const VerificationMeta(
    'litreCarburant',
  );
  @override
  late final GeneratedColumn<double> litreCarburant = GeneratedColumn<double>(
    'litre_carburant',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odometreCarburantMeta = const VerificationMeta(
    'odometreCarburant',
  );
  @override
  late final GeneratedColumn<int> odometreCarburant = GeneratedColumn<int>(
    'odometre_carburant',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observationsMeta = const VerificationMeta(
    'observations',
  );
  @override
  late final GeneratedColumn<String> observations = GeneratedColumn<String>(
    'observations',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synchroniseeMeta = const VerificationMeta(
    'synchronisee',
  );
  @override
  late final GeneratedColumn<bool> synchronisee = GeneratedColumn<bool>(
    'synchronisee',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronisee" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    vehicleId,
    typeDepense,
    dateDepense,
    montantHt,
    montantTva,
    montantTtc,
    currencyId,
    description,
    status,
    createdAt,
    updatedAt,
    litreCarburant,
    odometreCarburant,
    observations,
    synchronisee,
    photoPath,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'depenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<DepenseData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('type_depense')) {
      context.handle(
        _typeDepenseMeta,
        typeDepense.isAcceptableOrUnknown(
          data['type_depense']!,
          _typeDepenseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeDepenseMeta);
    }
    if (data.containsKey('date_depense')) {
      context.handle(
        _dateDepenseMeta,
        dateDepense.isAcceptableOrUnknown(
          data['date_depense']!,
          _dateDepenseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateDepenseMeta);
    }
    if (data.containsKey('montant_ht')) {
      context.handle(
        _montantHtMeta,
        montantHt.isAcceptableOrUnknown(data['montant_ht']!, _montantHtMeta),
      );
    } else if (isInserting) {
      context.missing(_montantHtMeta);
    }
    if (data.containsKey('montant_tva')) {
      context.handle(
        _montantTvaMeta,
        montantTva.isAcceptableOrUnknown(data['montant_tva']!, _montantTvaMeta),
      );
    }
    if (data.containsKey('montant_ttc')) {
      context.handle(
        _montantTtcMeta,
        montantTtc.isAcceptableOrUnknown(data['montant_ttc']!, _montantTtcMeta),
      );
    }
    if (data.containsKey('currency_id')) {
      context.handle(
        _currencyIdMeta,
        currencyId.isAcceptableOrUnknown(data['currency_id']!, _currencyIdMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('litre_carburant')) {
      context.handle(
        _litreCarburantMeta,
        litreCarburant.isAcceptableOrUnknown(
          data['litre_carburant']!,
          _litreCarburantMeta,
        ),
      );
    }
    if (data.containsKey('odometre_carburant')) {
      context.handle(
        _odometreCarburantMeta,
        odometreCarburant.isAcceptableOrUnknown(
          data['odometre_carburant']!,
          _odometreCarburantMeta,
        ),
      );
    }
    if (data.containsKey('observations')) {
      context.handle(
        _observationsMeta,
        observations.isAcceptableOrUnknown(
          data['observations']!,
          _observationsMeta,
        ),
      );
    }
    if (data.containsKey('synchronisee')) {
      context.handle(
        _synchroniseeMeta,
        synchronisee.isAcceptableOrUnknown(
          data['synchronisee']!,
          _synchroniseeMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DepenseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepenseData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      ),
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      ),
      typeDepense: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_depense'],
      )!,
      dateDepense: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_depense'],
      )!,
      montantHt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}montant_ht'],
      )!,
      montantTva: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}montant_tva'],
      ),
      montantTtc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}montant_ttc'],
      ),
      currencyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_id'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      litreCarburant: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}litre_carburant'],
      ),
      odometreCarburant: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometre_carburant'],
      ),
      observations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observations'],
      ),
      synchronisee: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronisee'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $DepensesTable createAlias(String alias) {
    return $DepensesTable(attachedDatabase, alias);
  }
}

class DepenseData extends DataClass implements Insertable<DepenseData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final int? voyageId;
  final int? vehicleId;
  final String typeDepense;
  final DateTime dateDepense;
  final double montantHt;
  final double? montantTva;
  final double? montantTtc;
  final int? currencyId;
  final String description;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? litreCarburant;
  final int? odometreCarburant;
  final String? observations;
  final bool synchronisee;
  final String? photoPath;
  final bool active;
  const DepenseData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    this.voyageId,
    this.vehicleId,
    required this.typeDepense,
    required this.dateDepense,
    required this.montantHt,
    this.montantTva,
    this.montantTtc,
    this.currencyId,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.litreCarburant,
    this.odometreCarburant,
    this.observations,
    required this.synchronisee,
    this.photoPath,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    if (!nullToAbsent || voyageId != null) {
      map['voyage_id'] = Variable<int>(voyageId);
    }
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<int>(vehicleId);
    }
    map['type_depense'] = Variable<String>(typeDepense);
    map['date_depense'] = Variable<DateTime>(dateDepense);
    map['montant_ht'] = Variable<double>(montantHt);
    if (!nullToAbsent || montantTva != null) {
      map['montant_tva'] = Variable<double>(montantTva);
    }
    if (!nullToAbsent || montantTtc != null) {
      map['montant_ttc'] = Variable<double>(montantTtc);
    }
    if (!nullToAbsent || currencyId != null) {
      map['currency_id'] = Variable<int>(currencyId);
    }
    map['description'] = Variable<String>(description);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || litreCarburant != null) {
      map['litre_carburant'] = Variable<double>(litreCarburant);
    }
    if (!nullToAbsent || odometreCarburant != null) {
      map['odometre_carburant'] = Variable<int>(odometreCarburant);
    }
    if (!nullToAbsent || observations != null) {
      map['observations'] = Variable<String>(observations);
    }
    map['synchronisee'] = Variable<bool>(synchronisee);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['active'] = Variable<bool>(active);
    return map;
  }

  DepensesCompanion toCompanion(bool nullToAbsent) {
    return DepensesCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      voyageId: voyageId == null && nullToAbsent
          ? const Value.absent()
          : Value(voyageId),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      typeDepense: Value(typeDepense),
      dateDepense: Value(dateDepense),
      montantHt: Value(montantHt),
      montantTva: montantTva == null && nullToAbsent
          ? const Value.absent()
          : Value(montantTva),
      montantTtc: montantTtc == null && nullToAbsent
          ? const Value.absent()
          : Value(montantTtc),
      currencyId: currencyId == null && nullToAbsent
          ? const Value.absent()
          : Value(currencyId),
      description: Value(description),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      litreCarburant: litreCarburant == null && nullToAbsent
          ? const Value.absent()
          : Value(litreCarburant),
      odometreCarburant: odometreCarburant == null && nullToAbsent
          ? const Value.absent()
          : Value(odometreCarburant),
      observations: observations == null && nullToAbsent
          ? const Value.absent()
          : Value(observations),
      synchronisee: Value(synchronisee),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      active: Value(active),
    );
  }

  factory DepenseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepenseData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      voyageId: serializer.fromJson<int?>(json['voyageId']),
      vehicleId: serializer.fromJson<int?>(json['vehicleId']),
      typeDepense: serializer.fromJson<String>(json['typeDepense']),
      dateDepense: serializer.fromJson<DateTime>(json['dateDepense']),
      montantHt: serializer.fromJson<double>(json['montantHt']),
      montantTva: serializer.fromJson<double?>(json['montantTva']),
      montantTtc: serializer.fromJson<double?>(json['montantTtc']),
      currencyId: serializer.fromJson<int?>(json['currencyId']),
      description: serializer.fromJson<String>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      litreCarburant: serializer.fromJson<double?>(json['litreCarburant']),
      odometreCarburant: serializer.fromJson<int?>(json['odometreCarburant']),
      observations: serializer.fromJson<String?>(json['observations']),
      synchronisee: serializer.fromJson<bool>(json['synchronisee']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'voyageId': serializer.toJson<int?>(voyageId),
      'vehicleId': serializer.toJson<int?>(vehicleId),
      'typeDepense': serializer.toJson<String>(typeDepense),
      'dateDepense': serializer.toJson<DateTime>(dateDepense),
      'montantHt': serializer.toJson<double>(montantHt),
      'montantTva': serializer.toJson<double?>(montantTva),
      'montantTtc': serializer.toJson<double?>(montantTtc),
      'currencyId': serializer.toJson<int?>(currencyId),
      'description': serializer.toJson<String>(description),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'litreCarburant': serializer.toJson<double?>(litreCarburant),
      'odometreCarburant': serializer.toJson<int?>(odometreCarburant),
      'observations': serializer.toJson<String?>(observations),
      'synchronisee': serializer.toJson<bool>(synchronisee),
      'photoPath': serializer.toJson<String?>(photoPath),
      'active': serializer.toJson<bool>(active),
    };
  }

  DepenseData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    Value<int?> voyageId = const Value.absent(),
    Value<int?> vehicleId = const Value.absent(),
    String? typeDepense,
    DateTime? dateDepense,
    double? montantHt,
    Value<double?> montantTva = const Value.absent(),
    Value<double?> montantTtc = const Value.absent(),
    Value<int?> currencyId = const Value.absent(),
    String? description,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<double?> litreCarburant = const Value.absent(),
    Value<int?> odometreCarburant = const Value.absent(),
    Value<String?> observations = const Value.absent(),
    bool? synchronisee,
    Value<String?> photoPath = const Value.absent(),
    bool? active,
  }) => DepenseData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    voyageId: voyageId.present ? voyageId.value : this.voyageId,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    typeDepense: typeDepense ?? this.typeDepense,
    dateDepense: dateDepense ?? this.dateDepense,
    montantHt: montantHt ?? this.montantHt,
    montantTva: montantTva.present ? montantTva.value : this.montantTva,
    montantTtc: montantTtc.present ? montantTtc.value : this.montantTtc,
    currencyId: currencyId.present ? currencyId.value : this.currencyId,
    description: description ?? this.description,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    litreCarburant: litreCarburant.present
        ? litreCarburant.value
        : this.litreCarburant,
    odometreCarburant: odometreCarburant.present
        ? odometreCarburant.value
        : this.odometreCarburant,
    observations: observations.present ? observations.value : this.observations,
    synchronisee: synchronisee ?? this.synchronisee,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    active: active ?? this.active,
  );
  DepenseData copyWithCompanion(DepensesCompanion data) {
    return DepenseData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      typeDepense: data.typeDepense.present
          ? data.typeDepense.value
          : this.typeDepense,
      dateDepense: data.dateDepense.present
          ? data.dateDepense.value
          : this.dateDepense,
      montantHt: data.montantHt.present ? data.montantHt.value : this.montantHt,
      montantTva: data.montantTva.present
          ? data.montantTva.value
          : this.montantTva,
      montantTtc: data.montantTtc.present
          ? data.montantTtc.value
          : this.montantTtc,
      currencyId: data.currencyId.present
          ? data.currencyId.value
          : this.currencyId,
      description: data.description.present
          ? data.description.value
          : this.description,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      litreCarburant: data.litreCarburant.present
          ? data.litreCarburant.value
          : this.litreCarburant,
      odometreCarburant: data.odometreCarburant.present
          ? data.odometreCarburant.value
          : this.odometreCarburant,
      observations: data.observations.present
          ? data.observations.value
          : this.observations,
      synchronisee: data.synchronisee.present
          ? data.synchronisee.value
          : this.synchronisee,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepenseData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('typeDepense: $typeDepense, ')
          ..write('dateDepense: $dateDepense, ')
          ..write('montantHt: $montantHt, ')
          ..write('montantTva: $montantTva, ')
          ..write('montantTtc: $montantTtc, ')
          ..write('currencyId: $currencyId, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('litreCarburant: $litreCarburant, ')
          ..write('odometreCarburant: $odometreCarburant, ')
          ..write('observations: $observations, ')
          ..write('synchronisee: $synchronisee, ')
          ..write('photoPath: $photoPath, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    vehicleId,
    typeDepense,
    dateDepense,
    montantHt,
    montantTva,
    montantTtc,
    currencyId,
    description,
    status,
    createdAt,
    updatedAt,
    litreCarburant,
    odometreCarburant,
    observations,
    synchronisee,
    photoPath,
    active,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepenseData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.voyageId == this.voyageId &&
          other.vehicleId == this.vehicleId &&
          other.typeDepense == this.typeDepense &&
          other.dateDepense == this.dateDepense &&
          other.montantHt == this.montantHt &&
          other.montantTva == this.montantTva &&
          other.montantTtc == this.montantTtc &&
          other.currencyId == this.currencyId &&
          other.description == this.description &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.litreCarburant == this.litreCarburant &&
          other.odometreCarburant == this.odometreCarburant &&
          other.observations == this.observations &&
          other.synchronisee == this.synchronisee &&
          other.photoPath == this.photoPath &&
          other.active == this.active);
}

class DepensesCompanion extends UpdateCompanion<DepenseData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<int?> voyageId;
  final Value<int?> vehicleId;
  final Value<String> typeDepense;
  final Value<DateTime> dateDepense;
  final Value<double> montantHt;
  final Value<double?> montantTva;
  final Value<double?> montantTtc;
  final Value<int?> currencyId;
  final Value<String> description;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<double?> litreCarburant;
  final Value<int?> odometreCarburant;
  final Value<String?> observations;
  final Value<bool> synchronisee;
  final Value<String?> photoPath;
  final Value<bool> active;
  const DepensesCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.typeDepense = const Value.absent(),
    this.dateDepense = const Value.absent(),
    this.montantHt = const Value.absent(),
    this.montantTva = const Value.absent(),
    this.montantTtc = const Value.absent(),
    this.currencyId = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.litreCarburant = const Value.absent(),
    this.odometreCarburant = const Value.absent(),
    this.observations = const Value.absent(),
    this.synchronisee = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.active = const Value.absent(),
  });
  DepensesCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    required String typeDepense,
    required DateTime dateDepense,
    required double montantHt,
    this.montantTva = const Value.absent(),
    this.montantTtc = const Value.absent(),
    this.currencyId = const Value.absent(),
    required String description,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.litreCarburant = const Value.absent(),
    this.odometreCarburant = const Value.absent(),
    this.observations = const Value.absent(),
    this.synchronisee = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.active = const Value.absent(),
  }) : typeDepense = Value(typeDepense),
       dateDepense = Value(dateDepense),
       montantHt = Value(montantHt),
       description = Value(description),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DepenseData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<int>? voyageId,
    Expression<int>? vehicleId,
    Expression<String>? typeDepense,
    Expression<DateTime>? dateDepense,
    Expression<double>? montantHt,
    Expression<double>? montantTva,
    Expression<double>? montantTtc,
    Expression<int>? currencyId,
    Expression<String>? description,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<double>? litreCarburant,
    Expression<int>? odometreCarburant,
    Expression<String>? observations,
    Expression<bool>? synchronisee,
    Expression<String>? photoPath,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (voyageId != null) 'voyage_id': voyageId,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (typeDepense != null) 'type_depense': typeDepense,
      if (dateDepense != null) 'date_depense': dateDepense,
      if (montantHt != null) 'montant_ht': montantHt,
      if (montantTva != null) 'montant_tva': montantTva,
      if (montantTtc != null) 'montant_ttc': montantTtc,
      if (currencyId != null) 'currency_id': currencyId,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (litreCarburant != null) 'litre_carburant': litreCarburant,
      if (odometreCarburant != null) 'odometre_carburant': odometreCarburant,
      if (observations != null) 'observations': observations,
      if (synchronisee != null) 'synchronisee': synchronisee,
      if (photoPath != null) 'photo_path': photoPath,
      if (active != null) 'active': active,
    });
  }

  DepensesCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<int?>? voyageId,
    Value<int?>? vehicleId,
    Value<String>? typeDepense,
    Value<DateTime>? dateDepense,
    Value<double>? montantHt,
    Value<double?>? montantTva,
    Value<double?>? montantTtc,
    Value<int?>? currencyId,
    Value<String>? description,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<double?>? litreCarburant,
    Value<int?>? odometreCarburant,
    Value<String?>? observations,
    Value<bool>? synchronisee,
    Value<String?>? photoPath,
    Value<bool>? active,
  }) {
    return DepensesCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      vehicleId: vehicleId ?? this.vehicleId,
      typeDepense: typeDepense ?? this.typeDepense,
      dateDepense: dateDepense ?? this.dateDepense,
      montantHt: montantHt ?? this.montantHt,
      montantTva: montantTva ?? this.montantTva,
      montantTtc: montantTtc ?? this.montantTtc,
      currencyId: currencyId ?? this.currencyId,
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (typeDepense.present) {
      map['type_depense'] = Variable<String>(typeDepense.value);
    }
    if (dateDepense.present) {
      map['date_depense'] = Variable<DateTime>(dateDepense.value);
    }
    if (montantHt.present) {
      map['montant_ht'] = Variable<double>(montantHt.value);
    }
    if (montantTva.present) {
      map['montant_tva'] = Variable<double>(montantTva.value);
    }
    if (montantTtc.present) {
      map['montant_ttc'] = Variable<double>(montantTtc.value);
    }
    if (currencyId.present) {
      map['currency_id'] = Variable<int>(currencyId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (litreCarburant.present) {
      map['litre_carburant'] = Variable<double>(litreCarburant.value);
    }
    if (odometreCarburant.present) {
      map['odometre_carburant'] = Variable<int>(odometreCarburant.value);
    }
    if (observations.present) {
      map['observations'] = Variable<String>(observations.value);
    }
    if (synchronisee.present) {
      map['synchronisee'] = Variable<bool>(synchronisee.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepensesCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('typeDepense: $typeDepense, ')
          ..write('dateDepense: $dateDepense, ')
          ..write('montantHt: $montantHt, ')
          ..write('montantTva: $montantTva, ')
          ..write('montantTtc: $montantTtc, ')
          ..write('currencyId: $currencyId, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('litreCarburant: $litreCarburant, ')
          ..write('odometreCarburant: $odometreCarburant, ')
          ..write('observations: $observations, ')
          ..write('synchronisee: $synchronisee, ')
          ..write('photoPath: $photoPath, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $GpsPositionsTable extends GpsPositions
    with TableInfo<$GpsPositionsTable, GpsPositionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GpsPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altitudeMeta = const VerificationMeta(
    'altitude',
  );
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
    'altitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _precisionMeta = const VerificationMeta(
    'precision',
  );
  @override
  late final GeneratedColumn<double> precision = GeneratedColumn<double>(
    'precision',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vitesseMeta = const VerificationMeta(
    'vitesse',
  );
  @override
  late final GeneratedColumn<double> vitesse = GeneratedColumn<double>(
    'vitesse',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adresseMeta = const VerificationMeta(
    'adresse',
  );
  @override
  late final GeneratedColumn<String> adresse = GeneratedColumn<String>(
    'adresse',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synchroniseeMeta = const VerificationMeta(
    'synchronisee',
  );
  @override
  late final GeneratedColumn<bool> synchronisee = GeneratedColumn<bool>(
    'synchronisee',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronisee" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _commentaireMeta = const VerificationMeta(
    'commentaire',
  );
  @override
  late final GeneratedColumn<String> commentaire = GeneratedColumn<String>(
    'commentaire',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voyageId,
    latitude,
    longitude,
    timestamp,
    altitude,
    precision,
    vitesse,
    adresse,
    synchronisee,
    commentaire,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gps_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GpsPositionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voyageIdMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('altitude')) {
      context.handle(
        _altitudeMeta,
        altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta),
      );
    }
    if (data.containsKey('precision')) {
      context.handle(
        _precisionMeta,
        precision.isAcceptableOrUnknown(data['precision']!, _precisionMeta),
      );
    }
    if (data.containsKey('vitesse')) {
      context.handle(
        _vitesseMeta,
        vitesse.isAcceptableOrUnknown(data['vitesse']!, _vitesseMeta),
      );
    }
    if (data.containsKey('adresse')) {
      context.handle(
        _adresseMeta,
        adresse.isAcceptableOrUnknown(data['adresse']!, _adresseMeta),
      );
    }
    if (data.containsKey('synchronisee')) {
      context.handle(
        _synchroniseeMeta,
        synchronisee.isAcceptableOrUnknown(
          data['synchronisee']!,
          _synchroniseeMeta,
        ),
      );
    }
    if (data.containsKey('commentaire')) {
      context.handle(
        _commentaireMeta,
        commentaire.isAcceptableOrUnknown(
          data['commentaire']!,
          _commentaireMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GpsPositionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GpsPositionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      altitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude'],
      ),
      precision: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precision'],
      ),
      vitesse: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vitesse'],
      ),
      adresse: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adresse'],
      ),
      synchronisee: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronisee'],
      )!,
      commentaire: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commentaire'],
      ),
    );
  }

  @override
  $GpsPositionsTable createAlias(String alias) {
    return $GpsPositionsTable(attachedDatabase, alias);
  }
}

class GpsPositionData extends DataClass implements Insertable<GpsPositionData> {
  final int id;
  final int voyageId;
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double? altitude;
  final double? precision;
  final double? vitesse;
  final String? adresse;
  final bool synchronisee;
  final String? commentaire;
  const GpsPositionData({
    required this.id,
    required this.voyageId,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.altitude,
    this.precision,
    this.vitesse,
    this.adresse,
    required this.synchronisee,
    this.commentaire,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['voyage_id'] = Variable<int>(voyageId);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || altitude != null) {
      map['altitude'] = Variable<double>(altitude);
    }
    if (!nullToAbsent || precision != null) {
      map['precision'] = Variable<double>(precision);
    }
    if (!nullToAbsent || vitesse != null) {
      map['vitesse'] = Variable<double>(vitesse);
    }
    if (!nullToAbsent || adresse != null) {
      map['adresse'] = Variable<String>(adresse);
    }
    map['synchronisee'] = Variable<bool>(synchronisee);
    if (!nullToAbsent || commentaire != null) {
      map['commentaire'] = Variable<String>(commentaire);
    }
    return map;
  }

  GpsPositionsCompanion toCompanion(bool nullToAbsent) {
    return GpsPositionsCompanion(
      id: Value(id),
      voyageId: Value(voyageId),
      latitude: Value(latitude),
      longitude: Value(longitude),
      timestamp: Value(timestamp),
      altitude: altitude == null && nullToAbsent
          ? const Value.absent()
          : Value(altitude),
      precision: precision == null && nullToAbsent
          ? const Value.absent()
          : Value(precision),
      vitesse: vitesse == null && nullToAbsent
          ? const Value.absent()
          : Value(vitesse),
      adresse: adresse == null && nullToAbsent
          ? const Value.absent()
          : Value(adresse),
      synchronisee: Value(synchronisee),
      commentaire: commentaire == null && nullToAbsent
          ? const Value.absent()
          : Value(commentaire),
    );
  }

  factory GpsPositionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GpsPositionData(
      id: serializer.fromJson<int>(json['id']),
      voyageId: serializer.fromJson<int>(json['voyageId']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      altitude: serializer.fromJson<double?>(json['altitude']),
      precision: serializer.fromJson<double?>(json['precision']),
      vitesse: serializer.fromJson<double?>(json['vitesse']),
      adresse: serializer.fromJson<String?>(json['adresse']),
      synchronisee: serializer.fromJson<bool>(json['synchronisee']),
      commentaire: serializer.fromJson<String?>(json['commentaire']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'voyageId': serializer.toJson<int>(voyageId),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'altitude': serializer.toJson<double?>(altitude),
      'precision': serializer.toJson<double?>(precision),
      'vitesse': serializer.toJson<double?>(vitesse),
      'adresse': serializer.toJson<String?>(adresse),
      'synchronisee': serializer.toJson<bool>(synchronisee),
      'commentaire': serializer.toJson<String?>(commentaire),
    };
  }

  GpsPositionData copyWith({
    int? id,
    int? voyageId,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
    Value<double?> altitude = const Value.absent(),
    Value<double?> precision = const Value.absent(),
    Value<double?> vitesse = const Value.absent(),
    Value<String?> adresse = const Value.absent(),
    bool? synchronisee,
    Value<String?> commentaire = const Value.absent(),
  }) => GpsPositionData(
    id: id ?? this.id,
    voyageId: voyageId ?? this.voyageId,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    timestamp: timestamp ?? this.timestamp,
    altitude: altitude.present ? altitude.value : this.altitude,
    precision: precision.present ? precision.value : this.precision,
    vitesse: vitesse.present ? vitesse.value : this.vitesse,
    adresse: adresse.present ? adresse.value : this.adresse,
    synchronisee: synchronisee ?? this.synchronisee,
    commentaire: commentaire.present ? commentaire.value : this.commentaire,
  );
  GpsPositionData copyWithCompanion(GpsPositionsCompanion data) {
    return GpsPositionData(
      id: data.id.present ? data.id.value : this.id,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      precision: data.precision.present ? data.precision.value : this.precision,
      vitesse: data.vitesse.present ? data.vitesse.value : this.vitesse,
      adresse: data.adresse.present ? data.adresse.value : this.adresse,
      synchronisee: data.synchronisee.present
          ? data.synchronisee.value
          : this.synchronisee,
      commentaire: data.commentaire.present
          ? data.commentaire.value
          : this.commentaire,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GpsPositionData(')
          ..write('id: $id, ')
          ..write('voyageId: $voyageId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('timestamp: $timestamp, ')
          ..write('altitude: $altitude, ')
          ..write('precision: $precision, ')
          ..write('vitesse: $vitesse, ')
          ..write('adresse: $adresse, ')
          ..write('synchronisee: $synchronisee, ')
          ..write('commentaire: $commentaire')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voyageId,
    latitude,
    longitude,
    timestamp,
    altitude,
    precision,
    vitesse,
    adresse,
    synchronisee,
    commentaire,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GpsPositionData &&
          other.id == this.id &&
          other.voyageId == this.voyageId &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.timestamp == this.timestamp &&
          other.altitude == this.altitude &&
          other.precision == this.precision &&
          other.vitesse == this.vitesse &&
          other.adresse == this.adresse &&
          other.synchronisee == this.synchronisee &&
          other.commentaire == this.commentaire);
}

class GpsPositionsCompanion extends UpdateCompanion<GpsPositionData> {
  final Value<int> id;
  final Value<int> voyageId;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<DateTime> timestamp;
  final Value<double?> altitude;
  final Value<double?> precision;
  final Value<double?> vitesse;
  final Value<String?> adresse;
  final Value<bool> synchronisee;
  final Value<String?> commentaire;
  const GpsPositionsCompanion({
    this.id = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.altitude = const Value.absent(),
    this.precision = const Value.absent(),
    this.vitesse = const Value.absent(),
    this.adresse = const Value.absent(),
    this.synchronisee = const Value.absent(),
    this.commentaire = const Value.absent(),
  });
  GpsPositionsCompanion.insert({
    this.id = const Value.absent(),
    required int voyageId,
    required double latitude,
    required double longitude,
    required DateTime timestamp,
    this.altitude = const Value.absent(),
    this.precision = const Value.absent(),
    this.vitesse = const Value.absent(),
    this.adresse = const Value.absent(),
    this.synchronisee = const Value.absent(),
    this.commentaire = const Value.absent(),
  }) : voyageId = Value(voyageId),
       latitude = Value(latitude),
       longitude = Value(longitude),
       timestamp = Value(timestamp);
  static Insertable<GpsPositionData> custom({
    Expression<int>? id,
    Expression<int>? voyageId,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<DateTime>? timestamp,
    Expression<double>? altitude,
    Expression<double>? precision,
    Expression<double>? vitesse,
    Expression<String>? adresse,
    Expression<bool>? synchronisee,
    Expression<String>? commentaire,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voyageId != null) 'voyage_id': voyageId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (timestamp != null) 'timestamp': timestamp,
      if (altitude != null) 'altitude': altitude,
      if (precision != null) 'precision': precision,
      if (vitesse != null) 'vitesse': vitesse,
      if (adresse != null) 'adresse': adresse,
      if (synchronisee != null) 'synchronisee': synchronisee,
      if (commentaire != null) 'commentaire': commentaire,
    });
  }

  GpsPositionsCompanion copyWith({
    Value<int>? id,
    Value<int>? voyageId,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<DateTime>? timestamp,
    Value<double?>? altitude,
    Value<double?>? precision,
    Value<double?>? vitesse,
    Value<String?>? adresse,
    Value<bool>? synchronisee,
    Value<String?>? commentaire,
  }) {
    return GpsPositionsCompanion(
      id: id ?? this.id,
      voyageId: voyageId ?? this.voyageId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
      altitude: altitude ?? this.altitude,
      precision: precision ?? this.precision,
      vitesse: vitesse ?? this.vitesse,
      adresse: adresse ?? this.adresse,
      synchronisee: synchronisee ?? this.synchronisee,
      commentaire: commentaire ?? this.commentaire,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (precision.present) {
      map['precision'] = Variable<double>(precision.value);
    }
    if (vitesse.present) {
      map['vitesse'] = Variable<double>(vitesse.value);
    }
    if (adresse.present) {
      map['adresse'] = Variable<String>(adresse.value);
    }
    if (synchronisee.present) {
      map['synchronisee'] = Variable<bool>(synchronisee.value);
    }
    if (commentaire.present) {
      map['commentaire'] = Variable<String>(commentaire.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GpsPositionsCompanion(')
          ..write('id: $id, ')
          ..write('voyageId: $voyageId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('timestamp: $timestamp, ')
          ..write('altitude: $altitude, ')
          ..write('precision: $precision, ')
          ..write('vitesse: $vitesse, ')
          ..write('adresse: $adresse, ')
          ..write('synchronisee: $synchronisee, ')
          ..write('commentaire: $commentaire')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages
    with TableInfo<$MessagesTable, MessageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expediteurIdMeta = const VerificationMeta(
    'expediteurId',
  );
  @override
  late final GeneratedColumn<int> expediteurId = GeneratedColumn<int>(
    'expediteur_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expediteurNomMeta = const VerificationMeta(
    'expediteurNom',
  );
  @override
  late final GeneratedColumn<String> expediteurNom = GeneratedColumn<String>(
    'expediteur_nom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contenuMeta = const VerificationMeta(
    'contenu',
  );
  @override
  late final GeneratedColumn<String> contenu = GeneratedColumn<String>(
    'contenu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _luMeta = const VerificationMeta('lu');
  @override
  late final GeneratedColumn<bool> lu = GeneratedColumn<bool>(
    'lu',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("lu" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pieceJointeMeta = const VerificationMeta(
    'pieceJointe',
  );
  @override
  late final GeneratedColumn<String> pieceJointe = GeneratedColumn<String>(
    'piece_jointe',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estUrgentMeta = const VerificationMeta(
    'estUrgent',
  );
  @override
  late final GeneratedColumn<bool> estUrgent = GeneratedColumn<bool>(
    'est_urgent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("est_urgent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reponseAMeta = const VerificationMeta(
    'reponseA',
  );
  @override
  late final GeneratedColumn<String> reponseA = GeneratedColumn<String>(
    'reponse_a',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voyageId,
    expediteurId,
    expediteurNom,
    contenu,
    timestamp,
    type,
    lu,
    synchronise,
    pieceJointe,
    estUrgent,
    reponseA,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voyageIdMeta);
    }
    if (data.containsKey('expediteur_id')) {
      context.handle(
        _expediteurIdMeta,
        expediteurId.isAcceptableOrUnknown(
          data['expediteur_id']!,
          _expediteurIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expediteurIdMeta);
    }
    if (data.containsKey('expediteur_nom')) {
      context.handle(
        _expediteurNomMeta,
        expediteurNom.isAcceptableOrUnknown(
          data['expediteur_nom']!,
          _expediteurNomMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expediteurNomMeta);
    }
    if (data.containsKey('contenu')) {
      context.handle(
        _contenuMeta,
        contenu.isAcceptableOrUnknown(data['contenu']!, _contenuMeta),
      );
    } else if (isInserting) {
      context.missing(_contenuMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('lu')) {
      context.handle(_luMeta, lu.isAcceptableOrUnknown(data['lu']!, _luMeta));
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('piece_jointe')) {
      context.handle(
        _pieceJointeMeta,
        pieceJointe.isAcceptableOrUnknown(
          data['piece_jointe']!,
          _pieceJointeMeta,
        ),
      );
    }
    if (data.containsKey('est_urgent')) {
      context.handle(
        _estUrgentMeta,
        estUrgent.isAcceptableOrUnknown(data['est_urgent']!, _estUrgentMeta),
      );
    }
    if (data.containsKey('reponse_a')) {
      context.handle(
        _reponseAMeta,
        reponseA.isAcceptableOrUnknown(data['reponse_a']!, _reponseAMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      )!,
      expediteurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expediteur_id'],
      )!,
      expediteurNom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expediteur_nom'],
      )!,
      contenu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contenu'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      lu: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}lu'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      pieceJointe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piece_jointe'],
      ),
      estUrgent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}est_urgent'],
      )!,
      reponseA: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reponse_a'],
      ),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }
}

class MessageData extends DataClass implements Insertable<MessageData> {
  final int id;
  final int voyageId;
  final int expediteurId;
  final String expediteurNom;
  final String contenu;
  final DateTime timestamp;
  final String type;
  final bool lu;
  final bool synchronise;
  final String? pieceJointe;
  final bool estUrgent;
  final String? reponseA;
  const MessageData({
    required this.id,
    required this.voyageId,
    required this.expediteurId,
    required this.expediteurNom,
    required this.contenu,
    required this.timestamp,
    required this.type,
    required this.lu,
    required this.synchronise,
    this.pieceJointe,
    required this.estUrgent,
    this.reponseA,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['voyage_id'] = Variable<int>(voyageId);
    map['expediteur_id'] = Variable<int>(expediteurId);
    map['expediteur_nom'] = Variable<String>(expediteurNom);
    map['contenu'] = Variable<String>(contenu);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['type'] = Variable<String>(type);
    map['lu'] = Variable<bool>(lu);
    map['synchronise'] = Variable<bool>(synchronise);
    if (!nullToAbsent || pieceJointe != null) {
      map['piece_jointe'] = Variable<String>(pieceJointe);
    }
    map['est_urgent'] = Variable<bool>(estUrgent);
    if (!nullToAbsent || reponseA != null) {
      map['reponse_a'] = Variable<String>(reponseA);
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      voyageId: Value(voyageId),
      expediteurId: Value(expediteurId),
      expediteurNom: Value(expediteurNom),
      contenu: Value(contenu),
      timestamp: Value(timestamp),
      type: Value(type),
      lu: Value(lu),
      synchronise: Value(synchronise),
      pieceJointe: pieceJointe == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceJointe),
      estUrgent: Value(estUrgent),
      reponseA: reponseA == null && nullToAbsent
          ? const Value.absent()
          : Value(reponseA),
    );
  }

  factory MessageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageData(
      id: serializer.fromJson<int>(json['id']),
      voyageId: serializer.fromJson<int>(json['voyageId']),
      expediteurId: serializer.fromJson<int>(json['expediteurId']),
      expediteurNom: serializer.fromJson<String>(json['expediteurNom']),
      contenu: serializer.fromJson<String>(json['contenu']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      type: serializer.fromJson<String>(json['type']),
      lu: serializer.fromJson<bool>(json['lu']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      pieceJointe: serializer.fromJson<String?>(json['pieceJointe']),
      estUrgent: serializer.fromJson<bool>(json['estUrgent']),
      reponseA: serializer.fromJson<String?>(json['reponseA']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'voyageId': serializer.toJson<int>(voyageId),
      'expediteurId': serializer.toJson<int>(expediteurId),
      'expediteurNom': serializer.toJson<String>(expediteurNom),
      'contenu': serializer.toJson<String>(contenu),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'type': serializer.toJson<String>(type),
      'lu': serializer.toJson<bool>(lu),
      'synchronise': serializer.toJson<bool>(synchronise),
      'pieceJointe': serializer.toJson<String?>(pieceJointe),
      'estUrgent': serializer.toJson<bool>(estUrgent),
      'reponseA': serializer.toJson<String?>(reponseA),
    };
  }

  MessageData copyWith({
    int? id,
    int? voyageId,
    int? expediteurId,
    String? expediteurNom,
    String? contenu,
    DateTime? timestamp,
    String? type,
    bool? lu,
    bool? synchronise,
    Value<String?> pieceJointe = const Value.absent(),
    bool? estUrgent,
    Value<String?> reponseA = const Value.absent(),
  }) => MessageData(
    id: id ?? this.id,
    voyageId: voyageId ?? this.voyageId,
    expediteurId: expediteurId ?? this.expediteurId,
    expediteurNom: expediteurNom ?? this.expediteurNom,
    contenu: contenu ?? this.contenu,
    timestamp: timestamp ?? this.timestamp,
    type: type ?? this.type,
    lu: lu ?? this.lu,
    synchronise: synchronise ?? this.synchronise,
    pieceJointe: pieceJointe.present ? pieceJointe.value : this.pieceJointe,
    estUrgent: estUrgent ?? this.estUrgent,
    reponseA: reponseA.present ? reponseA.value : this.reponseA,
  );
  MessageData copyWithCompanion(MessagesCompanion data) {
    return MessageData(
      id: data.id.present ? data.id.value : this.id,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      expediteurId: data.expediteurId.present
          ? data.expediteurId.value
          : this.expediteurId,
      expediteurNom: data.expediteurNom.present
          ? data.expediteurNom.value
          : this.expediteurNom,
      contenu: data.contenu.present ? data.contenu.value : this.contenu,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      type: data.type.present ? data.type.value : this.type,
      lu: data.lu.present ? data.lu.value : this.lu,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      pieceJointe: data.pieceJointe.present
          ? data.pieceJointe.value
          : this.pieceJointe,
      estUrgent: data.estUrgent.present ? data.estUrgent.value : this.estUrgent,
      reponseA: data.reponseA.present ? data.reponseA.value : this.reponseA,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageData(')
          ..write('id: $id, ')
          ..write('voyageId: $voyageId, ')
          ..write('expediteurId: $expediteurId, ')
          ..write('expediteurNom: $expediteurNom, ')
          ..write('contenu: $contenu, ')
          ..write('timestamp: $timestamp, ')
          ..write('type: $type, ')
          ..write('lu: $lu, ')
          ..write('synchronise: $synchronise, ')
          ..write('pieceJointe: $pieceJointe, ')
          ..write('estUrgent: $estUrgent, ')
          ..write('reponseA: $reponseA')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voyageId,
    expediteurId,
    expediteurNom,
    contenu,
    timestamp,
    type,
    lu,
    synchronise,
    pieceJointe,
    estUrgent,
    reponseA,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageData &&
          other.id == this.id &&
          other.voyageId == this.voyageId &&
          other.expediteurId == this.expediteurId &&
          other.expediteurNom == this.expediteurNom &&
          other.contenu == this.contenu &&
          other.timestamp == this.timestamp &&
          other.type == this.type &&
          other.lu == this.lu &&
          other.synchronise == this.synchronise &&
          other.pieceJointe == this.pieceJointe &&
          other.estUrgent == this.estUrgent &&
          other.reponseA == this.reponseA);
}

class MessagesCompanion extends UpdateCompanion<MessageData> {
  final Value<int> id;
  final Value<int> voyageId;
  final Value<int> expediteurId;
  final Value<String> expediteurNom;
  final Value<String> contenu;
  final Value<DateTime> timestamp;
  final Value<String> type;
  final Value<bool> lu;
  final Value<bool> synchronise;
  final Value<String?> pieceJointe;
  final Value<bool> estUrgent;
  final Value<String?> reponseA;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.expediteurId = const Value.absent(),
    this.expediteurNom = const Value.absent(),
    this.contenu = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.type = const Value.absent(),
    this.lu = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.pieceJointe = const Value.absent(),
    this.estUrgent = const Value.absent(),
    this.reponseA = const Value.absent(),
  });
  MessagesCompanion.insert({
    this.id = const Value.absent(),
    required int voyageId,
    required int expediteurId,
    required String expediteurNom,
    required String contenu,
    required DateTime timestamp,
    required String type,
    this.lu = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.pieceJointe = const Value.absent(),
    this.estUrgent = const Value.absent(),
    this.reponseA = const Value.absent(),
  }) : voyageId = Value(voyageId),
       expediteurId = Value(expediteurId),
       expediteurNom = Value(expediteurNom),
       contenu = Value(contenu),
       timestamp = Value(timestamp),
       type = Value(type);
  static Insertable<MessageData> custom({
    Expression<int>? id,
    Expression<int>? voyageId,
    Expression<int>? expediteurId,
    Expression<String>? expediteurNom,
    Expression<String>? contenu,
    Expression<DateTime>? timestamp,
    Expression<String>? type,
    Expression<bool>? lu,
    Expression<bool>? synchronise,
    Expression<String>? pieceJointe,
    Expression<bool>? estUrgent,
    Expression<String>? reponseA,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voyageId != null) 'voyage_id': voyageId,
      if (expediteurId != null) 'expediteur_id': expediteurId,
      if (expediteurNom != null) 'expediteur_nom': expediteurNom,
      if (contenu != null) 'contenu': contenu,
      if (timestamp != null) 'timestamp': timestamp,
      if (type != null) 'type': type,
      if (lu != null) 'lu': lu,
      if (synchronise != null) 'synchronise': synchronise,
      if (pieceJointe != null) 'piece_jointe': pieceJointe,
      if (estUrgent != null) 'est_urgent': estUrgent,
      if (reponseA != null) 'reponse_a': reponseA,
    });
  }

  MessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? voyageId,
    Value<int>? expediteurId,
    Value<String>? expediteurNom,
    Value<String>? contenu,
    Value<DateTime>? timestamp,
    Value<String>? type,
    Value<bool>? lu,
    Value<bool>? synchronise,
    Value<String?>? pieceJointe,
    Value<bool>? estUrgent,
    Value<String?>? reponseA,
  }) {
    return MessagesCompanion(
      id: id ?? this.id,
      voyageId: voyageId ?? this.voyageId,
      expediteurId: expediteurId ?? this.expediteurId,
      expediteurNom: expediteurNom ?? this.expediteurNom,
      contenu: contenu ?? this.contenu,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      lu: lu ?? this.lu,
      synchronise: synchronise ?? this.synchronise,
      pieceJointe: pieceJointe ?? this.pieceJointe,
      estUrgent: estUrgent ?? this.estUrgent,
      reponseA: reponseA ?? this.reponseA,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (expediteurId.present) {
      map['expediteur_id'] = Variable<int>(expediteurId.value);
    }
    if (expediteurNom.present) {
      map['expediteur_nom'] = Variable<String>(expediteurNom.value);
    }
    if (contenu.present) {
      map['contenu'] = Variable<String>(contenu.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (lu.present) {
      map['lu'] = Variable<bool>(lu.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (pieceJointe.present) {
      map['piece_jointe'] = Variable<String>(pieceJointe.value);
    }
    if (estUrgent.present) {
      map['est_urgent'] = Variable<bool>(estUrgent.value);
    }
    if (reponseA.present) {
      map['reponse_a'] = Variable<String>(reponseA.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('voyageId: $voyageId, ')
          ..write('expediteurId: $expediteurId, ')
          ..write('expediteurNom: $expediteurNom, ')
          ..write('contenu: $contenu, ')
          ..write('timestamp: $timestamp, ')
          ..write('type: $type, ')
          ..write('lu: $lu, ')
          ..write('synchronise: $synchronise, ')
          ..write('pieceJointe: $pieceJointe, ')
          ..write('estUrgent: $estUrgent, ')
          ..write('reponseA: $reponseA')
          ..write(')'))
        .toString();
  }
}

class $PlanningsTable extends Plannings
    with TableInfo<$PlanningsTable, PlanningData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanningsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateDebutMeta = const VerificationMeta(
    'dateDebut',
  );
  @override
  late final GeneratedColumn<DateTime> dateDebut = GeneratedColumn<DateTime>(
    'date_debut',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateFinMeta = const VerificationMeta(
    'dateFin',
  );
  @override
  late final GeneratedColumn<DateTime> dateFin = GeneratedColumn<DateTime>(
    'date_fin',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dureeHeuresMeta = const VerificationMeta(
    'dureeHeures',
  );
  @override
  late final GeneratedColumn<double> dureeHeures = GeneratedColumn<double>(
    'duree_heures',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chauffeurIdMeta = const VerificationMeta(
    'chauffeurId',
  );
  @override
  late final GeneratedColumn<int> chauffeurId = GeneratedColumn<int>(
    'chauffeur_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cargaisonIdMeta = const VerificationMeta(
    'cargaisonId',
  );
  @override
  late final GeneratedColumn<int> cargaisonId = GeneratedColumn<int>(
    'cargaison_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activiteTypeMeta = const VerificationMeta(
    'activiteType',
  );
  @override
  late final GeneratedColumn<String> activiteType = GeneratedColumn<String>(
    'activite_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _motifMeta = const VerificationMeta('motif');
  @override
  late final GeneratedColumn<String> motif = GeneratedColumn<String>(
    'motif',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planningPriorityMeta = const VerificationMeta(
    'planningPriority',
  );
  @override
  late final GeneratedColumn<String> planningPriority = GeneratedColumn<String>(
    'planning_priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesPlanificationMeta =
      const VerificationMeta('notesPlanification');
  @override
  late final GeneratedColumn<String> notesPlanification =
      GeneratedColumn<String>(
        'notes_planification',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _slaDelaiAffectationMeta =
      const VerificationMeta('slaDelaiAffectation');
  @override
  late final GeneratedColumn<double> slaDelaiAffectation =
      GeneratedColumn<double>(
        'sla_delai_affectation',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    status,
    dateDebut,
    dateFin,
    dureeHeures,
    vehicleId,
    chauffeurId,
    cargaisonId,
    voyageId,
    activiteType,
    motif,
    notes,
    planningPriority,
    notesPlanification,
    slaDelaiAffectation,
    createdAt,
    updatedAt,
    synchronise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plannings';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanningData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('date_debut')) {
      context.handle(
        _dateDebutMeta,
        dateDebut.isAcceptableOrUnknown(data['date_debut']!, _dateDebutMeta),
      );
    } else if (isInserting) {
      context.missing(_dateDebutMeta);
    }
    if (data.containsKey('date_fin')) {
      context.handle(
        _dateFinMeta,
        dateFin.isAcceptableOrUnknown(data['date_fin']!, _dateFinMeta),
      );
    } else if (isInserting) {
      context.missing(_dateFinMeta);
    }
    if (data.containsKey('duree_heures')) {
      context.handle(
        _dureeHeuresMeta,
        dureeHeures.isAcceptableOrUnknown(
          data['duree_heures']!,
          _dureeHeuresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dureeHeuresMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('chauffeur_id')) {
      context.handle(
        _chauffeurIdMeta,
        chauffeurId.isAcceptableOrUnknown(
          data['chauffeur_id']!,
          _chauffeurIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chauffeurIdMeta);
    }
    if (data.containsKey('cargaison_id')) {
      context.handle(
        _cargaisonIdMeta,
        cargaisonId.isAcceptableOrUnknown(
          data['cargaison_id']!,
          _cargaisonIdMeta,
        ),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    }
    if (data.containsKey('activite_type')) {
      context.handle(
        _activiteTypeMeta,
        activiteType.isAcceptableOrUnknown(
          data['activite_type']!,
          _activiteTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activiteTypeMeta);
    }
    if (data.containsKey('motif')) {
      context.handle(
        _motifMeta,
        motif.isAcceptableOrUnknown(data['motif']!, _motifMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('planning_priority')) {
      context.handle(
        _planningPriorityMeta,
        planningPriority.isAcceptableOrUnknown(
          data['planning_priority']!,
          _planningPriorityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_planningPriorityMeta);
    }
    if (data.containsKey('notes_planification')) {
      context.handle(
        _notesPlanificationMeta,
        notesPlanification.isAcceptableOrUnknown(
          data['notes_planification']!,
          _notesPlanificationMeta,
        ),
      );
    }
    if (data.containsKey('sla_delai_affectation')) {
      context.handle(
        _slaDelaiAffectationMeta,
        slaDelaiAffectation.isAcceptableOrUnknown(
          data['sla_delai_affectation']!,
          _slaDelaiAffectationMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanningData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanningData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      dateDebut: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_debut'],
      )!,
      dateFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_fin'],
      )!,
      dureeHeures: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duree_heures'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      )!,
      chauffeurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chauffeur_id'],
      )!,
      cargaisonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cargaison_id'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      ),
      activiteType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activite_type'],
      )!,
      motif: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motif'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      planningPriority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planning_priority'],
      )!,
      notesPlanification: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes_planification'],
      ),
      slaDelaiAffectation: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sla_delai_affectation'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
    );
  }

  @override
  $PlanningsTable createAlias(String alias) {
    return $PlanningsTable(attachedDatabase, alias);
  }
}

class PlanningData extends DataClass implements Insertable<PlanningData> {
  final int id;
  final String name;
  final String status;
  final DateTime dateDebut;
  final DateTime dateFin;
  final double dureeHeures;
  final int vehicleId;
  final int chauffeurId;
  final int? cargaisonId;
  final int? voyageId;
  final String activiteType;
  final String? motif;
  final String? notes;
  final String planningPriority;
  final String? notesPlanification;
  final double? slaDelaiAffectation;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool synchronise;
  const PlanningData({
    required this.id,
    required this.name,
    required this.status,
    required this.dateDebut,
    required this.dateFin,
    required this.dureeHeures,
    required this.vehicleId,
    required this.chauffeurId,
    this.cargaisonId,
    this.voyageId,
    required this.activiteType,
    this.motif,
    this.notes,
    required this.planningPriority,
    this.notesPlanification,
    this.slaDelaiAffectation,
    required this.createdAt,
    required this.updatedAt,
    required this.synchronise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['status'] = Variable<String>(status);
    map['date_debut'] = Variable<DateTime>(dateDebut);
    map['date_fin'] = Variable<DateTime>(dateFin);
    map['duree_heures'] = Variable<double>(dureeHeures);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['chauffeur_id'] = Variable<int>(chauffeurId);
    if (!nullToAbsent || cargaisonId != null) {
      map['cargaison_id'] = Variable<int>(cargaisonId);
    }
    if (!nullToAbsent || voyageId != null) {
      map['voyage_id'] = Variable<int>(voyageId);
    }
    map['activite_type'] = Variable<String>(activiteType);
    if (!nullToAbsent || motif != null) {
      map['motif'] = Variable<String>(motif);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['planning_priority'] = Variable<String>(planningPriority);
    if (!nullToAbsent || notesPlanification != null) {
      map['notes_planification'] = Variable<String>(notesPlanification);
    }
    if (!nullToAbsent || slaDelaiAffectation != null) {
      map['sla_delai_affectation'] = Variable<double>(slaDelaiAffectation);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['synchronise'] = Variable<bool>(synchronise);
    return map;
  }

  PlanningsCompanion toCompanion(bool nullToAbsent) {
    return PlanningsCompanion(
      id: Value(id),
      name: Value(name),
      status: Value(status),
      dateDebut: Value(dateDebut),
      dateFin: Value(dateFin),
      dureeHeures: Value(dureeHeures),
      vehicleId: Value(vehicleId),
      chauffeurId: Value(chauffeurId),
      cargaisonId: cargaisonId == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaisonId),
      voyageId: voyageId == null && nullToAbsent
          ? const Value.absent()
          : Value(voyageId),
      activiteType: Value(activiteType),
      motif: motif == null && nullToAbsent
          ? const Value.absent()
          : Value(motif),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      planningPriority: Value(planningPriority),
      notesPlanification: notesPlanification == null && nullToAbsent
          ? const Value.absent()
          : Value(notesPlanification),
      slaDelaiAffectation: slaDelaiAffectation == null && nullToAbsent
          ? const Value.absent()
          : Value(slaDelaiAffectation),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      synchronise: Value(synchronise),
    );
  }

  factory PlanningData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanningData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      status: serializer.fromJson<String>(json['status']),
      dateDebut: serializer.fromJson<DateTime>(json['dateDebut']),
      dateFin: serializer.fromJson<DateTime>(json['dateFin']),
      dureeHeures: serializer.fromJson<double>(json['dureeHeures']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      chauffeurId: serializer.fromJson<int>(json['chauffeurId']),
      cargaisonId: serializer.fromJson<int?>(json['cargaisonId']),
      voyageId: serializer.fromJson<int?>(json['voyageId']),
      activiteType: serializer.fromJson<String>(json['activiteType']),
      motif: serializer.fromJson<String?>(json['motif']),
      notes: serializer.fromJson<String?>(json['notes']),
      planningPriority: serializer.fromJson<String>(json['planningPriority']),
      notesPlanification: serializer.fromJson<String?>(
        json['notesPlanification'],
      ),
      slaDelaiAffectation: serializer.fromJson<double?>(
        json['slaDelaiAffectation'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'status': serializer.toJson<String>(status),
      'dateDebut': serializer.toJson<DateTime>(dateDebut),
      'dateFin': serializer.toJson<DateTime>(dateFin),
      'dureeHeures': serializer.toJson<double>(dureeHeures),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'chauffeurId': serializer.toJson<int>(chauffeurId),
      'cargaisonId': serializer.toJson<int?>(cargaisonId),
      'voyageId': serializer.toJson<int?>(voyageId),
      'activiteType': serializer.toJson<String>(activiteType),
      'motif': serializer.toJson<String?>(motif),
      'notes': serializer.toJson<String?>(notes),
      'planningPriority': serializer.toJson<String>(planningPriority),
      'notesPlanification': serializer.toJson<String?>(notesPlanification),
      'slaDelaiAffectation': serializer.toJson<double?>(slaDelaiAffectation),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'synchronise': serializer.toJson<bool>(synchronise),
    };
  }

  PlanningData copyWith({
    int? id,
    String? name,
    String? status,
    DateTime? dateDebut,
    DateTime? dateFin,
    double? dureeHeures,
    int? vehicleId,
    int? chauffeurId,
    Value<int?> cargaisonId = const Value.absent(),
    Value<int?> voyageId = const Value.absent(),
    String? activiteType,
    Value<String?> motif = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? planningPriority,
    Value<String?> notesPlanification = const Value.absent(),
    Value<double?> slaDelaiAffectation = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? synchronise,
  }) => PlanningData(
    id: id ?? this.id,
    name: name ?? this.name,
    status: status ?? this.status,
    dateDebut: dateDebut ?? this.dateDebut,
    dateFin: dateFin ?? this.dateFin,
    dureeHeures: dureeHeures ?? this.dureeHeures,
    vehicleId: vehicleId ?? this.vehicleId,
    chauffeurId: chauffeurId ?? this.chauffeurId,
    cargaisonId: cargaisonId.present ? cargaisonId.value : this.cargaisonId,
    voyageId: voyageId.present ? voyageId.value : this.voyageId,
    activiteType: activiteType ?? this.activiteType,
    motif: motif.present ? motif.value : this.motif,
    notes: notes.present ? notes.value : this.notes,
    planningPriority: planningPriority ?? this.planningPriority,
    notesPlanification: notesPlanification.present
        ? notesPlanification.value
        : this.notesPlanification,
    slaDelaiAffectation: slaDelaiAffectation.present
        ? slaDelaiAffectation.value
        : this.slaDelaiAffectation,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    synchronise: synchronise ?? this.synchronise,
  );
  PlanningData copyWithCompanion(PlanningsCompanion data) {
    return PlanningData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      status: data.status.present ? data.status.value : this.status,
      dateDebut: data.dateDebut.present ? data.dateDebut.value : this.dateDebut,
      dateFin: data.dateFin.present ? data.dateFin.value : this.dateFin,
      dureeHeures: data.dureeHeures.present
          ? data.dureeHeures.value
          : this.dureeHeures,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      chauffeurId: data.chauffeurId.present
          ? data.chauffeurId.value
          : this.chauffeurId,
      cargaisonId: data.cargaisonId.present
          ? data.cargaisonId.value
          : this.cargaisonId,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      activiteType: data.activiteType.present
          ? data.activiteType.value
          : this.activiteType,
      motif: data.motif.present ? data.motif.value : this.motif,
      notes: data.notes.present ? data.notes.value : this.notes,
      planningPriority: data.planningPriority.present
          ? data.planningPriority.value
          : this.planningPriority,
      notesPlanification: data.notesPlanification.present
          ? data.notesPlanification.value
          : this.notesPlanification,
      slaDelaiAffectation: data.slaDelaiAffectation.present
          ? data.slaDelaiAffectation.value
          : this.slaDelaiAffectation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanningData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('dureeHeures: $dureeHeures, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('voyageId: $voyageId, ')
          ..write('activiteType: $activiteType, ')
          ..write('motif: $motif, ')
          ..write('notes: $notes, ')
          ..write('planningPriority: $planningPriority, ')
          ..write('notesPlanification: $notesPlanification, ')
          ..write('slaDelaiAffectation: $slaDelaiAffectation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synchronise: $synchronise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    status,
    dateDebut,
    dateFin,
    dureeHeures,
    vehicleId,
    chauffeurId,
    cargaisonId,
    voyageId,
    activiteType,
    motif,
    notes,
    planningPriority,
    notesPlanification,
    slaDelaiAffectation,
    createdAt,
    updatedAt,
    synchronise,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanningData &&
          other.id == this.id &&
          other.name == this.name &&
          other.status == this.status &&
          other.dateDebut == this.dateDebut &&
          other.dateFin == this.dateFin &&
          other.dureeHeures == this.dureeHeures &&
          other.vehicleId == this.vehicleId &&
          other.chauffeurId == this.chauffeurId &&
          other.cargaisonId == this.cargaisonId &&
          other.voyageId == this.voyageId &&
          other.activiteType == this.activiteType &&
          other.motif == this.motif &&
          other.notes == this.notes &&
          other.planningPriority == this.planningPriority &&
          other.notesPlanification == this.notesPlanification &&
          other.slaDelaiAffectation == this.slaDelaiAffectation &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.synchronise == this.synchronise);
}

class PlanningsCompanion extends UpdateCompanion<PlanningData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> status;
  final Value<DateTime> dateDebut;
  final Value<DateTime> dateFin;
  final Value<double> dureeHeures;
  final Value<int> vehicleId;
  final Value<int> chauffeurId;
  final Value<int?> cargaisonId;
  final Value<int?> voyageId;
  final Value<String> activiteType;
  final Value<String?> motif;
  final Value<String?> notes;
  final Value<String> planningPriority;
  final Value<String?> notesPlanification;
  final Value<double?> slaDelaiAffectation;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> synchronise;
  const PlanningsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.status = const Value.absent(),
    this.dateDebut = const Value.absent(),
    this.dateFin = const Value.absent(),
    this.dureeHeures = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    this.cargaisonId = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.activiteType = const Value.absent(),
    this.motif = const Value.absent(),
    this.notes = const Value.absent(),
    this.planningPriority = const Value.absent(),
    this.notesPlanification = const Value.absent(),
    this.slaDelaiAffectation = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.synchronise = const Value.absent(),
  });
  PlanningsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String status,
    required DateTime dateDebut,
    required DateTime dateFin,
    required double dureeHeures,
    required int vehicleId,
    required int chauffeurId,
    this.cargaisonId = const Value.absent(),
    this.voyageId = const Value.absent(),
    required String activiteType,
    this.motif = const Value.absent(),
    this.notes = const Value.absent(),
    required String planningPriority,
    this.notesPlanification = const Value.absent(),
    this.slaDelaiAffectation = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.synchronise = const Value.absent(),
  }) : name = Value(name),
       status = Value(status),
       dateDebut = Value(dateDebut),
       dateFin = Value(dateFin),
       dureeHeures = Value(dureeHeures),
       vehicleId = Value(vehicleId),
       chauffeurId = Value(chauffeurId),
       activiteType = Value(activiteType),
       planningPriority = Value(planningPriority),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PlanningData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? status,
    Expression<DateTime>? dateDebut,
    Expression<DateTime>? dateFin,
    Expression<double>? dureeHeures,
    Expression<int>? vehicleId,
    Expression<int>? chauffeurId,
    Expression<int>? cargaisonId,
    Expression<int>? voyageId,
    Expression<String>? activiteType,
    Expression<String>? motif,
    Expression<String>? notes,
    Expression<String>? planningPriority,
    Expression<String>? notesPlanification,
    Expression<double>? slaDelaiAffectation,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? synchronise,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (dateDebut != null) 'date_debut': dateDebut,
      if (dateFin != null) 'date_fin': dateFin,
      if (dureeHeures != null) 'duree_heures': dureeHeures,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (chauffeurId != null) 'chauffeur_id': chauffeurId,
      if (cargaisonId != null) 'cargaison_id': cargaisonId,
      if (voyageId != null) 'voyage_id': voyageId,
      if (activiteType != null) 'activite_type': activiteType,
      if (motif != null) 'motif': motif,
      if (notes != null) 'notes': notes,
      if (planningPriority != null) 'planning_priority': planningPriority,
      if (notesPlanification != null) 'notes_planification': notesPlanification,
      if (slaDelaiAffectation != null)
        'sla_delai_affectation': slaDelaiAffectation,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (synchronise != null) 'synchronise': synchronise,
    });
  }

  PlanningsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? status,
    Value<DateTime>? dateDebut,
    Value<DateTime>? dateFin,
    Value<double>? dureeHeures,
    Value<int>? vehicleId,
    Value<int>? chauffeurId,
    Value<int?>? cargaisonId,
    Value<int?>? voyageId,
    Value<String>? activiteType,
    Value<String?>? motif,
    Value<String?>? notes,
    Value<String>? planningPriority,
    Value<String?>? notesPlanification,
    Value<double?>? slaDelaiAffectation,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? synchronise,
  }) {
    return PlanningsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      dureeHeures: dureeHeures ?? this.dureeHeures,
      vehicleId: vehicleId ?? this.vehicleId,
      chauffeurId: chauffeurId ?? this.chauffeurId,
      cargaisonId: cargaisonId ?? this.cargaisonId,
      voyageId: voyageId ?? this.voyageId,
      activiteType: activiteType ?? this.activiteType,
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (dateDebut.present) {
      map['date_debut'] = Variable<DateTime>(dateDebut.value);
    }
    if (dateFin.present) {
      map['date_fin'] = Variable<DateTime>(dateFin.value);
    }
    if (dureeHeures.present) {
      map['duree_heures'] = Variable<double>(dureeHeures.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (chauffeurId.present) {
      map['chauffeur_id'] = Variable<int>(chauffeurId.value);
    }
    if (cargaisonId.present) {
      map['cargaison_id'] = Variable<int>(cargaisonId.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (activiteType.present) {
      map['activite_type'] = Variable<String>(activiteType.value);
    }
    if (motif.present) {
      map['motif'] = Variable<String>(motif.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (planningPriority.present) {
      map['planning_priority'] = Variable<String>(planningPriority.value);
    }
    if (notesPlanification.present) {
      map['notes_planification'] = Variable<String>(notesPlanification.value);
    }
    if (slaDelaiAffectation.present) {
      map['sla_delai_affectation'] = Variable<double>(
        slaDelaiAffectation.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanningsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('dureeHeures: $dureeHeures, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('voyageId: $voyageId, ')
          ..write('activiteType: $activiteType, ')
          ..write('motif: $motif, ')
          ..write('notes: $notes, ')
          ..write('planningPriority: $planningPriority, ')
          ..write('notesPlanification: $notesPlanification, ')
          ..write('slaDelaiAffectation: $slaDelaiAffectation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('synchronise: $synchronise')
          ..write(')'))
        .toString();
  }
}

class $DocumentsTable extends Documents
    with TableInfo<$DocumentsTable, DocumentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeDocumentMeta = const VerificationMeta(
    'typeDocument',
  );
  @override
  late final GeneratedColumn<String> typeDocument = GeneratedColumn<String>(
    'type_document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateEmissionMeta = const VerificationMeta(
    'dateEmission',
  );
  @override
  late final GeneratedColumn<DateTime> dateEmission = GeneratedColumn<DateTime>(
    'date_emission',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateExpirationMeta = const VerificationMeta(
    'dateExpiration',
  );
  @override
  late final GeneratedColumn<DateTime> dateExpiration =
      GeneratedColumn<DateTime>(
        'date_expiration',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _delaisAlertMeta = const VerificationMeta(
    'delaisAlert',
  );
  @override
  late final GeneratedColumn<int> delaisAlert = GeneratedColumn<int>(
    'delais_alert',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isBlockingMeta = const VerificationMeta(
    'isBlocking',
  );
  @override
  late final GeneratedColumn<bool> isBlocking = GeneratedColumn<bool>(
    'is_blocking',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocking" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fichierPathMeta = const VerificationMeta(
    'fichierPath',
  );
  @override
  late final GeneratedColumn<String> fichierPath = GeneratedColumn<String>(
    'fichier_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomFichierMeta = const VerificationMeta(
    'nomFichier',
  );
  @override
  late final GeneratedColumn<String> nomFichier = GeneratedColumn<String>(
    'nom_fichier',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    name,
    typeDocument,
    status,
    dateEmission,
    dateExpiration,
    delaisAlert,
    isBlocking,
    vehicleId,
    partnerId,
    fichierPath,
    nomFichier,
    active,
    synchronise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type_document')) {
      context.handle(
        _typeDocumentMeta,
        typeDocument.isAcceptableOrUnknown(
          data['type_document']!,
          _typeDocumentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_typeDocumentMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('date_emission')) {
      context.handle(
        _dateEmissionMeta,
        dateEmission.isAcceptableOrUnknown(
          data['date_emission']!,
          _dateEmissionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateEmissionMeta);
    }
    if (data.containsKey('date_expiration')) {
      context.handle(
        _dateExpirationMeta,
        dateExpiration.isAcceptableOrUnknown(
          data['date_expiration']!,
          _dateExpirationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateExpirationMeta);
    }
    if (data.containsKey('delais_alert')) {
      context.handle(
        _delaisAlertMeta,
        delaisAlert.isAcceptableOrUnknown(
          data['delais_alert']!,
          _delaisAlertMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_delaisAlertMeta);
    }
    if (data.containsKey('is_blocking')) {
      context.handle(
        _isBlockingMeta,
        isBlocking.isAcceptableOrUnknown(data['is_blocking']!, _isBlockingMeta),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    }
    if (data.containsKey('fichier_path')) {
      context.handle(
        _fichierPathMeta,
        fichierPath.isAcceptableOrUnknown(
          data['fichier_path']!,
          _fichierPathMeta,
        ),
      );
    }
    if (data.containsKey('nom_fichier')) {
      context.handle(
        _nomFichierMeta,
        nomFichier.isAcceptableOrUnknown(data['nom_fichier']!, _nomFichierMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      typeDocument: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_document'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      dateEmission: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_emission'],
      )!,
      dateExpiration: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_expiration'],
      )!,
      delaisAlert: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delais_alert'],
      )!,
      isBlocking: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocking'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      ),
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      ),
      fichierPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fichier_path'],
      ),
      nomFichier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom_fichier'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
    );
  }

  @override
  $DocumentsTable createAlias(String alias) {
    return $DocumentsTable(attachedDatabase, alias);
  }
}

class DocumentData extends DataClass implements Insertable<DocumentData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final String name;
  final String typeDocument;
  final String status;
  final DateTime dateEmission;
  final DateTime dateExpiration;
  final int delaisAlert;
  final bool isBlocking;
  final int? vehicleId;
  final int? partnerId;
  final String? fichierPath;
  final String? nomFichier;
  final bool active;
  final bool synchronise;
  const DocumentData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    required this.name,
    required this.typeDocument,
    required this.status,
    required this.dateEmission,
    required this.dateExpiration,
    required this.delaisAlert,
    required this.isBlocking,
    this.vehicleId,
    this.partnerId,
    this.fichierPath,
    this.nomFichier,
    required this.active,
    required this.synchronise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    map['name'] = Variable<String>(name);
    map['type_document'] = Variable<String>(typeDocument);
    map['status'] = Variable<String>(status);
    map['date_emission'] = Variable<DateTime>(dateEmission);
    map['date_expiration'] = Variable<DateTime>(dateExpiration);
    map['delais_alert'] = Variable<int>(delaisAlert);
    map['is_blocking'] = Variable<bool>(isBlocking);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<int>(vehicleId);
    }
    if (!nullToAbsent || partnerId != null) {
      map['partner_id'] = Variable<int>(partnerId);
    }
    if (!nullToAbsent || fichierPath != null) {
      map['fichier_path'] = Variable<String>(fichierPath);
    }
    if (!nullToAbsent || nomFichier != null) {
      map['nom_fichier'] = Variable<String>(nomFichier);
    }
    map['active'] = Variable<bool>(active);
    map['synchronise'] = Variable<bool>(synchronise);
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      name: Value(name),
      typeDocument: Value(typeDocument),
      status: Value(status),
      dateEmission: Value(dateEmission),
      dateExpiration: Value(dateExpiration),
      delaisAlert: Value(delaisAlert),
      isBlocking: Value(isBlocking),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      partnerId: partnerId == null && nullToAbsent
          ? const Value.absent()
          : Value(partnerId),
      fichierPath: fichierPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fichierPath),
      nomFichier: nomFichier == null && nullToAbsent
          ? const Value.absent()
          : Value(nomFichier),
      active: Value(active),
      synchronise: Value(synchronise),
    );
  }

  factory DocumentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      name: serializer.fromJson<String>(json['name']),
      typeDocument: serializer.fromJson<String>(json['typeDocument']),
      status: serializer.fromJson<String>(json['status']),
      dateEmission: serializer.fromJson<DateTime>(json['dateEmission']),
      dateExpiration: serializer.fromJson<DateTime>(json['dateExpiration']),
      delaisAlert: serializer.fromJson<int>(json['delaisAlert']),
      isBlocking: serializer.fromJson<bool>(json['isBlocking']),
      vehicleId: serializer.fromJson<int?>(json['vehicleId']),
      partnerId: serializer.fromJson<int?>(json['partnerId']),
      fichierPath: serializer.fromJson<String?>(json['fichierPath']),
      nomFichier: serializer.fromJson<String?>(json['nomFichier']),
      active: serializer.fromJson<bool>(json['active']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'name': serializer.toJson<String>(name),
      'typeDocument': serializer.toJson<String>(typeDocument),
      'status': serializer.toJson<String>(status),
      'dateEmission': serializer.toJson<DateTime>(dateEmission),
      'dateExpiration': serializer.toJson<DateTime>(dateExpiration),
      'delaisAlert': serializer.toJson<int>(delaisAlert),
      'isBlocking': serializer.toJson<bool>(isBlocking),
      'vehicleId': serializer.toJson<int?>(vehicleId),
      'partnerId': serializer.toJson<int?>(partnerId),
      'fichierPath': serializer.toJson<String?>(fichierPath),
      'nomFichier': serializer.toJson<String?>(nomFichier),
      'active': serializer.toJson<bool>(active),
      'synchronise': serializer.toJson<bool>(synchronise),
    };
  }

  DocumentData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    String? name,
    String? typeDocument,
    String? status,
    DateTime? dateEmission,
    DateTime? dateExpiration,
    int? delaisAlert,
    bool? isBlocking,
    Value<int?> vehicleId = const Value.absent(),
    Value<int?> partnerId = const Value.absent(),
    Value<String?> fichierPath = const Value.absent(),
    Value<String?> nomFichier = const Value.absent(),
    bool? active,
    bool? synchronise,
  }) => DocumentData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    name: name ?? this.name,
    typeDocument: typeDocument ?? this.typeDocument,
    status: status ?? this.status,
    dateEmission: dateEmission ?? this.dateEmission,
    dateExpiration: dateExpiration ?? this.dateExpiration,
    delaisAlert: delaisAlert ?? this.delaisAlert,
    isBlocking: isBlocking ?? this.isBlocking,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    partnerId: partnerId.present ? partnerId.value : this.partnerId,
    fichierPath: fichierPath.present ? fichierPath.value : this.fichierPath,
    nomFichier: nomFichier.present ? nomFichier.value : this.nomFichier,
    active: active ?? this.active,
    synchronise: synchronise ?? this.synchronise,
  );
  DocumentData copyWithCompanion(DocumentsCompanion data) {
    return DocumentData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      name: data.name.present ? data.name.value : this.name,
      typeDocument: data.typeDocument.present
          ? data.typeDocument.value
          : this.typeDocument,
      status: data.status.present ? data.status.value : this.status,
      dateEmission: data.dateEmission.present
          ? data.dateEmission.value
          : this.dateEmission,
      dateExpiration: data.dateExpiration.present
          ? data.dateExpiration.value
          : this.dateExpiration,
      delaisAlert: data.delaisAlert.present
          ? data.delaisAlert.value
          : this.delaisAlert,
      isBlocking: data.isBlocking.present
          ? data.isBlocking.value
          : this.isBlocking,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      fichierPath: data.fichierPath.present
          ? data.fichierPath.value
          : this.fichierPath,
      nomFichier: data.nomFichier.present
          ? data.nomFichier.value
          : this.nomFichier,
      active: data.active.present ? data.active.value : this.active,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('name: $name, ')
          ..write('typeDocument: $typeDocument, ')
          ..write('status: $status, ')
          ..write('dateEmission: $dateEmission, ')
          ..write('dateExpiration: $dateExpiration, ')
          ..write('delaisAlert: $delaisAlert, ')
          ..write('isBlocking: $isBlocking, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('partnerId: $partnerId, ')
          ..write('fichierPath: $fichierPath, ')
          ..write('nomFichier: $nomFichier, ')
          ..write('active: $active, ')
          ..write('synchronise: $synchronise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    localUuid,
    serverId,
    writeDate,
    name,
    typeDocument,
    status,
    dateEmission,
    dateExpiration,
    delaisAlert,
    isBlocking,
    vehicleId,
    partnerId,
    fichierPath,
    nomFichier,
    active,
    synchronise,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.name == this.name &&
          other.typeDocument == this.typeDocument &&
          other.status == this.status &&
          other.dateEmission == this.dateEmission &&
          other.dateExpiration == this.dateExpiration &&
          other.delaisAlert == this.delaisAlert &&
          other.isBlocking == this.isBlocking &&
          other.vehicleId == this.vehicleId &&
          other.partnerId == this.partnerId &&
          other.fichierPath == this.fichierPath &&
          other.nomFichier == this.nomFichier &&
          other.active == this.active &&
          other.synchronise == this.synchronise);
}

class DocumentsCompanion extends UpdateCompanion<DocumentData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<String> name;
  final Value<String> typeDocument;
  final Value<String> status;
  final Value<DateTime> dateEmission;
  final Value<DateTime> dateExpiration;
  final Value<int> delaisAlert;
  final Value<bool> isBlocking;
  final Value<int?> vehicleId;
  final Value<int?> partnerId;
  final Value<String?> fichierPath;
  final Value<String?> nomFichier;
  final Value<bool> active;
  final Value<bool> synchronise;
  const DocumentsCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.name = const Value.absent(),
    this.typeDocument = const Value.absent(),
    this.status = const Value.absent(),
    this.dateEmission = const Value.absent(),
    this.dateExpiration = const Value.absent(),
    this.delaisAlert = const Value.absent(),
    this.isBlocking = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.fichierPath = const Value.absent(),
    this.nomFichier = const Value.absent(),
    this.active = const Value.absent(),
    this.synchronise = const Value.absent(),
  });
  DocumentsCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    required String name,
    required String typeDocument,
    required String status,
    required DateTime dateEmission,
    required DateTime dateExpiration,
    required int delaisAlert,
    this.isBlocking = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.fichierPath = const Value.absent(),
    this.nomFichier = const Value.absent(),
    this.active = const Value.absent(),
    this.synchronise = const Value.absent(),
  }) : name = Value(name),
       typeDocument = Value(typeDocument),
       status = Value(status),
       dateEmission = Value(dateEmission),
       dateExpiration = Value(dateExpiration),
       delaisAlert = Value(delaisAlert);
  static Insertable<DocumentData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<String>? name,
    Expression<String>? typeDocument,
    Expression<String>? status,
    Expression<DateTime>? dateEmission,
    Expression<DateTime>? dateExpiration,
    Expression<int>? delaisAlert,
    Expression<bool>? isBlocking,
    Expression<int>? vehicleId,
    Expression<int>? partnerId,
    Expression<String>? fichierPath,
    Expression<String>? nomFichier,
    Expression<bool>? active,
    Expression<bool>? synchronise,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (name != null) 'name': name,
      if (typeDocument != null) 'type_document': typeDocument,
      if (status != null) 'status': status,
      if (dateEmission != null) 'date_emission': dateEmission,
      if (dateExpiration != null) 'date_expiration': dateExpiration,
      if (delaisAlert != null) 'delais_alert': delaisAlert,
      if (isBlocking != null) 'is_blocking': isBlocking,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (partnerId != null) 'partner_id': partnerId,
      if (fichierPath != null) 'fichier_path': fichierPath,
      if (nomFichier != null) 'nom_fichier': nomFichier,
      if (active != null) 'active': active,
      if (synchronise != null) 'synchronise': synchronise,
    });
  }

  DocumentsCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<String>? name,
    Value<String>? typeDocument,
    Value<String>? status,
    Value<DateTime>? dateEmission,
    Value<DateTime>? dateExpiration,
    Value<int>? delaisAlert,
    Value<bool>? isBlocking,
    Value<int?>? vehicleId,
    Value<int?>? partnerId,
    Value<String?>? fichierPath,
    Value<String?>? nomFichier,
    Value<bool>? active,
    Value<bool>? synchronise,
  }) {
    return DocumentsCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      name: name ?? this.name,
      typeDocument: typeDocument ?? this.typeDocument,
      status: status ?? this.status,
      dateEmission: dateEmission ?? this.dateEmission,
      dateExpiration: dateExpiration ?? this.dateExpiration,
      delaisAlert: delaisAlert ?? this.delaisAlert,
      isBlocking: isBlocking ?? this.isBlocking,
      vehicleId: vehicleId ?? this.vehicleId,
      partnerId: partnerId ?? this.partnerId,
      fichierPath: fichierPath ?? this.fichierPath,
      nomFichier: nomFichier ?? this.nomFichier,
      active: active ?? this.active,
      synchronise: synchronise ?? this.synchronise,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (typeDocument.present) {
      map['type_document'] = Variable<String>(typeDocument.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (dateEmission.present) {
      map['date_emission'] = Variable<DateTime>(dateEmission.value);
    }
    if (dateExpiration.present) {
      map['date_expiration'] = Variable<DateTime>(dateExpiration.value);
    }
    if (delaisAlert.present) {
      map['delais_alert'] = Variable<int>(delaisAlert.value);
    }
    if (isBlocking.present) {
      map['is_blocking'] = Variable<bool>(isBlocking.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (fichierPath.present) {
      map['fichier_path'] = Variable<String>(fichierPath.value);
    }
    if (nomFichier.present) {
      map['nom_fichier'] = Variable<String>(nomFichier.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('name: $name, ')
          ..write('typeDocument: $typeDocument, ')
          ..write('status: $status, ')
          ..write('dateEmission: $dateEmission, ')
          ..write('dateExpiration: $dateExpiration, ')
          ..write('delaisAlert: $delaisAlert, ')
          ..write('isBlocking: $isBlocking, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('partnerId: $partnerId, ')
          ..write('fichierPath: $fichierPath, ')
          ..write('nomFichier: $nomFichier, ')
          ..write('active: $active, ')
          ..write('synchronise: $synchronise')
          ..write(')'))
        .toString();
  }
}

class $ReservationsTable extends Reservations
    with TableInfo<$ReservationsTable, ReservationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateDebutMeta = const VerificationMeta(
    'dateDebut',
  );
  @override
  late final GeneratedColumn<DateTime> dateDebut = GeneratedColumn<DateTime>(
    'date_debut',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateFinMeta = const VerificationMeta(
    'dateFin',
  );
  @override
  late final GeneratedColumn<DateTime> dateFin = GeneratedColumn<DateTime>(
    'date_fin',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dureeHeuresMeta = const VerificationMeta(
    'dureeHeures',
  );
  @override
  late final GeneratedColumn<double> dureeHeures = GeneratedColumn<double>(
    'duree_heures',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES voyages (id)',
    ),
  );
  static const VerificationMeta _chauffeurIdMeta = const VerificationMeta(
    'chauffeurId',
  );
  @override
  late final GeneratedColumn<int> chauffeurId = GeneratedColumn<int>(
    'chauffeur_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transporteurIdMeta = const VerificationMeta(
    'transporteurId',
  );
  @override
  late final GeneratedColumn<int> transporteurId = GeneratedColumn<int>(
    'transporteur_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _convoyeurIdsMeta = const VerificationMeta(
    'convoyeurIds',
  );
  @override
  late final GeneratedColumn<String> convoyeurIds = GeneratedColumn<String>(
    'convoyeur_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeTransportMeta = const VerificationMeta(
    'modeTransport',
  );
  @override
  late final GeneratedColumn<String> modeTransport = GeneratedColumn<String>(
    'mode_transport',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activiteTypeMeta = const VerificationMeta(
    'activiteType',
  );
  @override
  late final GeneratedColumn<String> activiteType = GeneratedColumn<String>(
    'activite_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cargaisonIdMeta = const VerificationMeta(
    'cargaisonId',
  );
  @override
  late final GeneratedColumn<int> cargaisonId = GeneratedColumn<int>(
    'cargaison_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conteneurIdMeta = const VerificationMeta(
    'conteneurId',
  );
  @override
  late final GeneratedColumn<int> conteneurId = GeneratedColumn<int>(
    'conteneur_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceDepartIdsMeta = const VerificationMeta(
    'agenceDepartIds',
  );
  @override
  late final GeneratedColumn<String> agenceDepartIds = GeneratedColumn<String>(
    'agence_depart_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _zoneDepartIdsMeta = const VerificationMeta(
    'zoneDepartIds',
  );
  @override
  late final GeneratedColumn<String> zoneDepartIds = GeneratedColumn<String>(
    'zone_depart_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agenceArriveeIdsMeta = const VerificationMeta(
    'agenceArriveeIds',
  );
  @override
  late final GeneratedColumn<String> agenceArriveeIds = GeneratedColumn<String>(
    'agence_arrivee_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _zoneArriveeIdsMeta = const VerificationMeta(
    'zoneArriveeIds',
  );
  @override
  late final GeneratedColumn<String> zoneArriveeIds = GeneratedColumn<String>(
    'zone_arrivee_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactDepartIdsMeta = const VerificationMeta(
    'contactDepartIds',
  );
  @override
  late final GeneratedColumn<String> contactDepartIds = GeneratedColumn<String>(
    'contact_depart_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactArriveeIdsMeta = const VerificationMeta(
    'contactArriveeIds',
  );
  @override
  late final GeneratedColumn<String> contactArriveeIds =
      GeneratedColumn<String>(
        'contact_arrivee_ids',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _planningPriorityMeta = const VerificationMeta(
    'planningPriority',
  );
  @override
  late final GeneratedColumn<String> planningPriority = GeneratedColumn<String>(
    'planning_priority',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motifMeta = const VerificationMeta('motif');
  @override
  late final GeneratedColumn<String> motif = GeneratedColumn<String>(
    'motif',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesPlanificationMeta =
      const VerificationMeta('notesPlanification');
  @override
  late final GeneratedColumn<String> notesPlanification =
      GeneratedColumn<String>(
        'notes_planification',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _revenuPrevisionnelMissionMeta =
      const VerificationMeta('revenuPrevisionnelMission');
  @override
  late final GeneratedColumn<double> revenuPrevisionnelMission =
      GeneratedColumn<double>(
        'revenu_previsionnel_mission',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _coutPrevisionnelMissionMeta =
      const VerificationMeta('coutPrevisionnelMission');
  @override
  late final GeneratedColumn<double> coutPrevisionnelMission =
      GeneratedColumn<double>(
        'cout_previsionnel_mission',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    name,
    status,
    writeDate,
    dateDebut,
    dateFin,
    dureeHeures,
    vehicleId,
    voyageId,
    chauffeurId,
    transporteurId,
    convoyeurIds,
    modeTransport,
    activiteType,
    cargaisonId,
    conteneurId,
    agenceDepartIds,
    zoneDepartIds,
    agenceArriveeIds,
    zoneArriveeIds,
    contactDepartIds,
    contactArriveeIds,
    planningPriority,
    motif,
    notesPlanification,
    revenuPrevisionnelMission,
    coutPrevisionnelMission,
    synchronise,
    active,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reservations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReservationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('date_debut')) {
      context.handle(
        _dateDebutMeta,
        dateDebut.isAcceptableOrUnknown(data['date_debut']!, _dateDebutMeta),
      );
    }
    if (data.containsKey('date_fin')) {
      context.handle(
        _dateFinMeta,
        dateFin.isAcceptableOrUnknown(data['date_fin']!, _dateFinMeta),
      );
    }
    if (data.containsKey('duree_heures')) {
      context.handle(
        _dureeHeuresMeta,
        dureeHeures.isAcceptableOrUnknown(
          data['duree_heures']!,
          _dureeHeuresMeta,
        ),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    }
    if (data.containsKey('chauffeur_id')) {
      context.handle(
        _chauffeurIdMeta,
        chauffeurId.isAcceptableOrUnknown(
          data['chauffeur_id']!,
          _chauffeurIdMeta,
        ),
      );
    }
    if (data.containsKey('transporteur_id')) {
      context.handle(
        _transporteurIdMeta,
        transporteurId.isAcceptableOrUnknown(
          data['transporteur_id']!,
          _transporteurIdMeta,
        ),
      );
    }
    if (data.containsKey('convoyeur_ids')) {
      context.handle(
        _convoyeurIdsMeta,
        convoyeurIds.isAcceptableOrUnknown(
          data['convoyeur_ids']!,
          _convoyeurIdsMeta,
        ),
      );
    }
    if (data.containsKey('mode_transport')) {
      context.handle(
        _modeTransportMeta,
        modeTransport.isAcceptableOrUnknown(
          data['mode_transport']!,
          _modeTransportMeta,
        ),
      );
    }
    if (data.containsKey('activite_type')) {
      context.handle(
        _activiteTypeMeta,
        activiteType.isAcceptableOrUnknown(
          data['activite_type']!,
          _activiteTypeMeta,
        ),
      );
    }
    if (data.containsKey('cargaison_id')) {
      context.handle(
        _cargaisonIdMeta,
        cargaisonId.isAcceptableOrUnknown(
          data['cargaison_id']!,
          _cargaisonIdMeta,
        ),
      );
    }
    if (data.containsKey('conteneur_id')) {
      context.handle(
        _conteneurIdMeta,
        conteneurId.isAcceptableOrUnknown(
          data['conteneur_id']!,
          _conteneurIdMeta,
        ),
      );
    }
    if (data.containsKey('agence_depart_ids')) {
      context.handle(
        _agenceDepartIdsMeta,
        agenceDepartIds.isAcceptableOrUnknown(
          data['agence_depart_ids']!,
          _agenceDepartIdsMeta,
        ),
      );
    }
    if (data.containsKey('zone_depart_ids')) {
      context.handle(
        _zoneDepartIdsMeta,
        zoneDepartIds.isAcceptableOrUnknown(
          data['zone_depart_ids']!,
          _zoneDepartIdsMeta,
        ),
      );
    }
    if (data.containsKey('agence_arrivee_ids')) {
      context.handle(
        _agenceArriveeIdsMeta,
        agenceArriveeIds.isAcceptableOrUnknown(
          data['agence_arrivee_ids']!,
          _agenceArriveeIdsMeta,
        ),
      );
    }
    if (data.containsKey('zone_arrivee_ids')) {
      context.handle(
        _zoneArriveeIdsMeta,
        zoneArriveeIds.isAcceptableOrUnknown(
          data['zone_arrivee_ids']!,
          _zoneArriveeIdsMeta,
        ),
      );
    }
    if (data.containsKey('contact_depart_ids')) {
      context.handle(
        _contactDepartIdsMeta,
        contactDepartIds.isAcceptableOrUnknown(
          data['contact_depart_ids']!,
          _contactDepartIdsMeta,
        ),
      );
    }
    if (data.containsKey('contact_arrivee_ids')) {
      context.handle(
        _contactArriveeIdsMeta,
        contactArriveeIds.isAcceptableOrUnknown(
          data['contact_arrivee_ids']!,
          _contactArriveeIdsMeta,
        ),
      );
    }
    if (data.containsKey('planning_priority')) {
      context.handle(
        _planningPriorityMeta,
        planningPriority.isAcceptableOrUnknown(
          data['planning_priority']!,
          _planningPriorityMeta,
        ),
      );
    }
    if (data.containsKey('motif')) {
      context.handle(
        _motifMeta,
        motif.isAcceptableOrUnknown(data['motif']!, _motifMeta),
      );
    }
    if (data.containsKey('notes_planification')) {
      context.handle(
        _notesPlanificationMeta,
        notesPlanification.isAcceptableOrUnknown(
          data['notes_planification']!,
          _notesPlanificationMeta,
        ),
      );
    }
    if (data.containsKey('revenu_previsionnel_mission')) {
      context.handle(
        _revenuPrevisionnelMissionMeta,
        revenuPrevisionnelMission.isAcceptableOrUnknown(
          data['revenu_previsionnel_mission']!,
          _revenuPrevisionnelMissionMeta,
        ),
      );
    }
    if (data.containsKey('cout_previsionnel_mission')) {
      context.handle(
        _coutPrevisionnelMissionMeta,
        coutPrevisionnelMission.isAcceptableOrUnknown(
          data['cout_previsionnel_mission']!,
          _coutPrevisionnelMissionMeta,
        ),
      );
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReservationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReservationData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      dateDebut: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_debut'],
      ),
      dateFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_fin'],
      ),
      dureeHeures: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duree_heures'],
      ),
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      ),
      chauffeurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chauffeur_id'],
      ),
      transporteurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transporteur_id'],
      ),
      convoyeurIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}convoyeur_ids'],
      ),
      modeTransport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_transport'],
      ),
      activiteType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activite_type'],
      ),
      cargaisonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cargaison_id'],
      ),
      conteneurId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conteneur_id'],
      ),
      agenceDepartIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_depart_ids'],
      ),
      zoneDepartIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_depart_ids'],
      ),
      agenceArriveeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agence_arrivee_ids'],
      ),
      zoneArriveeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_arrivee_ids'],
      ),
      contactDepartIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_depart_ids'],
      ),
      contactArriveeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_arrivee_ids'],
      ),
      planningPriority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planning_priority'],
      ),
      motif: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motif'],
      ),
      notesPlanification: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes_planification'],
      ),
      revenuPrevisionnelMission: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}revenu_previsionnel_mission'],
      ),
      coutPrevisionnelMission: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cout_previsionnel_mission'],
      ),
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ReservationsTable createAlias(String alias) {
    return $ReservationsTable(attachedDatabase, alias);
  }
}

class ReservationData extends DataClass implements Insertable<ReservationData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final String name;
  final String status;
  final DateTime? writeDate;
  final DateTime? dateDebut;
  final DateTime? dateFin;
  final double? dureeHeures;
  final int? vehicleId;
  final int? voyageId;
  final int? chauffeurId;
  final int? transporteurId;
  final String? convoyeurIds;
  final String? modeTransport;
  final String? activiteType;
  final int? cargaisonId;
  final int? conteneurId;
  final String? agenceDepartIds;
  final String? zoneDepartIds;
  final String? agenceArriveeIds;
  final String? zoneArriveeIds;
  final String? contactDepartIds;
  final String? contactArriveeIds;
  final String? planningPriority;
  final String? motif;
  final String? notesPlanification;
  final double? revenuPrevisionnelMission;
  final double? coutPrevisionnelMission;
  final bool synchronise;
  final bool active;
  final String? notes;
  const ReservationData({
    required this.id,
    this.localUuid,
    this.serverId,
    required this.name,
    required this.status,
    this.writeDate,
    this.dateDebut,
    this.dateFin,
    this.dureeHeures,
    this.vehicleId,
    this.voyageId,
    this.chauffeurId,
    this.transporteurId,
    this.convoyeurIds,
    this.modeTransport,
    this.activiteType,
    this.cargaisonId,
    this.conteneurId,
    this.agenceDepartIds,
    this.zoneDepartIds,
    this.agenceArriveeIds,
    this.zoneArriveeIds,
    this.contactDepartIds,
    this.contactArriveeIds,
    this.planningPriority,
    this.motif,
    this.notesPlanification,
    this.revenuPrevisionnelMission,
    this.coutPrevisionnelMission,
    required this.synchronise,
    required this.active,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['name'] = Variable<String>(name);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    if (!nullToAbsent || dateDebut != null) {
      map['date_debut'] = Variable<DateTime>(dateDebut);
    }
    if (!nullToAbsent || dateFin != null) {
      map['date_fin'] = Variable<DateTime>(dateFin);
    }
    if (!nullToAbsent || dureeHeures != null) {
      map['duree_heures'] = Variable<double>(dureeHeures);
    }
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<int>(vehicleId);
    }
    if (!nullToAbsent || voyageId != null) {
      map['voyage_id'] = Variable<int>(voyageId);
    }
    if (!nullToAbsent || chauffeurId != null) {
      map['chauffeur_id'] = Variable<int>(chauffeurId);
    }
    if (!nullToAbsent || transporteurId != null) {
      map['transporteur_id'] = Variable<int>(transporteurId);
    }
    if (!nullToAbsent || convoyeurIds != null) {
      map['convoyeur_ids'] = Variable<String>(convoyeurIds);
    }
    if (!nullToAbsent || modeTransport != null) {
      map['mode_transport'] = Variable<String>(modeTransport);
    }
    if (!nullToAbsent || activiteType != null) {
      map['activite_type'] = Variable<String>(activiteType);
    }
    if (!nullToAbsent || cargaisonId != null) {
      map['cargaison_id'] = Variable<int>(cargaisonId);
    }
    if (!nullToAbsent || conteneurId != null) {
      map['conteneur_id'] = Variable<int>(conteneurId);
    }
    if (!nullToAbsent || agenceDepartIds != null) {
      map['agence_depart_ids'] = Variable<String>(agenceDepartIds);
    }
    if (!nullToAbsent || zoneDepartIds != null) {
      map['zone_depart_ids'] = Variable<String>(zoneDepartIds);
    }
    if (!nullToAbsent || agenceArriveeIds != null) {
      map['agence_arrivee_ids'] = Variable<String>(agenceArriveeIds);
    }
    if (!nullToAbsent || zoneArriveeIds != null) {
      map['zone_arrivee_ids'] = Variable<String>(zoneArriveeIds);
    }
    if (!nullToAbsent || contactDepartIds != null) {
      map['contact_depart_ids'] = Variable<String>(contactDepartIds);
    }
    if (!nullToAbsent || contactArriveeIds != null) {
      map['contact_arrivee_ids'] = Variable<String>(contactArriveeIds);
    }
    if (!nullToAbsent || planningPriority != null) {
      map['planning_priority'] = Variable<String>(planningPriority);
    }
    if (!nullToAbsent || motif != null) {
      map['motif'] = Variable<String>(motif);
    }
    if (!nullToAbsent || notesPlanification != null) {
      map['notes_planification'] = Variable<String>(notesPlanification);
    }
    if (!nullToAbsent || revenuPrevisionnelMission != null) {
      map['revenu_previsionnel_mission'] = Variable<double>(
        revenuPrevisionnelMission,
      );
    }
    if (!nullToAbsent || coutPrevisionnelMission != null) {
      map['cout_previsionnel_mission'] = Variable<double>(
        coutPrevisionnelMission,
      );
    }
    map['synchronise'] = Variable<bool>(synchronise);
    map['active'] = Variable<bool>(active);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ReservationsCompanion toCompanion(bool nullToAbsent) {
    return ReservationsCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      name: Value(name),
      status: Value(status),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      dateDebut: dateDebut == null && nullToAbsent
          ? const Value.absent()
          : Value(dateDebut),
      dateFin: dateFin == null && nullToAbsent
          ? const Value.absent()
          : Value(dateFin),
      dureeHeures: dureeHeures == null && nullToAbsent
          ? const Value.absent()
          : Value(dureeHeures),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      voyageId: voyageId == null && nullToAbsent
          ? const Value.absent()
          : Value(voyageId),
      chauffeurId: chauffeurId == null && nullToAbsent
          ? const Value.absent()
          : Value(chauffeurId),
      transporteurId: transporteurId == null && nullToAbsent
          ? const Value.absent()
          : Value(transporteurId),
      convoyeurIds: convoyeurIds == null && nullToAbsent
          ? const Value.absent()
          : Value(convoyeurIds),
      modeTransport: modeTransport == null && nullToAbsent
          ? const Value.absent()
          : Value(modeTransport),
      activiteType: activiteType == null && nullToAbsent
          ? const Value.absent()
          : Value(activiteType),
      cargaisonId: cargaisonId == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaisonId),
      conteneurId: conteneurId == null && nullToAbsent
          ? const Value.absent()
          : Value(conteneurId),
      agenceDepartIds: agenceDepartIds == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceDepartIds),
      zoneDepartIds: zoneDepartIds == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneDepartIds),
      agenceArriveeIds: agenceArriveeIds == null && nullToAbsent
          ? const Value.absent()
          : Value(agenceArriveeIds),
      zoneArriveeIds: zoneArriveeIds == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneArriveeIds),
      contactDepartIds: contactDepartIds == null && nullToAbsent
          ? const Value.absent()
          : Value(contactDepartIds),
      contactArriveeIds: contactArriveeIds == null && nullToAbsent
          ? const Value.absent()
          : Value(contactArriveeIds),
      planningPriority: planningPriority == null && nullToAbsent
          ? const Value.absent()
          : Value(planningPriority),
      motif: motif == null && nullToAbsent
          ? const Value.absent()
          : Value(motif),
      notesPlanification: notesPlanification == null && nullToAbsent
          ? const Value.absent()
          : Value(notesPlanification),
      revenuPrevisionnelMission:
          revenuPrevisionnelMission == null && nullToAbsent
          ? const Value.absent()
          : Value(revenuPrevisionnelMission),
      coutPrevisionnelMission: coutPrevisionnelMission == null && nullToAbsent
          ? const Value.absent()
          : Value(coutPrevisionnelMission),
      synchronise: Value(synchronise),
      active: Value(active),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory ReservationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReservationData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      name: serializer.fromJson<String>(json['name']),
      status: serializer.fromJson<String>(json['status']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      dateDebut: serializer.fromJson<DateTime?>(json['dateDebut']),
      dateFin: serializer.fromJson<DateTime?>(json['dateFin']),
      dureeHeures: serializer.fromJson<double?>(json['dureeHeures']),
      vehicleId: serializer.fromJson<int?>(json['vehicleId']),
      voyageId: serializer.fromJson<int?>(json['voyageId']),
      chauffeurId: serializer.fromJson<int?>(json['chauffeurId']),
      transporteurId: serializer.fromJson<int?>(json['transporteurId']),
      convoyeurIds: serializer.fromJson<String?>(json['convoyeurIds']),
      modeTransport: serializer.fromJson<String?>(json['modeTransport']),
      activiteType: serializer.fromJson<String?>(json['activiteType']),
      cargaisonId: serializer.fromJson<int?>(json['cargaisonId']),
      conteneurId: serializer.fromJson<int?>(json['conteneurId']),
      agenceDepartIds: serializer.fromJson<String?>(json['agenceDepartIds']),
      zoneDepartIds: serializer.fromJson<String?>(json['zoneDepartIds']),
      agenceArriveeIds: serializer.fromJson<String?>(json['agenceArriveeIds']),
      zoneArriveeIds: serializer.fromJson<String?>(json['zoneArriveeIds']),
      contactDepartIds: serializer.fromJson<String?>(json['contactDepartIds']),
      contactArriveeIds: serializer.fromJson<String?>(
        json['contactArriveeIds'],
      ),
      planningPriority: serializer.fromJson<String?>(json['planningPriority']),
      motif: serializer.fromJson<String?>(json['motif']),
      notesPlanification: serializer.fromJson<String?>(
        json['notesPlanification'],
      ),
      revenuPrevisionnelMission: serializer.fromJson<double?>(
        json['revenuPrevisionnelMission'],
      ),
      coutPrevisionnelMission: serializer.fromJson<double?>(
        json['coutPrevisionnelMission'],
      ),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      active: serializer.fromJson<bool>(json['active']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'name': serializer.toJson<String>(name),
      'status': serializer.toJson<String>(status),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'dateDebut': serializer.toJson<DateTime?>(dateDebut),
      'dateFin': serializer.toJson<DateTime?>(dateFin),
      'dureeHeures': serializer.toJson<double?>(dureeHeures),
      'vehicleId': serializer.toJson<int?>(vehicleId),
      'voyageId': serializer.toJson<int?>(voyageId),
      'chauffeurId': serializer.toJson<int?>(chauffeurId),
      'transporteurId': serializer.toJson<int?>(transporteurId),
      'convoyeurIds': serializer.toJson<String?>(convoyeurIds),
      'modeTransport': serializer.toJson<String?>(modeTransport),
      'activiteType': serializer.toJson<String?>(activiteType),
      'cargaisonId': serializer.toJson<int?>(cargaisonId),
      'conteneurId': serializer.toJson<int?>(conteneurId),
      'agenceDepartIds': serializer.toJson<String?>(agenceDepartIds),
      'zoneDepartIds': serializer.toJson<String?>(zoneDepartIds),
      'agenceArriveeIds': serializer.toJson<String?>(agenceArriveeIds),
      'zoneArriveeIds': serializer.toJson<String?>(zoneArriveeIds),
      'contactDepartIds': serializer.toJson<String?>(contactDepartIds),
      'contactArriveeIds': serializer.toJson<String?>(contactArriveeIds),
      'planningPriority': serializer.toJson<String?>(planningPriority),
      'motif': serializer.toJson<String?>(motif),
      'notesPlanification': serializer.toJson<String?>(notesPlanification),
      'revenuPrevisionnelMission': serializer.toJson<double?>(
        revenuPrevisionnelMission,
      ),
      'coutPrevisionnelMission': serializer.toJson<double?>(
        coutPrevisionnelMission,
      ),
      'synchronise': serializer.toJson<bool>(synchronise),
      'active': serializer.toJson<bool>(active),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ReservationData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    String? name,
    String? status,
    Value<DateTime?> writeDate = const Value.absent(),
    Value<DateTime?> dateDebut = const Value.absent(),
    Value<DateTime?> dateFin = const Value.absent(),
    Value<double?> dureeHeures = const Value.absent(),
    Value<int?> vehicleId = const Value.absent(),
    Value<int?> voyageId = const Value.absent(),
    Value<int?> chauffeurId = const Value.absent(),
    Value<int?> transporteurId = const Value.absent(),
    Value<String?> convoyeurIds = const Value.absent(),
    Value<String?> modeTransport = const Value.absent(),
    Value<String?> activiteType = const Value.absent(),
    Value<int?> cargaisonId = const Value.absent(),
    Value<int?> conteneurId = const Value.absent(),
    Value<String?> agenceDepartIds = const Value.absent(),
    Value<String?> zoneDepartIds = const Value.absent(),
    Value<String?> agenceArriveeIds = const Value.absent(),
    Value<String?> zoneArriveeIds = const Value.absent(),
    Value<String?> contactDepartIds = const Value.absent(),
    Value<String?> contactArriveeIds = const Value.absent(),
    Value<String?> planningPriority = const Value.absent(),
    Value<String?> motif = const Value.absent(),
    Value<String?> notesPlanification = const Value.absent(),
    Value<double?> revenuPrevisionnelMission = const Value.absent(),
    Value<double?> coutPrevisionnelMission = const Value.absent(),
    bool? synchronise,
    bool? active,
    Value<String?> notes = const Value.absent(),
  }) => ReservationData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    name: name ?? this.name,
    status: status ?? this.status,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    dateDebut: dateDebut.present ? dateDebut.value : this.dateDebut,
    dateFin: dateFin.present ? dateFin.value : this.dateFin,
    dureeHeures: dureeHeures.present ? dureeHeures.value : this.dureeHeures,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    voyageId: voyageId.present ? voyageId.value : this.voyageId,
    chauffeurId: chauffeurId.present ? chauffeurId.value : this.chauffeurId,
    transporteurId: transporteurId.present
        ? transporteurId.value
        : this.transporteurId,
    convoyeurIds: convoyeurIds.present ? convoyeurIds.value : this.convoyeurIds,
    modeTransport: modeTransport.present
        ? modeTransport.value
        : this.modeTransport,
    activiteType: activiteType.present ? activiteType.value : this.activiteType,
    cargaisonId: cargaisonId.present ? cargaisonId.value : this.cargaisonId,
    conteneurId: conteneurId.present ? conteneurId.value : this.conteneurId,
    agenceDepartIds: agenceDepartIds.present
        ? agenceDepartIds.value
        : this.agenceDepartIds,
    zoneDepartIds: zoneDepartIds.present
        ? zoneDepartIds.value
        : this.zoneDepartIds,
    agenceArriveeIds: agenceArriveeIds.present
        ? agenceArriveeIds.value
        : this.agenceArriveeIds,
    zoneArriveeIds: zoneArriveeIds.present
        ? zoneArriveeIds.value
        : this.zoneArriveeIds,
    contactDepartIds: contactDepartIds.present
        ? contactDepartIds.value
        : this.contactDepartIds,
    contactArriveeIds: contactArriveeIds.present
        ? contactArriveeIds.value
        : this.contactArriveeIds,
    planningPriority: planningPriority.present
        ? planningPriority.value
        : this.planningPriority,
    motif: motif.present ? motif.value : this.motif,
    notesPlanification: notesPlanification.present
        ? notesPlanification.value
        : this.notesPlanification,
    revenuPrevisionnelMission: revenuPrevisionnelMission.present
        ? revenuPrevisionnelMission.value
        : this.revenuPrevisionnelMission,
    coutPrevisionnelMission: coutPrevisionnelMission.present
        ? coutPrevisionnelMission.value
        : this.coutPrevisionnelMission,
    synchronise: synchronise ?? this.synchronise,
    active: active ?? this.active,
    notes: notes.present ? notes.value : this.notes,
  );
  ReservationData copyWithCompanion(ReservationsCompanion data) {
    return ReservationData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      name: data.name.present ? data.name.value : this.name,
      status: data.status.present ? data.status.value : this.status,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      dateDebut: data.dateDebut.present ? data.dateDebut.value : this.dateDebut,
      dateFin: data.dateFin.present ? data.dateFin.value : this.dateFin,
      dureeHeures: data.dureeHeures.present
          ? data.dureeHeures.value
          : this.dureeHeures,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      chauffeurId: data.chauffeurId.present
          ? data.chauffeurId.value
          : this.chauffeurId,
      transporteurId: data.transporteurId.present
          ? data.transporteurId.value
          : this.transporteurId,
      convoyeurIds: data.convoyeurIds.present
          ? data.convoyeurIds.value
          : this.convoyeurIds,
      modeTransport: data.modeTransport.present
          ? data.modeTransport.value
          : this.modeTransport,
      activiteType: data.activiteType.present
          ? data.activiteType.value
          : this.activiteType,
      cargaisonId: data.cargaisonId.present
          ? data.cargaisonId.value
          : this.cargaisonId,
      conteneurId: data.conteneurId.present
          ? data.conteneurId.value
          : this.conteneurId,
      agenceDepartIds: data.agenceDepartIds.present
          ? data.agenceDepartIds.value
          : this.agenceDepartIds,
      zoneDepartIds: data.zoneDepartIds.present
          ? data.zoneDepartIds.value
          : this.zoneDepartIds,
      agenceArriveeIds: data.agenceArriveeIds.present
          ? data.agenceArriveeIds.value
          : this.agenceArriveeIds,
      zoneArriveeIds: data.zoneArriveeIds.present
          ? data.zoneArriveeIds.value
          : this.zoneArriveeIds,
      contactDepartIds: data.contactDepartIds.present
          ? data.contactDepartIds.value
          : this.contactDepartIds,
      contactArriveeIds: data.contactArriveeIds.present
          ? data.contactArriveeIds.value
          : this.contactArriveeIds,
      planningPriority: data.planningPriority.present
          ? data.planningPriority.value
          : this.planningPriority,
      motif: data.motif.present ? data.motif.value : this.motif,
      notesPlanification: data.notesPlanification.present
          ? data.notesPlanification.value
          : this.notesPlanification,
      revenuPrevisionnelMission: data.revenuPrevisionnelMission.present
          ? data.revenuPrevisionnelMission.value
          : this.revenuPrevisionnelMission,
      coutPrevisionnelMission: data.coutPrevisionnelMission.present
          ? data.coutPrevisionnelMission.value
          : this.coutPrevisionnelMission,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      active: data.active.present ? data.active.value : this.active,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReservationData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('writeDate: $writeDate, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('dureeHeures: $dureeHeures, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('voyageId: $voyageId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('transporteurId: $transporteurId, ')
          ..write('convoyeurIds: $convoyeurIds, ')
          ..write('modeTransport: $modeTransport, ')
          ..write('activiteType: $activiteType, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('conteneurId: $conteneurId, ')
          ..write('agenceDepartIds: $agenceDepartIds, ')
          ..write('zoneDepartIds: $zoneDepartIds, ')
          ..write('agenceArriveeIds: $agenceArriveeIds, ')
          ..write('zoneArriveeIds: $zoneArriveeIds, ')
          ..write('contactDepartIds: $contactDepartIds, ')
          ..write('contactArriveeIds: $contactArriveeIds, ')
          ..write('planningPriority: $planningPriority, ')
          ..write('motif: $motif, ')
          ..write('notesPlanification: $notesPlanification, ')
          ..write('revenuPrevisionnelMission: $revenuPrevisionnelMission, ')
          ..write('coutPrevisionnelMission: $coutPrevisionnelMission, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    localUuid,
    serverId,
    name,
    status,
    writeDate,
    dateDebut,
    dateFin,
    dureeHeures,
    vehicleId,
    voyageId,
    chauffeurId,
    transporteurId,
    convoyeurIds,
    modeTransport,
    activiteType,
    cargaisonId,
    conteneurId,
    agenceDepartIds,
    zoneDepartIds,
    agenceArriveeIds,
    zoneArriveeIds,
    contactDepartIds,
    contactArriveeIds,
    planningPriority,
    motif,
    notesPlanification,
    revenuPrevisionnelMission,
    coutPrevisionnelMission,
    synchronise,
    active,
    notes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReservationData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.name == this.name &&
          other.status == this.status &&
          other.writeDate == this.writeDate &&
          other.dateDebut == this.dateDebut &&
          other.dateFin == this.dateFin &&
          other.dureeHeures == this.dureeHeures &&
          other.vehicleId == this.vehicleId &&
          other.voyageId == this.voyageId &&
          other.chauffeurId == this.chauffeurId &&
          other.transporteurId == this.transporteurId &&
          other.convoyeurIds == this.convoyeurIds &&
          other.modeTransport == this.modeTransport &&
          other.activiteType == this.activiteType &&
          other.cargaisonId == this.cargaisonId &&
          other.conteneurId == this.conteneurId &&
          other.agenceDepartIds == this.agenceDepartIds &&
          other.zoneDepartIds == this.zoneDepartIds &&
          other.agenceArriveeIds == this.agenceArriveeIds &&
          other.zoneArriveeIds == this.zoneArriveeIds &&
          other.contactDepartIds == this.contactDepartIds &&
          other.contactArriveeIds == this.contactArriveeIds &&
          other.planningPriority == this.planningPriority &&
          other.motif == this.motif &&
          other.notesPlanification == this.notesPlanification &&
          other.revenuPrevisionnelMission == this.revenuPrevisionnelMission &&
          other.coutPrevisionnelMission == this.coutPrevisionnelMission &&
          other.synchronise == this.synchronise &&
          other.active == this.active &&
          other.notes == this.notes);
}

class ReservationsCompanion extends UpdateCompanion<ReservationData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<String> name;
  final Value<String> status;
  final Value<DateTime?> writeDate;
  final Value<DateTime?> dateDebut;
  final Value<DateTime?> dateFin;
  final Value<double?> dureeHeures;
  final Value<int?> vehicleId;
  final Value<int?> voyageId;
  final Value<int?> chauffeurId;
  final Value<int?> transporteurId;
  final Value<String?> convoyeurIds;
  final Value<String?> modeTransport;
  final Value<String?> activiteType;
  final Value<int?> cargaisonId;
  final Value<int?> conteneurId;
  final Value<String?> agenceDepartIds;
  final Value<String?> zoneDepartIds;
  final Value<String?> agenceArriveeIds;
  final Value<String?> zoneArriveeIds;
  final Value<String?> contactDepartIds;
  final Value<String?> contactArriveeIds;
  final Value<String?> planningPriority;
  final Value<String?> motif;
  final Value<String?> notesPlanification;
  final Value<double?> revenuPrevisionnelMission;
  final Value<double?> coutPrevisionnelMission;
  final Value<bool> synchronise;
  final Value<bool> active;
  final Value<String?> notes;
  const ReservationsCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.name = const Value.absent(),
    this.status = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.dateDebut = const Value.absent(),
    this.dateFin = const Value.absent(),
    this.dureeHeures = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    this.transporteurId = const Value.absent(),
    this.convoyeurIds = const Value.absent(),
    this.modeTransport = const Value.absent(),
    this.activiteType = const Value.absent(),
    this.cargaisonId = const Value.absent(),
    this.conteneurId = const Value.absent(),
    this.agenceDepartIds = const Value.absent(),
    this.zoneDepartIds = const Value.absent(),
    this.agenceArriveeIds = const Value.absent(),
    this.zoneArriveeIds = const Value.absent(),
    this.contactDepartIds = const Value.absent(),
    this.contactArriveeIds = const Value.absent(),
    this.planningPriority = const Value.absent(),
    this.motif = const Value.absent(),
    this.notesPlanification = const Value.absent(),
    this.revenuPrevisionnelMission = const Value.absent(),
    this.coutPrevisionnelMission = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ReservationsCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    required String name,
    required String status,
    this.writeDate = const Value.absent(),
    this.dateDebut = const Value.absent(),
    this.dateFin = const Value.absent(),
    this.dureeHeures = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.chauffeurId = const Value.absent(),
    this.transporteurId = const Value.absent(),
    this.convoyeurIds = const Value.absent(),
    this.modeTransport = const Value.absent(),
    this.activiteType = const Value.absent(),
    this.cargaisonId = const Value.absent(),
    this.conteneurId = const Value.absent(),
    this.agenceDepartIds = const Value.absent(),
    this.zoneDepartIds = const Value.absent(),
    this.agenceArriveeIds = const Value.absent(),
    this.zoneArriveeIds = const Value.absent(),
    this.contactDepartIds = const Value.absent(),
    this.contactArriveeIds = const Value.absent(),
    this.planningPriority = const Value.absent(),
    this.motif = const Value.absent(),
    this.notesPlanification = const Value.absent(),
    this.revenuPrevisionnelMission = const Value.absent(),
    this.coutPrevisionnelMission = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       status = Value(status);
  static Insertable<ReservationData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<String>? name,
    Expression<String>? status,
    Expression<DateTime>? writeDate,
    Expression<DateTime>? dateDebut,
    Expression<DateTime>? dateFin,
    Expression<double>? dureeHeures,
    Expression<int>? vehicleId,
    Expression<int>? voyageId,
    Expression<int>? chauffeurId,
    Expression<int>? transporteurId,
    Expression<String>? convoyeurIds,
    Expression<String>? modeTransport,
    Expression<String>? activiteType,
    Expression<int>? cargaisonId,
    Expression<int>? conteneurId,
    Expression<String>? agenceDepartIds,
    Expression<String>? zoneDepartIds,
    Expression<String>? agenceArriveeIds,
    Expression<String>? zoneArriveeIds,
    Expression<String>? contactDepartIds,
    Expression<String>? contactArriveeIds,
    Expression<String>? planningPriority,
    Expression<String>? motif,
    Expression<String>? notesPlanification,
    Expression<double>? revenuPrevisionnelMission,
    Expression<double>? coutPrevisionnelMission,
    Expression<bool>? synchronise,
    Expression<bool>? active,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (writeDate != null) 'write_date': writeDate,
      if (dateDebut != null) 'date_debut': dateDebut,
      if (dateFin != null) 'date_fin': dateFin,
      if (dureeHeures != null) 'duree_heures': dureeHeures,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (voyageId != null) 'voyage_id': voyageId,
      if (chauffeurId != null) 'chauffeur_id': chauffeurId,
      if (transporteurId != null) 'transporteur_id': transporteurId,
      if (convoyeurIds != null) 'convoyeur_ids': convoyeurIds,
      if (modeTransport != null) 'mode_transport': modeTransport,
      if (activiteType != null) 'activite_type': activiteType,
      if (cargaisonId != null) 'cargaison_id': cargaisonId,
      if (conteneurId != null) 'conteneur_id': conteneurId,
      if (agenceDepartIds != null) 'agence_depart_ids': agenceDepartIds,
      if (zoneDepartIds != null) 'zone_depart_ids': zoneDepartIds,
      if (agenceArriveeIds != null) 'agence_arrivee_ids': agenceArriveeIds,
      if (zoneArriveeIds != null) 'zone_arrivee_ids': zoneArriveeIds,
      if (contactDepartIds != null) 'contact_depart_ids': contactDepartIds,
      if (contactArriveeIds != null) 'contact_arrivee_ids': contactArriveeIds,
      if (planningPriority != null) 'planning_priority': planningPriority,
      if (motif != null) 'motif': motif,
      if (notesPlanification != null) 'notes_planification': notesPlanification,
      if (revenuPrevisionnelMission != null)
        'revenu_previsionnel_mission': revenuPrevisionnelMission,
      if (coutPrevisionnelMission != null)
        'cout_previsionnel_mission': coutPrevisionnelMission,
      if (synchronise != null) 'synchronise': synchronise,
      if (active != null) 'active': active,
      if (notes != null) 'notes': notes,
    });
  }

  ReservationsCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<String>? name,
    Value<String>? status,
    Value<DateTime?>? writeDate,
    Value<DateTime?>? dateDebut,
    Value<DateTime?>? dateFin,
    Value<double?>? dureeHeures,
    Value<int?>? vehicleId,
    Value<int?>? voyageId,
    Value<int?>? chauffeurId,
    Value<int?>? transporteurId,
    Value<String?>? convoyeurIds,
    Value<String?>? modeTransport,
    Value<String?>? activiteType,
    Value<int?>? cargaisonId,
    Value<int?>? conteneurId,
    Value<String?>? agenceDepartIds,
    Value<String?>? zoneDepartIds,
    Value<String?>? agenceArriveeIds,
    Value<String?>? zoneArriveeIds,
    Value<String?>? contactDepartIds,
    Value<String?>? contactArriveeIds,
    Value<String?>? planningPriority,
    Value<String?>? motif,
    Value<String?>? notesPlanification,
    Value<double?>? revenuPrevisionnelMission,
    Value<double?>? coutPrevisionnelMission,
    Value<bool>? synchronise,
    Value<bool>? active,
    Value<String?>? notes,
  }) {
    return ReservationsCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      name: name ?? this.name,
      status: status ?? this.status,
      writeDate: writeDate ?? this.writeDate,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      dureeHeures: dureeHeures ?? this.dureeHeures,
      vehicleId: vehicleId ?? this.vehicleId,
      voyageId: voyageId ?? this.voyageId,
      chauffeurId: chauffeurId ?? this.chauffeurId,
      transporteurId: transporteurId ?? this.transporteurId,
      convoyeurIds: convoyeurIds ?? this.convoyeurIds,
      modeTransport: modeTransport ?? this.modeTransport,
      activiteType: activiteType ?? this.activiteType,
      cargaisonId: cargaisonId ?? this.cargaisonId,
      conteneurId: conteneurId ?? this.conteneurId,
      agenceDepartIds: agenceDepartIds ?? this.agenceDepartIds,
      zoneDepartIds: zoneDepartIds ?? this.zoneDepartIds,
      agenceArriveeIds: agenceArriveeIds ?? this.agenceArriveeIds,
      zoneArriveeIds: zoneArriveeIds ?? this.zoneArriveeIds,
      contactDepartIds: contactDepartIds ?? this.contactDepartIds,
      contactArriveeIds: contactArriveeIds ?? this.contactArriveeIds,
      planningPriority: planningPriority ?? this.planningPriority,
      motif: motif ?? this.motif,
      notesPlanification: notesPlanification ?? this.notesPlanification,
      revenuPrevisionnelMission:
          revenuPrevisionnelMission ?? this.revenuPrevisionnelMission,
      coutPrevisionnelMission:
          coutPrevisionnelMission ?? this.coutPrevisionnelMission,
      synchronise: synchronise ?? this.synchronise,
      active: active ?? this.active,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (dateDebut.present) {
      map['date_debut'] = Variable<DateTime>(dateDebut.value);
    }
    if (dateFin.present) {
      map['date_fin'] = Variable<DateTime>(dateFin.value);
    }
    if (dureeHeures.present) {
      map['duree_heures'] = Variable<double>(dureeHeures.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (chauffeurId.present) {
      map['chauffeur_id'] = Variable<int>(chauffeurId.value);
    }
    if (transporteurId.present) {
      map['transporteur_id'] = Variable<int>(transporteurId.value);
    }
    if (convoyeurIds.present) {
      map['convoyeur_ids'] = Variable<String>(convoyeurIds.value);
    }
    if (modeTransport.present) {
      map['mode_transport'] = Variable<String>(modeTransport.value);
    }
    if (activiteType.present) {
      map['activite_type'] = Variable<String>(activiteType.value);
    }
    if (cargaisonId.present) {
      map['cargaison_id'] = Variable<int>(cargaisonId.value);
    }
    if (conteneurId.present) {
      map['conteneur_id'] = Variable<int>(conteneurId.value);
    }
    if (agenceDepartIds.present) {
      map['agence_depart_ids'] = Variable<String>(agenceDepartIds.value);
    }
    if (zoneDepartIds.present) {
      map['zone_depart_ids'] = Variable<String>(zoneDepartIds.value);
    }
    if (agenceArriveeIds.present) {
      map['agence_arrivee_ids'] = Variable<String>(agenceArriveeIds.value);
    }
    if (zoneArriveeIds.present) {
      map['zone_arrivee_ids'] = Variable<String>(zoneArriveeIds.value);
    }
    if (contactDepartIds.present) {
      map['contact_depart_ids'] = Variable<String>(contactDepartIds.value);
    }
    if (contactArriveeIds.present) {
      map['contact_arrivee_ids'] = Variable<String>(contactArriveeIds.value);
    }
    if (planningPriority.present) {
      map['planning_priority'] = Variable<String>(planningPriority.value);
    }
    if (motif.present) {
      map['motif'] = Variable<String>(motif.value);
    }
    if (notesPlanification.present) {
      map['notes_planification'] = Variable<String>(notesPlanification.value);
    }
    if (revenuPrevisionnelMission.present) {
      map['revenu_previsionnel_mission'] = Variable<double>(
        revenuPrevisionnelMission.value,
      );
    }
    if (coutPrevisionnelMission.present) {
      map['cout_previsionnel_mission'] = Variable<double>(
        coutPrevisionnelMission.value,
      );
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReservationsCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('writeDate: $writeDate, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('dureeHeures: $dureeHeures, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('voyageId: $voyageId, ')
          ..write('chauffeurId: $chauffeurId, ')
          ..write('transporteurId: $transporteurId, ')
          ..write('convoyeurIds: $convoyeurIds, ')
          ..write('modeTransport: $modeTransport, ')
          ..write('activiteType: $activiteType, ')
          ..write('cargaisonId: $cargaisonId, ')
          ..write('conteneurId: $conteneurId, ')
          ..write('agenceDepartIds: $agenceDepartIds, ')
          ..write('zoneDepartIds: $zoneDepartIds, ')
          ..write('agenceArriveeIds: $agenceArriveeIds, ')
          ..write('zoneArriveeIds: $zoneArriveeIds, ')
          ..write('contactDepartIds: $contactDepartIds, ')
          ..write('contactArriveeIds: $contactArriveeIds, ')
          ..write('planningPriority: $planningPriority, ')
          ..write('motif: $motif, ')
          ..write('notesPlanification: $notesPlanification, ')
          ..write('revenuPrevisionnelMission: $revenuPrevisionnelMission, ')
          ..write('coutPrevisionnelMission: $coutPrevisionnelMission, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ChargementsTable extends Chargements
    with TableInfo<$ChargementsTable, ChargementData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChargementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES voyages (id)',
    ),
  );
  static const VerificationMeta _produitMeta = const VerificationMeta(
    'produit',
  );
  @override
  late final GeneratedColumn<String> produit = GeneratedColumn<String>(
    'produit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantiteMeta = const VerificationMeta(
    'quantite',
  );
  @override
  late final GeneratedColumn<double> quantite = GeneratedColumn<double>(
    'quantite',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uniteMeta = const VerificationMeta('unite');
  @override
  late final GeneratedColumn<String> unite = GeneratedColumn<String>(
    'unite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateChargementMeta = const VerificationMeta(
    'dateChargement',
  );
  @override
  late final GeneratedColumn<DateTime> dateChargement =
      GeneratedColumn<DateTime>(
        'date_chargement',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lieuMeta = const VerificationMeta('lieu');
  @override
  late final GeneratedColumn<String> lieu = GeneratedColumn<String>(
    'lieu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    produit,
    quantite,
    unite,
    dateChargement,
    lieu,
    synchronise,
    notes,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chargements';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChargementData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voyageIdMeta);
    }
    if (data.containsKey('produit')) {
      context.handle(
        _produitMeta,
        produit.isAcceptableOrUnknown(data['produit']!, _produitMeta),
      );
    } else if (isInserting) {
      context.missing(_produitMeta);
    }
    if (data.containsKey('quantite')) {
      context.handle(
        _quantiteMeta,
        quantite.isAcceptableOrUnknown(data['quantite']!, _quantiteMeta),
      );
    } else if (isInserting) {
      context.missing(_quantiteMeta);
    }
    if (data.containsKey('unite')) {
      context.handle(
        _uniteMeta,
        unite.isAcceptableOrUnknown(data['unite']!, _uniteMeta),
      );
    } else if (isInserting) {
      context.missing(_uniteMeta);
    }
    if (data.containsKey('date_chargement')) {
      context.handle(
        _dateChargementMeta,
        dateChargement.isAcceptableOrUnknown(
          data['date_chargement']!,
          _dateChargementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateChargementMeta);
    }
    if (data.containsKey('lieu')) {
      context.handle(
        _lieuMeta,
        lieu.isAcceptableOrUnknown(data['lieu']!, _lieuMeta),
      );
    } else if (isInserting) {
      context.missing(_lieuMeta);
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChargementData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChargementData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      )!,
      produit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produit'],
      )!,
      quantite: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantite'],
      )!,
      unite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unite'],
      )!,
      dateChargement: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_chargement'],
      )!,
      lieu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lieu'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $ChargementsTable createAlias(String alias) {
    return $ChargementsTable(attachedDatabase, alias);
  }
}

class ChargementData extends DataClass implements Insertable<ChargementData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final int voyageId;
  final String produit;
  final double quantite;
  final String unite;
  final DateTime dateChargement;
  final String lieu;
  final bool synchronise;
  final String? notes;
  final bool active;
  const ChargementData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    required this.voyageId,
    required this.produit,
    required this.quantite,
    required this.unite,
    required this.dateChargement,
    required this.lieu,
    required this.synchronise,
    this.notes,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    map['voyage_id'] = Variable<int>(voyageId);
    map['produit'] = Variable<String>(produit);
    map['quantite'] = Variable<double>(quantite);
    map['unite'] = Variable<String>(unite);
    map['date_chargement'] = Variable<DateTime>(dateChargement);
    map['lieu'] = Variable<String>(lieu);
    map['synchronise'] = Variable<bool>(synchronise);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['active'] = Variable<bool>(active);
    return map;
  }

  ChargementsCompanion toCompanion(bool nullToAbsent) {
    return ChargementsCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      voyageId: Value(voyageId),
      produit: Value(produit),
      quantite: Value(quantite),
      unite: Value(unite),
      dateChargement: Value(dateChargement),
      lieu: Value(lieu),
      synchronise: Value(synchronise),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      active: Value(active),
    );
  }

  factory ChargementData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChargementData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      voyageId: serializer.fromJson<int>(json['voyageId']),
      produit: serializer.fromJson<String>(json['produit']),
      quantite: serializer.fromJson<double>(json['quantite']),
      unite: serializer.fromJson<String>(json['unite']),
      dateChargement: serializer.fromJson<DateTime>(json['dateChargement']),
      lieu: serializer.fromJson<String>(json['lieu']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      notes: serializer.fromJson<String?>(json['notes']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'voyageId': serializer.toJson<int>(voyageId),
      'produit': serializer.toJson<String>(produit),
      'quantite': serializer.toJson<double>(quantite),
      'unite': serializer.toJson<String>(unite),
      'dateChargement': serializer.toJson<DateTime>(dateChargement),
      'lieu': serializer.toJson<String>(lieu),
      'synchronise': serializer.toJson<bool>(synchronise),
      'notes': serializer.toJson<String?>(notes),
      'active': serializer.toJson<bool>(active),
    };
  }

  ChargementData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    int? voyageId,
    String? produit,
    double? quantite,
    String? unite,
    DateTime? dateChargement,
    String? lieu,
    bool? synchronise,
    Value<String?> notes = const Value.absent(),
    bool? active,
  }) => ChargementData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    voyageId: voyageId ?? this.voyageId,
    produit: produit ?? this.produit,
    quantite: quantite ?? this.quantite,
    unite: unite ?? this.unite,
    dateChargement: dateChargement ?? this.dateChargement,
    lieu: lieu ?? this.lieu,
    synchronise: synchronise ?? this.synchronise,
    notes: notes.present ? notes.value : this.notes,
    active: active ?? this.active,
  );
  ChargementData copyWithCompanion(ChargementsCompanion data) {
    return ChargementData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      produit: data.produit.present ? data.produit.value : this.produit,
      quantite: data.quantite.present ? data.quantite.value : this.quantite,
      unite: data.unite.present ? data.unite.value : this.unite,
      dateChargement: data.dateChargement.present
          ? data.dateChargement.value
          : this.dateChargement,
      lieu: data.lieu.present ? data.lieu.value : this.lieu,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      notes: data.notes.present ? data.notes.value : this.notes,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChargementData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('produit: $produit, ')
          ..write('quantite: $quantite, ')
          ..write('unite: $unite, ')
          ..write('dateChargement: $dateChargement, ')
          ..write('lieu: $lieu, ')
          ..write('synchronise: $synchronise, ')
          ..write('notes: $notes, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    produit,
    quantite,
    unite,
    dateChargement,
    lieu,
    synchronise,
    notes,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChargementData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.voyageId == this.voyageId &&
          other.produit == this.produit &&
          other.quantite == this.quantite &&
          other.unite == this.unite &&
          other.dateChargement == this.dateChargement &&
          other.lieu == this.lieu &&
          other.synchronise == this.synchronise &&
          other.notes == this.notes &&
          other.active == this.active);
}

class ChargementsCompanion extends UpdateCompanion<ChargementData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<int> voyageId;
  final Value<String> produit;
  final Value<double> quantite;
  final Value<String> unite;
  final Value<DateTime> dateChargement;
  final Value<String> lieu;
  final Value<bool> synchronise;
  final Value<String?> notes;
  final Value<bool> active;
  const ChargementsCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.produit = const Value.absent(),
    this.quantite = const Value.absent(),
    this.unite = const Value.absent(),
    this.dateChargement = const Value.absent(),
    this.lieu = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.notes = const Value.absent(),
    this.active = const Value.absent(),
  });
  ChargementsCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    required int voyageId,
    required String produit,
    required double quantite,
    required String unite,
    required DateTime dateChargement,
    required String lieu,
    this.synchronise = const Value.absent(),
    this.notes = const Value.absent(),
    this.active = const Value.absent(),
  }) : voyageId = Value(voyageId),
       produit = Value(produit),
       quantite = Value(quantite),
       unite = Value(unite),
       dateChargement = Value(dateChargement),
       lieu = Value(lieu);
  static Insertable<ChargementData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<int>? voyageId,
    Expression<String>? produit,
    Expression<double>? quantite,
    Expression<String>? unite,
    Expression<DateTime>? dateChargement,
    Expression<String>? lieu,
    Expression<bool>? synchronise,
    Expression<String>? notes,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (voyageId != null) 'voyage_id': voyageId,
      if (produit != null) 'produit': produit,
      if (quantite != null) 'quantite': quantite,
      if (unite != null) 'unite': unite,
      if (dateChargement != null) 'date_chargement': dateChargement,
      if (lieu != null) 'lieu': lieu,
      if (synchronise != null) 'synchronise': synchronise,
      if (notes != null) 'notes': notes,
      if (active != null) 'active': active,
    });
  }

  ChargementsCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<int>? voyageId,
    Value<String>? produit,
    Value<double>? quantite,
    Value<String>? unite,
    Value<DateTime>? dateChargement,
    Value<String>? lieu,
    Value<bool>? synchronise,
    Value<String?>? notes,
    Value<bool>? active,
  }) {
    return ChargementsCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      produit: produit ?? this.produit,
      quantite: quantite ?? this.quantite,
      unite: unite ?? this.unite,
      dateChargement: dateChargement ?? this.dateChargement,
      lieu: lieu ?? this.lieu,
      synchronise: synchronise ?? this.synchronise,
      notes: notes ?? this.notes,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (produit.present) {
      map['produit'] = Variable<String>(produit.value);
    }
    if (quantite.present) {
      map['quantite'] = Variable<double>(quantite.value);
    }
    if (unite.present) {
      map['unite'] = Variable<String>(unite.value);
    }
    if (dateChargement.present) {
      map['date_chargement'] = Variable<DateTime>(dateChargement.value);
    }
    if (lieu.present) {
      map['lieu'] = Variable<String>(lieu.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChargementsCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('produit: $produit, ')
          ..write('quantite: $quantite, ')
          ..write('unite: $unite, ')
          ..write('dateChargement: $dateChargement, ')
          ..write('lieu: $lieu, ')
          ..write('synchronise: $synchronise, ')
          ..write('notes: $notes, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $DechargementsTable extends Dechargements
    with TableInfo<$DechargementsTable, DechargementData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DechargementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES voyages (id)',
    ),
  );
  static const VerificationMeta _produitMeta = const VerificationMeta(
    'produit',
  );
  @override
  late final GeneratedColumn<String> produit = GeneratedColumn<String>(
    'produit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantiteMeta = const VerificationMeta(
    'quantite',
  );
  @override
  late final GeneratedColumn<double> quantite = GeneratedColumn<double>(
    'quantite',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uniteMeta = const VerificationMeta('unite');
  @override
  late final GeneratedColumn<String> unite = GeneratedColumn<String>(
    'unite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateDechargementMeta = const VerificationMeta(
    'dateDechargement',
  );
  @override
  late final GeneratedColumn<DateTime> dateDechargement =
      GeneratedColumn<DateTime>(
        'date_dechargement',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lieuMeta = const VerificationMeta('lieu');
  @override
  late final GeneratedColumn<String> lieu = GeneratedColumn<String>(
    'lieu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    produit,
    quantite,
    unite,
    dateDechargement,
    lieu,
    synchronise,
    notes,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dechargements';
  @override
  VerificationContext validateIntegrity(
    Insertable<DechargementData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voyageIdMeta);
    }
    if (data.containsKey('produit')) {
      context.handle(
        _produitMeta,
        produit.isAcceptableOrUnknown(data['produit']!, _produitMeta),
      );
    } else if (isInserting) {
      context.missing(_produitMeta);
    }
    if (data.containsKey('quantite')) {
      context.handle(
        _quantiteMeta,
        quantite.isAcceptableOrUnknown(data['quantite']!, _quantiteMeta),
      );
    } else if (isInserting) {
      context.missing(_quantiteMeta);
    }
    if (data.containsKey('unite')) {
      context.handle(
        _uniteMeta,
        unite.isAcceptableOrUnknown(data['unite']!, _uniteMeta),
      );
    } else if (isInserting) {
      context.missing(_uniteMeta);
    }
    if (data.containsKey('date_dechargement')) {
      context.handle(
        _dateDechargementMeta,
        dateDechargement.isAcceptableOrUnknown(
          data['date_dechargement']!,
          _dateDechargementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateDechargementMeta);
    }
    if (data.containsKey('lieu')) {
      context.handle(
        _lieuMeta,
        lieu.isAcceptableOrUnknown(data['lieu']!, _lieuMeta),
      );
    } else if (isInserting) {
      context.missing(_lieuMeta);
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DechargementData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DechargementData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      )!,
      produit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produit'],
      )!,
      quantite: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantite'],
      )!,
      unite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unite'],
      )!,
      dateDechargement: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_dechargement'],
      )!,
      lieu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lieu'],
      )!,
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $DechargementsTable createAlias(String alias) {
    return $DechargementsTable(attachedDatabase, alias);
  }
}

class DechargementData extends DataClass
    implements Insertable<DechargementData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final int voyageId;
  final String produit;
  final double quantite;
  final String unite;
  final DateTime dateDechargement;
  final String lieu;
  final bool synchronise;
  final String? notes;
  final bool active;
  const DechargementData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    required this.voyageId,
    required this.produit,
    required this.quantite,
    required this.unite,
    required this.dateDechargement,
    required this.lieu,
    required this.synchronise,
    this.notes,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    map['voyage_id'] = Variable<int>(voyageId);
    map['produit'] = Variable<String>(produit);
    map['quantite'] = Variable<double>(quantite);
    map['unite'] = Variable<String>(unite);
    map['date_dechargement'] = Variable<DateTime>(dateDechargement);
    map['lieu'] = Variable<String>(lieu);
    map['synchronise'] = Variable<bool>(synchronise);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['active'] = Variable<bool>(active);
    return map;
  }

  DechargementsCompanion toCompanion(bool nullToAbsent) {
    return DechargementsCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      voyageId: Value(voyageId),
      produit: Value(produit),
      quantite: Value(quantite),
      unite: Value(unite),
      dateDechargement: Value(dateDechargement),
      lieu: Value(lieu),
      synchronise: Value(synchronise),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      active: Value(active),
    );
  }

  factory DechargementData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DechargementData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      voyageId: serializer.fromJson<int>(json['voyageId']),
      produit: serializer.fromJson<String>(json['produit']),
      quantite: serializer.fromJson<double>(json['quantite']),
      unite: serializer.fromJson<String>(json['unite']),
      dateDechargement: serializer.fromJson<DateTime>(json['dateDechargement']),
      lieu: serializer.fromJson<String>(json['lieu']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      notes: serializer.fromJson<String?>(json['notes']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'voyageId': serializer.toJson<int>(voyageId),
      'produit': serializer.toJson<String>(produit),
      'quantite': serializer.toJson<double>(quantite),
      'unite': serializer.toJson<String>(unite),
      'dateDechargement': serializer.toJson<DateTime>(dateDechargement),
      'lieu': serializer.toJson<String>(lieu),
      'synchronise': serializer.toJson<bool>(synchronise),
      'notes': serializer.toJson<String?>(notes),
      'active': serializer.toJson<bool>(active),
    };
  }

  DechargementData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    int? voyageId,
    String? produit,
    double? quantite,
    String? unite,
    DateTime? dateDechargement,
    String? lieu,
    bool? synchronise,
    Value<String?> notes = const Value.absent(),
    bool? active,
  }) => DechargementData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    voyageId: voyageId ?? this.voyageId,
    produit: produit ?? this.produit,
    quantite: quantite ?? this.quantite,
    unite: unite ?? this.unite,
    dateDechargement: dateDechargement ?? this.dateDechargement,
    lieu: lieu ?? this.lieu,
    synchronise: synchronise ?? this.synchronise,
    notes: notes.present ? notes.value : this.notes,
    active: active ?? this.active,
  );
  DechargementData copyWithCompanion(DechargementsCompanion data) {
    return DechargementData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      produit: data.produit.present ? data.produit.value : this.produit,
      quantite: data.quantite.present ? data.quantite.value : this.quantite,
      unite: data.unite.present ? data.unite.value : this.unite,
      dateDechargement: data.dateDechargement.present
          ? data.dateDechargement.value
          : this.dateDechargement,
      lieu: data.lieu.present ? data.lieu.value : this.lieu,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      notes: data.notes.present ? data.notes.value : this.notes,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DechargementData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('produit: $produit, ')
          ..write('quantite: $quantite, ')
          ..write('unite: $unite, ')
          ..write('dateDechargement: $dateDechargement, ')
          ..write('lieu: $lieu, ')
          ..write('synchronise: $synchronise, ')
          ..write('notes: $notes, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    produit,
    quantite,
    unite,
    dateDechargement,
    lieu,
    synchronise,
    notes,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DechargementData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.voyageId == this.voyageId &&
          other.produit == this.produit &&
          other.quantite == this.quantite &&
          other.unite == this.unite &&
          other.dateDechargement == this.dateDechargement &&
          other.lieu == this.lieu &&
          other.synchronise == this.synchronise &&
          other.notes == this.notes &&
          other.active == this.active);
}

class DechargementsCompanion extends UpdateCompanion<DechargementData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<int> voyageId;
  final Value<String> produit;
  final Value<double> quantite;
  final Value<String> unite;
  final Value<DateTime> dateDechargement;
  final Value<String> lieu;
  final Value<bool> synchronise;
  final Value<String?> notes;
  final Value<bool> active;
  const DechargementsCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.produit = const Value.absent(),
    this.quantite = const Value.absent(),
    this.unite = const Value.absent(),
    this.dateDechargement = const Value.absent(),
    this.lieu = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.notes = const Value.absent(),
    this.active = const Value.absent(),
  });
  DechargementsCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    required int voyageId,
    required String produit,
    required double quantite,
    required String unite,
    required DateTime dateDechargement,
    required String lieu,
    this.synchronise = const Value.absent(),
    this.notes = const Value.absent(),
    this.active = const Value.absent(),
  }) : voyageId = Value(voyageId),
       produit = Value(produit),
       quantite = Value(quantite),
       unite = Value(unite),
       dateDechargement = Value(dateDechargement),
       lieu = Value(lieu);
  static Insertable<DechargementData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<int>? voyageId,
    Expression<String>? produit,
    Expression<double>? quantite,
    Expression<String>? unite,
    Expression<DateTime>? dateDechargement,
    Expression<String>? lieu,
    Expression<bool>? synchronise,
    Expression<String>? notes,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (voyageId != null) 'voyage_id': voyageId,
      if (produit != null) 'produit': produit,
      if (quantite != null) 'quantite': quantite,
      if (unite != null) 'unite': unite,
      if (dateDechargement != null) 'date_dechargement': dateDechargement,
      if (lieu != null) 'lieu': lieu,
      if (synchronise != null) 'synchronise': synchronise,
      if (notes != null) 'notes': notes,
      if (active != null) 'active': active,
    });
  }

  DechargementsCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<int>? voyageId,
    Value<String>? produit,
    Value<double>? quantite,
    Value<String>? unite,
    Value<DateTime>? dateDechargement,
    Value<String>? lieu,
    Value<bool>? synchronise,
    Value<String?>? notes,
    Value<bool>? active,
  }) {
    return DechargementsCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      produit: produit ?? this.produit,
      quantite: quantite ?? this.quantite,
      unite: unite ?? this.unite,
      dateDechargement: dateDechargement ?? this.dateDechargement,
      lieu: lieu ?? this.lieu,
      synchronise: synchronise ?? this.synchronise,
      notes: notes ?? this.notes,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (produit.present) {
      map['produit'] = Variable<String>(produit.value);
    }
    if (quantite.present) {
      map['quantite'] = Variable<double>(quantite.value);
    }
    if (unite.present) {
      map['unite'] = Variable<String>(unite.value);
    }
    if (dateDechargement.present) {
      map['date_dechargement'] = Variable<DateTime>(dateDechargement.value);
    }
    if (lieu.present) {
      map['lieu'] = Variable<String>(lieu.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DechargementsCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('produit: $produit, ')
          ..write('quantite: $quantite, ')
          ..write('unite: $unite, ')
          ..write('dateDechargement: $dateDechargement, ')
          ..write('lieu: $lieu, ')
          ..write('synchronise: $synchronise, ')
          ..write('notes: $notes, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _modelNameMeta = const VerificationMeta(
    'modelName',
  );
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
    'model_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<int> recordId = GeneratedColumn<int>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    modelName,
    recordId,
    operation,
    data,
    timestamp,
    retryCount,
    status,
    errorMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('model_name')) {
      context.handle(
        _modelNameMeta,
        modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta),
      );
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      modelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_name'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int id;
  final String modelName;
  final int recordId;
  final String operation;
  final String data;
  final DateTime timestamp;
  final int retryCount;
  final String status;
  final String? errorMessage;
  const SyncQueueData({
    required this.id,
    required this.modelName,
    required this.recordId,
    required this.operation,
    required this.data,
    required this.timestamp,
    required this.retryCount,
    required this.status,
    this.errorMessage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['model_name'] = Variable<String>(modelName);
    map['record_id'] = Variable<int>(recordId);
    map['operation'] = Variable<String>(operation);
    map['data'] = Variable<String>(data);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['retry_count'] = Variable<int>(retryCount);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      modelName: Value(modelName),
      recordId: Value(recordId),
      operation: Value(operation),
      data: Value(data),
      timestamp: Value(timestamp),
      retryCount: Value(retryCount),
      status: Value(status),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      modelName: serializer.fromJson<String>(json['modelName']),
      recordId: serializer.fromJson<int>(json['recordId']),
      operation: serializer.fromJson<String>(json['operation']),
      data: serializer.fromJson<String>(json['data']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      status: serializer.fromJson<String>(json['status']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'modelName': serializer.toJson<String>(modelName),
      'recordId': serializer.toJson<int>(recordId),
      'operation': serializer.toJson<String>(operation),
      'data': serializer.toJson<String>(data),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'retryCount': serializer.toJson<int>(retryCount),
      'status': serializer.toJson<String>(status),
      'errorMessage': serializer.toJson<String?>(errorMessage),
    };
  }

  SyncQueueData copyWith({
    int? id,
    String? modelName,
    int? recordId,
    String? operation,
    String? data,
    DateTime? timestamp,
    int? retryCount,
    String? status,
    Value<String?> errorMessage = const Value.absent(),
  }) => SyncQueueData(
    id: id ?? this.id,
    modelName: modelName ?? this.modelName,
    recordId: recordId ?? this.recordId,
    operation: operation ?? this.operation,
    data: data ?? this.data,
    timestamp: timestamp ?? this.timestamp,
    retryCount: retryCount ?? this.retryCount,
    status: status ?? this.status,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      operation: data.operation.present ? data.operation.value : this.operation,
      data: data.data.present ? data.data.value : this.data,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      status: data.status.present ? data.status.value : this.status,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('data: $data, ')
          ..write('timestamp: $timestamp, ')
          ..write('retryCount: $retryCount, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    modelName,
    recordId,
    operation,
    data,
    timestamp,
    retryCount,
    status,
    errorMessage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.modelName == this.modelName &&
          other.recordId == this.recordId &&
          other.operation == this.operation &&
          other.data == this.data &&
          other.timestamp == this.timestamp &&
          other.retryCount == this.retryCount &&
          other.status == this.status &&
          other.errorMessage == this.errorMessage);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> id;
  final Value<String> modelName;
  final Value<int> recordId;
  final Value<String> operation;
  final Value<String> data;
  final Value<DateTime> timestamp;
  final Value<int> retryCount;
  final Value<String> status;
  final Value<String?> errorMessage;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.modelName = const Value.absent(),
    this.recordId = const Value.absent(),
    this.operation = const Value.absent(),
    this.data = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.status = const Value.absent(),
    this.errorMessage = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String modelName,
    required int recordId,
    required String operation,
    required String data,
    required DateTime timestamp,
    this.retryCount = const Value.absent(),
    required String status,
    this.errorMessage = const Value.absent(),
  }) : modelName = Value(modelName),
       recordId = Value(recordId),
       operation = Value(operation),
       data = Value(data),
       timestamp = Value(timestamp),
       status = Value(status);
  static Insertable<SyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? modelName,
    Expression<int>? recordId,
    Expression<String>? operation,
    Expression<String>? data,
    Expression<DateTime>? timestamp,
    Expression<int>? retryCount,
    Expression<String>? status,
    Expression<String>? errorMessage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (modelName != null) 'model_name': modelName,
      if (recordId != null) 'record_id': recordId,
      if (operation != null) 'operation': operation,
      if (data != null) 'data': data,
      if (timestamp != null) 'timestamp': timestamp,
      if (retryCount != null) 'retry_count': retryCount,
      if (status != null) 'status': status,
      if (errorMessage != null) 'error_message': errorMessage,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? modelName,
    Value<int>? recordId,
    Value<String>? operation,
    Value<String>? data,
    Value<DateTime>? timestamp,
    Value<int>? retryCount,
    Value<String>? status,
    Value<String?>? errorMessage,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      modelName: modelName ?? this.modelName,
      recordId: recordId ?? this.recordId,
      operation: operation ?? this.operation,
      data: data ?? this.data,
      timestamp: timestamp ?? this.timestamp,
      retryCount: retryCount ?? this.retryCount,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<int>(recordId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('modelName: $modelName, ')
          ..write('recordId: $recordId, ')
          ..write('operation: $operation, ')
          ..write('data: $data, ')
          ..write('timestamp: $timestamp, ')
          ..write('retryCount: $retryCount, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }
}

class $OdooSessionsTable extends OdooSessions
    with TableInfo<$OdooSessionsTable, OdooSessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OdooSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverMeta = const VerificationMeta('server');
  @override
  late final GeneratedColumn<String> server = GeneratedColumn<String>(
    'server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseMeta = const VerificationMeta(
    'database',
  );
  @override
  late final GeneratedColumn<String> database = GeneratedColumn<String>(
    'database',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    userId,
    username,
    fullName,
    server,
    port,
    database,
    partnerId,
    createdAt,
    lastUsedAt,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'odoo_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<OdooSessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('server')) {
      context.handle(
        _serverMeta,
        server.isAcceptableOrUnknown(data['server']!, _serverMeta),
      );
    } else if (isInserting) {
      context.missing(_serverMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    } else if (isInserting) {
      context.missing(_portMeta);
    }
    if (data.containsKey('database')) {
      context.handle(
        _databaseMeta,
        database.isAcceptableOrUnknown(data['database']!, _databaseMeta),
      );
    } else if (isInserting) {
      context.missing(_databaseMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUsedAtMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OdooSessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OdooSessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      ),
      server: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      database: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $OdooSessionsTable createAlias(String alias) {
    return $OdooSessionsTable(attachedDatabase, alias);
  }
}

class OdooSessionData extends DataClass implements Insertable<OdooSessionData> {
  final int id;
  final String sessionId;
  final int userId;
  final String username;
  final String? fullName;
  final String server;
  final int port;
  final String database;
  final int? partnerId;
  final DateTime createdAt;
  final DateTime lastUsedAt;
  final bool isActive;
  const OdooSessionData({
    required this.id,
    required this.sessionId,
    required this.userId,
    required this.username,
    this.fullName,
    required this.server,
    required this.port,
    required this.database,
    this.partnerId,
    required this.createdAt,
    required this.lastUsedAt,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['user_id'] = Variable<int>(userId);
    map['username'] = Variable<String>(username);
    if (!nullToAbsent || fullName != null) {
      map['full_name'] = Variable<String>(fullName);
    }
    map['server'] = Variable<String>(server);
    map['port'] = Variable<int>(port);
    map['database'] = Variable<String>(database);
    if (!nullToAbsent || partnerId != null) {
      map['partner_id'] = Variable<int>(partnerId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  OdooSessionsCompanion toCompanion(bool nullToAbsent) {
    return OdooSessionsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      userId: Value(userId),
      username: Value(username),
      fullName: fullName == null && nullToAbsent
          ? const Value.absent()
          : Value(fullName),
      server: Value(server),
      port: Value(port),
      database: Value(database),
      partnerId: partnerId == null && nullToAbsent
          ? const Value.absent()
          : Value(partnerId),
      createdAt: Value(createdAt),
      lastUsedAt: Value(lastUsedAt),
      isActive: Value(isActive),
    );
  }

  factory OdooSessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OdooSessionData(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      userId: serializer.fromJson<int>(json['userId']),
      username: serializer.fromJson<String>(json['username']),
      fullName: serializer.fromJson<String?>(json['fullName']),
      server: serializer.fromJson<String>(json['server']),
      port: serializer.fromJson<int>(json['port']),
      database: serializer.fromJson<String>(json['database']),
      partnerId: serializer.fromJson<int?>(json['partnerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastUsedAt: serializer.fromJson<DateTime>(json['lastUsedAt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'userId': serializer.toJson<int>(userId),
      'username': serializer.toJson<String>(username),
      'fullName': serializer.toJson<String?>(fullName),
      'server': serializer.toJson<String>(server),
      'port': serializer.toJson<int>(port),
      'database': serializer.toJson<String>(database),
      'partnerId': serializer.toJson<int?>(partnerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastUsedAt': serializer.toJson<DateTime>(lastUsedAt),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  OdooSessionData copyWith({
    int? id,
    String? sessionId,
    int? userId,
    String? username,
    Value<String?> fullName = const Value.absent(),
    String? server,
    int? port,
    String? database,
    Value<int?> partnerId = const Value.absent(),
    DateTime? createdAt,
    DateTime? lastUsedAt,
    bool? isActive,
  }) => OdooSessionData(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    userId: userId ?? this.userId,
    username: username ?? this.username,
    fullName: fullName.present ? fullName.value : this.fullName,
    server: server ?? this.server,
    port: port ?? this.port,
    database: database ?? this.database,
    partnerId: partnerId.present ? partnerId.value : this.partnerId,
    createdAt: createdAt ?? this.createdAt,
    lastUsedAt: lastUsedAt ?? this.lastUsedAt,
    isActive: isActive ?? this.isActive,
  );
  OdooSessionData copyWithCompanion(OdooSessionsCompanion data) {
    return OdooSessionData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      userId: data.userId.present ? data.userId.value : this.userId,
      username: data.username.present ? data.username.value : this.username,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      server: data.server.present ? data.server.value : this.server,
      port: data.port.present ? data.port.value : this.port,
      database: data.database.present ? data.database.value : this.database,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OdooSessionData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('fullName: $fullName, ')
          ..write('server: $server, ')
          ..write('port: $port, ')
          ..write('database: $database, ')
          ..write('partnerId: $partnerId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    userId,
    username,
    fullName,
    server,
    port,
    database,
    partnerId,
    createdAt,
    lastUsedAt,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OdooSessionData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.userId == this.userId &&
          other.username == this.username &&
          other.fullName == this.fullName &&
          other.server == this.server &&
          other.port == this.port &&
          other.database == this.database &&
          other.partnerId == this.partnerId &&
          other.createdAt == this.createdAt &&
          other.lastUsedAt == this.lastUsedAt &&
          other.isActive == this.isActive);
}

class OdooSessionsCompanion extends UpdateCompanion<OdooSessionData> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<int> userId;
  final Value<String> username;
  final Value<String?> fullName;
  final Value<String> server;
  final Value<int> port;
  final Value<String> database;
  final Value<int?> partnerId;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastUsedAt;
  final Value<bool> isActive;
  const OdooSessionsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.fullName = const Value.absent(),
    this.server = const Value.absent(),
    this.port = const Value.absent(),
    this.database = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  OdooSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required int userId,
    required String username,
    this.fullName = const Value.absent(),
    required String server,
    required int port,
    required String database,
    this.partnerId = const Value.absent(),
    required DateTime createdAt,
    required DateTime lastUsedAt,
    this.isActive = const Value.absent(),
  }) : sessionId = Value(sessionId),
       userId = Value(userId),
       username = Value(username),
       server = Value(server),
       port = Value(port),
       database = Value(database),
       createdAt = Value(createdAt),
       lastUsedAt = Value(lastUsedAt);
  static Insertable<OdooSessionData> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<int>? userId,
    Expression<String>? username,
    Expression<String>? fullName,
    Expression<String>? server,
    Expression<int>? port,
    Expression<String>? database,
    Expression<int>? partnerId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastUsedAt,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (userId != null) 'user_id': userId,
      if (username != null) 'username': username,
      if (fullName != null) 'full_name': fullName,
      if (server != null) 'server': server,
      if (port != null) 'port': port,
      if (database != null) 'database': database,
      if (partnerId != null) 'partner_id': partnerId,
      if (createdAt != null) 'created_at': createdAt,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (isActive != null) 'is_active': isActive,
    });
  }

  OdooSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<int>? userId,
    Value<String>? username,
    Value<String?>? fullName,
    Value<String>? server,
    Value<int>? port,
    Value<String>? database,
    Value<int?>? partnerId,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastUsedAt,
    Value<bool>? isActive,
  }) {
    return OdooSessionsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      server: server ?? this.server,
      port: port ?? this.port,
      database: database ?? this.database,
      partnerId: partnerId ?? this.partnerId,
      createdAt: createdAt ?? this.createdAt,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (server.present) {
      map['server'] = Variable<String>(server.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (database.present) {
      map['database'] = Variable<String>(database.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OdooSessionsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('fullName: $fullName, ')
          ..write('server: $server, ')
          ..write('port: $port, ')
          ..write('database: $database, ')
          ..write('partnerId: $partnerId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $FeedbacksTable extends Feedbacks
    with TableInfo<$FeedbacksTable, FeedbackData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedbacksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _localUuidMeta = const VerificationMeta(
    'localUuid',
  );
  @override
  late final GeneratedColumn<String> localUuid = GeneratedColumn<String>(
    'local_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writeDateMeta = const VerificationMeta(
    'writeDate',
  );
  @override
  late final GeneratedColumn<DateTime> writeDate = GeneratedColumn<DateTime>(
    'write_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voyageIdMeta = const VerificationMeta(
    'voyageId',
  );
  @override
  late final GeneratedColumn<int> voyageId = GeneratedColumn<int>(
    'voyage_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES voyages (id)',
    ),
  );
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<int> contactId = GeneratedColumn<int>(
    'contact_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
    'nom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telephoneMeta = const VerificationMeta(
    'telephone',
  );
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
    'telephone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lieuMeta = const VerificationMeta('lieu');
  @override
  late final GeneratedColumn<String> lieu = GeneratedColumn<String>(
    'lieu',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observationMeta = const VerificationMeta(
    'observation',
  );
  @override
  late final GeneratedColumn<String> observation = GeneratedColumn<String>(
    'observation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateLivraisonMeta = const VerificationMeta(
    'dateLivraison',
  );
  @override
  late final GeneratedColumn<DateTime> dateLivraison =
      GeneratedColumn<DateTime>(
        'date_livraison',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _satisfactionMeta = const VerificationMeta(
    'satisfaction',
  );
  @override
  late final GeneratedColumn<String> satisfaction = GeneratedColumn<String>(
    'satisfaction',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _synchroniseMeta = const VerificationMeta(
    'synchronise',
  );
  @override
  late final GeneratedColumn<bool> synchronise = GeneratedColumn<bool>(
    'synchronise',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synchronise" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    contactId,
    nom,
    telephone,
    lieu,
    observation,
    dateLivraison,
    satisfaction,
    synchronise,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedbacks';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_uuid')) {
      context.handle(
        _localUuidMeta,
        localUuid.isAcceptableOrUnknown(data['local_uuid']!, _localUuidMeta),
      );
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('write_date')) {
      context.handle(
        _writeDateMeta,
        writeDate.isAcceptableOrUnknown(data['write_date']!, _writeDateMeta),
      );
    }
    if (data.containsKey('voyage_id')) {
      context.handle(
        _voyageIdMeta,
        voyageId.isAcceptableOrUnknown(data['voyage_id']!, _voyageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voyageIdMeta);
    }
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    }
    if (data.containsKey('nom')) {
      context.handle(
        _nomMeta,
        nom.isAcceptableOrUnknown(data['nom']!, _nomMeta),
      );
    }
    if (data.containsKey('telephone')) {
      context.handle(
        _telephoneMeta,
        telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta),
      );
    }
    if (data.containsKey('lieu')) {
      context.handle(
        _lieuMeta,
        lieu.isAcceptableOrUnknown(data['lieu']!, _lieuMeta),
      );
    }
    if (data.containsKey('observation')) {
      context.handle(
        _observationMeta,
        observation.isAcceptableOrUnknown(
          data['observation']!,
          _observationMeta,
        ),
      );
    }
    if (data.containsKey('date_livraison')) {
      context.handle(
        _dateLivraisonMeta,
        dateLivraison.isAcceptableOrUnknown(
          data['date_livraison']!,
          _dateLivraisonMeta,
        ),
      );
    }
    if (data.containsKey('satisfaction')) {
      context.handle(
        _satisfactionMeta,
        satisfaction.isAcceptableOrUnknown(
          data['satisfaction']!,
          _satisfactionMeta,
        ),
      );
    }
    if (data.containsKey('synchronise')) {
      context.handle(
        _synchroniseMeta,
        synchronise.isAcceptableOrUnknown(
          data['synchronise']!,
          _synchroniseMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_uuid'],
      ),
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      writeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}write_date'],
      ),
      voyageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voyage_id'],
      )!,
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contact_id'],
      ),
      nom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom'],
      ),
      telephone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telephone'],
      ),
      lieu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lieu'],
      ),
      observation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observation'],
      ),
      dateLivraison: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_livraison'],
      ),
      satisfaction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satisfaction'],
      ),
      synchronise: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synchronise'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $FeedbacksTable createAlias(String alias) {
    return $FeedbacksTable(attachedDatabase, alias);
  }
}

class FeedbackData extends DataClass implements Insertable<FeedbackData> {
  final int id;
  final String? localUuid;
  final int? serverId;
  final DateTime? writeDate;
  final int voyageId;
  final int? contactId;
  final String? nom;
  final String? telephone;
  final String? lieu;
  final String? observation;
  final DateTime? dateLivraison;
  final String? satisfaction;
  final bool synchronise;
  final bool active;
  const FeedbackData({
    required this.id,
    this.localUuid,
    this.serverId,
    this.writeDate,
    required this.voyageId,
    this.contactId,
    this.nom,
    this.telephone,
    this.lieu,
    this.observation,
    this.dateLivraison,
    this.satisfaction,
    required this.synchronise,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || localUuid != null) {
      map['local_uuid'] = Variable<String>(localUuid);
    }
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    if (!nullToAbsent || writeDate != null) {
      map['write_date'] = Variable<DateTime>(writeDate);
    }
    map['voyage_id'] = Variable<int>(voyageId);
    if (!nullToAbsent || contactId != null) {
      map['contact_id'] = Variable<int>(contactId);
    }
    if (!nullToAbsent || nom != null) {
      map['nom'] = Variable<String>(nom);
    }
    if (!nullToAbsent || telephone != null) {
      map['telephone'] = Variable<String>(telephone);
    }
    if (!nullToAbsent || lieu != null) {
      map['lieu'] = Variable<String>(lieu);
    }
    if (!nullToAbsent || observation != null) {
      map['observation'] = Variable<String>(observation);
    }
    if (!nullToAbsent || dateLivraison != null) {
      map['date_livraison'] = Variable<DateTime>(dateLivraison);
    }
    if (!nullToAbsent || satisfaction != null) {
      map['satisfaction'] = Variable<String>(satisfaction);
    }
    map['synchronise'] = Variable<bool>(synchronise);
    map['active'] = Variable<bool>(active);
    return map;
  }

  FeedbacksCompanion toCompanion(bool nullToAbsent) {
    return FeedbacksCompanion(
      id: Value(id),
      localUuid: localUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(localUuid),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      writeDate: writeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(writeDate),
      voyageId: Value(voyageId),
      contactId: contactId == null && nullToAbsent
          ? const Value.absent()
          : Value(contactId),
      nom: nom == null && nullToAbsent ? const Value.absent() : Value(nom),
      telephone: telephone == null && nullToAbsent
          ? const Value.absent()
          : Value(telephone),
      lieu: lieu == null && nullToAbsent ? const Value.absent() : Value(lieu),
      observation: observation == null && nullToAbsent
          ? const Value.absent()
          : Value(observation),
      dateLivraison: dateLivraison == null && nullToAbsent
          ? const Value.absent()
          : Value(dateLivraison),
      satisfaction: satisfaction == null && nullToAbsent
          ? const Value.absent()
          : Value(satisfaction),
      synchronise: Value(synchronise),
      active: Value(active),
    );
  }

  factory FeedbackData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackData(
      id: serializer.fromJson<int>(json['id']),
      localUuid: serializer.fromJson<String?>(json['localUuid']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      writeDate: serializer.fromJson<DateTime?>(json['writeDate']),
      voyageId: serializer.fromJson<int>(json['voyageId']),
      contactId: serializer.fromJson<int?>(json['contactId']),
      nom: serializer.fromJson<String?>(json['nom']),
      telephone: serializer.fromJson<String?>(json['telephone']),
      lieu: serializer.fromJson<String?>(json['lieu']),
      observation: serializer.fromJson<String?>(json['observation']),
      dateLivraison: serializer.fromJson<DateTime?>(json['dateLivraison']),
      satisfaction: serializer.fromJson<String?>(json['satisfaction']),
      synchronise: serializer.fromJson<bool>(json['synchronise']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localUuid': serializer.toJson<String?>(localUuid),
      'serverId': serializer.toJson<int?>(serverId),
      'writeDate': serializer.toJson<DateTime?>(writeDate),
      'voyageId': serializer.toJson<int>(voyageId),
      'contactId': serializer.toJson<int?>(contactId),
      'nom': serializer.toJson<String?>(nom),
      'telephone': serializer.toJson<String?>(telephone),
      'lieu': serializer.toJson<String?>(lieu),
      'observation': serializer.toJson<String?>(observation),
      'dateLivraison': serializer.toJson<DateTime?>(dateLivraison),
      'satisfaction': serializer.toJson<String?>(satisfaction),
      'synchronise': serializer.toJson<bool>(synchronise),
      'active': serializer.toJson<bool>(active),
    };
  }

  FeedbackData copyWith({
    int? id,
    Value<String?> localUuid = const Value.absent(),
    Value<int?> serverId = const Value.absent(),
    Value<DateTime?> writeDate = const Value.absent(),
    int? voyageId,
    Value<int?> contactId = const Value.absent(),
    Value<String?> nom = const Value.absent(),
    Value<String?> telephone = const Value.absent(),
    Value<String?> lieu = const Value.absent(),
    Value<String?> observation = const Value.absent(),
    Value<DateTime?> dateLivraison = const Value.absent(),
    Value<String?> satisfaction = const Value.absent(),
    bool? synchronise,
    bool? active,
  }) => FeedbackData(
    id: id ?? this.id,
    localUuid: localUuid.present ? localUuid.value : this.localUuid,
    serverId: serverId.present ? serverId.value : this.serverId,
    writeDate: writeDate.present ? writeDate.value : this.writeDate,
    voyageId: voyageId ?? this.voyageId,
    contactId: contactId.present ? contactId.value : this.contactId,
    nom: nom.present ? nom.value : this.nom,
    telephone: telephone.present ? telephone.value : this.telephone,
    lieu: lieu.present ? lieu.value : this.lieu,
    observation: observation.present ? observation.value : this.observation,
    dateLivraison: dateLivraison.present
        ? dateLivraison.value
        : this.dateLivraison,
    satisfaction: satisfaction.present ? satisfaction.value : this.satisfaction,
    synchronise: synchronise ?? this.synchronise,
    active: active ?? this.active,
  );
  FeedbackData copyWithCompanion(FeedbacksCompanion data) {
    return FeedbackData(
      id: data.id.present ? data.id.value : this.id,
      localUuid: data.localUuid.present ? data.localUuid.value : this.localUuid,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      writeDate: data.writeDate.present ? data.writeDate.value : this.writeDate,
      voyageId: data.voyageId.present ? data.voyageId.value : this.voyageId,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      nom: data.nom.present ? data.nom.value : this.nom,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      lieu: data.lieu.present ? data.lieu.value : this.lieu,
      observation: data.observation.present
          ? data.observation.value
          : this.observation,
      dateLivraison: data.dateLivraison.present
          ? data.dateLivraison.value
          : this.dateLivraison,
      satisfaction: data.satisfaction.present
          ? data.satisfaction.value
          : this.satisfaction,
      synchronise: data.synchronise.present
          ? data.synchronise.value
          : this.synchronise,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackData(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('contactId: $contactId, ')
          ..write('nom: $nom, ')
          ..write('telephone: $telephone, ')
          ..write('lieu: $lieu, ')
          ..write('observation: $observation, ')
          ..write('dateLivraison: $dateLivraison, ')
          ..write('satisfaction: $satisfaction, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    localUuid,
    serverId,
    writeDate,
    voyageId,
    contactId,
    nom,
    telephone,
    lieu,
    observation,
    dateLivraison,
    satisfaction,
    synchronise,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackData &&
          other.id == this.id &&
          other.localUuid == this.localUuid &&
          other.serverId == this.serverId &&
          other.writeDate == this.writeDate &&
          other.voyageId == this.voyageId &&
          other.contactId == this.contactId &&
          other.nom == this.nom &&
          other.telephone == this.telephone &&
          other.lieu == this.lieu &&
          other.observation == this.observation &&
          other.dateLivraison == this.dateLivraison &&
          other.satisfaction == this.satisfaction &&
          other.synchronise == this.synchronise &&
          other.active == this.active);
}

class FeedbacksCompanion extends UpdateCompanion<FeedbackData> {
  final Value<int> id;
  final Value<String?> localUuid;
  final Value<int?> serverId;
  final Value<DateTime?> writeDate;
  final Value<int> voyageId;
  final Value<int?> contactId;
  final Value<String?> nom;
  final Value<String?> telephone;
  final Value<String?> lieu;
  final Value<String?> observation;
  final Value<DateTime?> dateLivraison;
  final Value<String?> satisfaction;
  final Value<bool> synchronise;
  final Value<bool> active;
  const FeedbacksCompanion({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    this.voyageId = const Value.absent(),
    this.contactId = const Value.absent(),
    this.nom = const Value.absent(),
    this.telephone = const Value.absent(),
    this.lieu = const Value.absent(),
    this.observation = const Value.absent(),
    this.dateLivraison = const Value.absent(),
    this.satisfaction = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
  });
  FeedbacksCompanion.insert({
    this.id = const Value.absent(),
    this.localUuid = const Value.absent(),
    this.serverId = const Value.absent(),
    this.writeDate = const Value.absent(),
    required int voyageId,
    this.contactId = const Value.absent(),
    this.nom = const Value.absent(),
    this.telephone = const Value.absent(),
    this.lieu = const Value.absent(),
    this.observation = const Value.absent(),
    this.dateLivraison = const Value.absent(),
    this.satisfaction = const Value.absent(),
    this.synchronise = const Value.absent(),
    this.active = const Value.absent(),
  }) : voyageId = Value(voyageId);
  static Insertable<FeedbackData> custom({
    Expression<int>? id,
    Expression<String>? localUuid,
    Expression<int>? serverId,
    Expression<DateTime>? writeDate,
    Expression<int>? voyageId,
    Expression<int>? contactId,
    Expression<String>? nom,
    Expression<String>? telephone,
    Expression<String>? lieu,
    Expression<String>? observation,
    Expression<DateTime>? dateLivraison,
    Expression<String>? satisfaction,
    Expression<bool>? synchronise,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localUuid != null) 'local_uuid': localUuid,
      if (serverId != null) 'server_id': serverId,
      if (writeDate != null) 'write_date': writeDate,
      if (voyageId != null) 'voyage_id': voyageId,
      if (contactId != null) 'contact_id': contactId,
      if (nom != null) 'nom': nom,
      if (telephone != null) 'telephone': telephone,
      if (lieu != null) 'lieu': lieu,
      if (observation != null) 'observation': observation,
      if (dateLivraison != null) 'date_livraison': dateLivraison,
      if (satisfaction != null) 'satisfaction': satisfaction,
      if (synchronise != null) 'synchronise': synchronise,
      if (active != null) 'active': active,
    });
  }

  FeedbacksCompanion copyWith({
    Value<int>? id,
    Value<String?>? localUuid,
    Value<int?>? serverId,
    Value<DateTime?>? writeDate,
    Value<int>? voyageId,
    Value<int?>? contactId,
    Value<String?>? nom,
    Value<String?>? telephone,
    Value<String?>? lieu,
    Value<String?>? observation,
    Value<DateTime?>? dateLivraison,
    Value<String?>? satisfaction,
    Value<bool>? synchronise,
    Value<bool>? active,
  }) {
    return FeedbacksCompanion(
      id: id ?? this.id,
      localUuid: localUuid ?? this.localUuid,
      serverId: serverId ?? this.serverId,
      writeDate: writeDate ?? this.writeDate,
      voyageId: voyageId ?? this.voyageId,
      contactId: contactId ?? this.contactId,
      nom: nom ?? this.nom,
      telephone: telephone ?? this.telephone,
      lieu: lieu ?? this.lieu,
      observation: observation ?? this.observation,
      dateLivraison: dateLivraison ?? this.dateLivraison,
      satisfaction: satisfaction ?? this.satisfaction,
      synchronise: synchronise ?? this.synchronise,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localUuid.present) {
      map['local_uuid'] = Variable<String>(localUuid.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (writeDate.present) {
      map['write_date'] = Variable<DateTime>(writeDate.value);
    }
    if (voyageId.present) {
      map['voyage_id'] = Variable<int>(voyageId.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<int>(contactId.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (lieu.present) {
      map['lieu'] = Variable<String>(lieu.value);
    }
    if (observation.present) {
      map['observation'] = Variable<String>(observation.value);
    }
    if (dateLivraison.present) {
      map['date_livraison'] = Variable<DateTime>(dateLivraison.value);
    }
    if (satisfaction.present) {
      map['satisfaction'] = Variable<String>(satisfaction.value);
    }
    if (synchronise.present) {
      map['synchronise'] = Variable<bool>(synchronise.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbacksCompanion(')
          ..write('id: $id, ')
          ..write('localUuid: $localUuid, ')
          ..write('serverId: $serverId, ')
          ..write('writeDate: $writeDate, ')
          ..write('voyageId: $voyageId, ')
          ..write('contactId: $contactId, ')
          ..write('nom: $nom, ')
          ..write('telephone: $telephone, ')
          ..write('lieu: $lieu, ')
          ..write('observation: $observation, ')
          ..write('dateLivraison: $dateLivraison, ')
          ..write('satisfaction: $satisfaction, ')
          ..write('synchronise: $synchronise, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VoyagesTable voyages = $VoyagesTable(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $IncidentsTable incidents = $IncidentsTable(this);
  late final $DepensesTable depenses = $DepensesTable(this);
  late final $GpsPositionsTable gpsPositions = $GpsPositionsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final $PlanningsTable plannings = $PlanningsTable(this);
  late final $DocumentsTable documents = $DocumentsTable(this);
  late final $ReservationsTable reservations = $ReservationsTable(this);
  late final $ChargementsTable chargements = $ChargementsTable(this);
  late final $DechargementsTable dechargements = $DechargementsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $OdooSessionsTable odooSessions = $OdooSessionsTable(this);
  late final $FeedbacksTable feedbacks = $FeedbacksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    voyages,
    vehicles,
    incidents,
    depenses,
    gpsPositions,
    messages,
    plannings,
    documents,
    reservations,
    chargements,
    dechargements,
    syncQueue,
    odooSessions,
    feedbacks,
  ];
}

typedef $$VoyagesTableCreateCompanionBuilder =
    VoyagesCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      required String name,
      required String status,
      Value<DateTime?> writeDate,
      Value<DateTime?> createDate,
      required DateTime dateDepartPrevue,
      required DateTime dateArriveePrevue,
      Value<DateTime?> dateDepartReelle,
      Value<DateTime?> dateArriveeReelle,
      Value<int?> compteurDepart,
      Value<int?> compteurRetour,
      required int vehicleId,
      Value<String?> vehicleName,
      required int chauffeurId,
      Value<String?> chauffeurName,
      Value<int?> transporteurId,
      required int cargaisonId,
      Value<String?> cargaisonName,
      Value<int?> agenceDepartId,
      Value<String?> agenceDepartName,
      Value<int?> agenceArriveeId,
      Value<String?> agenceArriveeName,
      Value<String?> agenceDepartIds,
      Value<String?> zoneDeportIds,
      Value<String?> agenceArriveeIds,
      Value<String?> zoneArriveeIds,
      Value<String?> instructionsParticulieres,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<double?> distanceParcourue,
      Value<String?> routePlanifiee,
      Value<bool> isEnRetour,
      Value<String?> codeConfirmation,
      Value<bool> livraisonConfirmee,
      Value<DateTime?> heureRetard,
      Value<int> nombreTentativesCode,
      Value<bool> notificationEnvoyee,
      Value<String?> photoSignature,
      Value<double?> latitudeDepart,
      Value<double?> longitudeDepart,
      Value<double?> latitudeArrivee,
      Value<double?> longitudeArrivee,
      Value<double?> revenuVoyage,
      Value<int?> currencyId,
      Value<bool> synchronise,
      Value<bool> active,
      Value<String?> notes,
    });
typedef $$VoyagesTableUpdateCompanionBuilder =
    VoyagesCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<String> name,
      Value<String> status,
      Value<DateTime?> writeDate,
      Value<DateTime?> createDate,
      Value<DateTime> dateDepartPrevue,
      Value<DateTime> dateArriveePrevue,
      Value<DateTime?> dateDepartReelle,
      Value<DateTime?> dateArriveeReelle,
      Value<int?> compteurDepart,
      Value<int?> compteurRetour,
      Value<int> vehicleId,
      Value<String?> vehicleName,
      Value<int> chauffeurId,
      Value<String?> chauffeurName,
      Value<int?> transporteurId,
      Value<int> cargaisonId,
      Value<String?> cargaisonName,
      Value<int?> agenceDepartId,
      Value<String?> agenceDepartName,
      Value<int?> agenceArriveeId,
      Value<String?> agenceArriveeName,
      Value<String?> agenceDepartIds,
      Value<String?> zoneDeportIds,
      Value<String?> agenceArriveeIds,
      Value<String?> zoneArriveeIds,
      Value<String?> instructionsParticulieres,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<double?> distanceParcourue,
      Value<String?> routePlanifiee,
      Value<bool> isEnRetour,
      Value<String?> codeConfirmation,
      Value<bool> livraisonConfirmee,
      Value<DateTime?> heureRetard,
      Value<int> nombreTentativesCode,
      Value<bool> notificationEnvoyee,
      Value<String?> photoSignature,
      Value<double?> latitudeDepart,
      Value<double?> longitudeDepart,
      Value<double?> latitudeArrivee,
      Value<double?> longitudeArrivee,
      Value<double?> revenuVoyage,
      Value<int?> currencyId,
      Value<bool> synchronise,
      Value<bool> active,
      Value<String?> notes,
    });

final class $$VoyagesTableReferences
    extends BaseReferences<_$AppDatabase, $VoyagesTable, VoyageData> {
  $$VoyagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ReservationsTable, List<ReservationData>>
  _reservationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reservations,
    aliasName: $_aliasNameGenerator(db.voyages.id, db.reservations.voyageId),
  );

  $$ReservationsTableProcessedTableManager get reservationsRefs {
    final manager = $$ReservationsTableTableManager(
      $_db,
      $_db.reservations,
    ).filter((f) => f.voyageId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reservationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChargementsTable, List<ChargementData>>
  _chargementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chargements,
    aliasName: $_aliasNameGenerator(db.voyages.id, db.chargements.voyageId),
  );

  $$ChargementsTableProcessedTableManager get chargementsRefs {
    final manager = $$ChargementsTableTableManager(
      $_db,
      $_db.chargements,
    ).filter((f) => f.voyageId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chargementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DechargementsTable, List<DechargementData>>
  _dechargementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dechargements,
    aliasName: $_aliasNameGenerator(db.voyages.id, db.dechargements.voyageId),
  );

  $$DechargementsTableProcessedTableManager get dechargementsRefs {
    final manager = $$DechargementsTableTableManager(
      $_db,
      $_db.dechargements,
    ).filter((f) => f.voyageId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dechargementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeedbacksTable, List<FeedbackData>>
  _feedbacksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedbacks,
    aliasName: $_aliasNameGenerator(db.voyages.id, db.feedbacks.voyageId),
  );

  $$FeedbacksTableProcessedTableManager get feedbacksRefs {
    final manager = $$FeedbacksTableTableManager(
      $_db,
      $_db.feedbacks,
    ).filter((f) => f.voyageId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedbacksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VoyagesTableFilterComposer
    extends Composer<_$AppDatabase, $VoyagesTable> {
  $$VoyagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDepartPrevue => $composableBuilder(
    column: $table.dateDepartPrevue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateArriveePrevue => $composableBuilder(
    column: $table.dateArriveePrevue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDepartReelle => $composableBuilder(
    column: $table.dateDepartReelle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateArriveeReelle => $composableBuilder(
    column: $table.dateArriveeReelle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get compteurDepart => $composableBuilder(
    column: $table.compteurDepart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get compteurRetour => $composableBuilder(
    column: $table.compteurRetour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleName => $composableBuilder(
    column: $table.vehicleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chauffeurName => $composableBuilder(
    column: $table.chauffeurName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cargaisonName => $composableBuilder(
    column: $table.cargaisonName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get agenceDepartId => $composableBuilder(
    column: $table.agenceDepartId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceDepartName => $composableBuilder(
    column: $table.agenceDepartName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get agenceArriveeId => $composableBuilder(
    column: $table.agenceArriveeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceArriveeName => $composableBuilder(
    column: $table.agenceArriveeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneDeportIds => $composableBuilder(
    column: $table.zoneDeportIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructionsParticulieres => $composableBuilder(
    column: $table.instructionsParticulieres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceParcourue => $composableBuilder(
    column: $table.distanceParcourue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routePlanifiee => $composableBuilder(
    column: $table.routePlanifiee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnRetour => $composableBuilder(
    column: $table.isEnRetour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codeConfirmation => $composableBuilder(
    column: $table.codeConfirmation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get livraisonConfirmee => $composableBuilder(
    column: $table.livraisonConfirmee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get heureRetard => $composableBuilder(
    column: $table.heureRetard,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nombreTentativesCode => $composableBuilder(
    column: $table.nombreTentativesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoSignature => $composableBuilder(
    column: $table.photoSignature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitudeDepart => $composableBuilder(
    column: $table.latitudeDepart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitudeDepart => $composableBuilder(
    column: $table.longitudeDepart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitudeArrivee => $composableBuilder(
    column: $table.latitudeArrivee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitudeArrivee => $composableBuilder(
    column: $table.longitudeArrivee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get revenuVoyage => $composableBuilder(
    column: $table.revenuVoyage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> reservationsRefs(
    Expression<bool> Function($$ReservationsTableFilterComposer f) f,
  ) {
    final $$ReservationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reservations,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReservationsTableFilterComposer(
            $db: $db,
            $table: $db.reservations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chargementsRefs(
    Expression<bool> Function($$ChargementsTableFilterComposer f) f,
  ) {
    final $$ChargementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargements,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargementsTableFilterComposer(
            $db: $db,
            $table: $db.chargements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dechargementsRefs(
    Expression<bool> Function($$DechargementsTableFilterComposer f) f,
  ) {
    final $$DechargementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dechargements,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DechargementsTableFilterComposer(
            $db: $db,
            $table: $db.dechargements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feedbacksRefs(
    Expression<bool> Function($$FeedbacksTableFilterComposer f) f,
  ) {
    final $$FeedbacksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbacks,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbacksTableFilterComposer(
            $db: $db,
            $table: $db.feedbacks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoyagesTableOrderingComposer
    extends Composer<_$AppDatabase, $VoyagesTable> {
  $$VoyagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDepartPrevue => $composableBuilder(
    column: $table.dateDepartPrevue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateArriveePrevue => $composableBuilder(
    column: $table.dateArriveePrevue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDepartReelle => $composableBuilder(
    column: $table.dateDepartReelle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateArriveeReelle => $composableBuilder(
    column: $table.dateArriveeReelle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get compteurDepart => $composableBuilder(
    column: $table.compteurDepart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get compteurRetour => $composableBuilder(
    column: $table.compteurRetour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleName => $composableBuilder(
    column: $table.vehicleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chauffeurName => $composableBuilder(
    column: $table.chauffeurName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cargaisonName => $composableBuilder(
    column: $table.cargaisonName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get agenceDepartId => $composableBuilder(
    column: $table.agenceDepartId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceDepartName => $composableBuilder(
    column: $table.agenceDepartName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get agenceArriveeId => $composableBuilder(
    column: $table.agenceArriveeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceArriveeName => $composableBuilder(
    column: $table.agenceArriveeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneDeportIds => $composableBuilder(
    column: $table.zoneDeportIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructionsParticulieres => $composableBuilder(
    column: $table.instructionsParticulieres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceParcourue => $composableBuilder(
    column: $table.distanceParcourue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routePlanifiee => $composableBuilder(
    column: $table.routePlanifiee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnRetour => $composableBuilder(
    column: $table.isEnRetour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codeConfirmation => $composableBuilder(
    column: $table.codeConfirmation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get livraisonConfirmee => $composableBuilder(
    column: $table.livraisonConfirmee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get heureRetard => $composableBuilder(
    column: $table.heureRetard,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nombreTentativesCode => $composableBuilder(
    column: $table.nombreTentativesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoSignature => $composableBuilder(
    column: $table.photoSignature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitudeDepart => $composableBuilder(
    column: $table.latitudeDepart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitudeDepart => $composableBuilder(
    column: $table.longitudeDepart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitudeArrivee => $composableBuilder(
    column: $table.latitudeArrivee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitudeArrivee => $composableBuilder(
    column: $table.longitudeArrivee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get revenuVoyage => $composableBuilder(
    column: $table.revenuVoyage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoyagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoyagesTable> {
  $$VoyagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createDate => $composableBuilder(
    column: $table.createDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateDepartPrevue => $composableBuilder(
    column: $table.dateDepartPrevue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateArriveePrevue => $composableBuilder(
    column: $table.dateArriveePrevue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateDepartReelle => $composableBuilder(
    column: $table.dateDepartReelle,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateArriveeReelle => $composableBuilder(
    column: $table.dateArriveeReelle,
    builder: (column) => column,
  );

  GeneratedColumn<int> get compteurDepart => $composableBuilder(
    column: $table.compteurDepart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get compteurRetour => $composableBuilder(
    column: $table.compteurRetour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<String> get vehicleName => $composableBuilder(
    column: $table.vehicleName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chauffeurName => $composableBuilder(
    column: $table.chauffeurName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cargaisonName => $composableBuilder(
    column: $table.cargaisonName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get agenceDepartId => $composableBuilder(
    column: $table.agenceDepartId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceDepartName => $composableBuilder(
    column: $table.agenceDepartName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get agenceArriveeId => $composableBuilder(
    column: $table.agenceArriveeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceArriveeName => $composableBuilder(
    column: $table.agenceArriveeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get zoneDeportIds => $composableBuilder(
    column: $table.zoneDeportIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instructionsParticulieres => $composableBuilder(
    column: $table.instructionsParticulieres,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<double> get distanceParcourue => $composableBuilder(
    column: $table.distanceParcourue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get routePlanifiee => $composableBuilder(
    column: $table.routePlanifiee,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnRetour => $composableBuilder(
    column: $table.isEnRetour,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codeConfirmation => $composableBuilder(
    column: $table.codeConfirmation,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get livraisonConfirmee => $composableBuilder(
    column: $table.livraisonConfirmee,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get heureRetard => $composableBuilder(
    column: $table.heureRetard,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nombreTentativesCode => $composableBuilder(
    column: $table.nombreTentativesCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoSignature => $composableBuilder(
    column: $table.photoSignature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitudeDepart => $composableBuilder(
    column: $table.latitudeDepart,
    builder: (column) => column,
  );

  GeneratedColumn<double> get longitudeDepart => $composableBuilder(
    column: $table.longitudeDepart,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitudeArrivee => $composableBuilder(
    column: $table.latitudeArrivee,
    builder: (column) => column,
  );

  GeneratedColumn<double> get longitudeArrivee => $composableBuilder(
    column: $table.longitudeArrivee,
    builder: (column) => column,
  );

  GeneratedColumn<double> get revenuVoyage => $composableBuilder(
    column: $table.revenuVoyage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> reservationsRefs<T extends Object>(
    Expression<T> Function($$ReservationsTableAnnotationComposer a) f,
  ) {
    final $$ReservationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reservations,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReservationsTableAnnotationComposer(
            $db: $db,
            $table: $db.reservations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chargementsRefs<T extends Object>(
    Expression<T> Function($$ChargementsTableAnnotationComposer a) f,
  ) {
    final $$ChargementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargements,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChargementsTableAnnotationComposer(
            $db: $db,
            $table: $db.chargements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dechargementsRefs<T extends Object>(
    Expression<T> Function($$DechargementsTableAnnotationComposer a) f,
  ) {
    final $$DechargementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dechargements,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DechargementsTableAnnotationComposer(
            $db: $db,
            $table: $db.dechargements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> feedbacksRefs<T extends Object>(
    Expression<T> Function($$FeedbacksTableAnnotationComposer a) f,
  ) {
    final $$FeedbacksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbacks,
      getReferencedColumn: (t) => t.voyageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedbacksTableAnnotationComposer(
            $db: $db,
            $table: $db.feedbacks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VoyagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoyagesTable,
          VoyageData,
          $$VoyagesTableFilterComposer,
          $$VoyagesTableOrderingComposer,
          $$VoyagesTableAnnotationComposer,
          $$VoyagesTableCreateCompanionBuilder,
          $$VoyagesTableUpdateCompanionBuilder,
          (VoyageData, $$VoyagesTableReferences),
          VoyageData,
          PrefetchHooks Function({
            bool reservationsRefs,
            bool chargementsRefs,
            bool dechargementsRefs,
            bool feedbacksRefs,
          })
        > {
  $$VoyagesTableTableManager(_$AppDatabase db, $VoyagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoyagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoyagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoyagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<DateTime?> createDate = const Value.absent(),
                Value<DateTime> dateDepartPrevue = const Value.absent(),
                Value<DateTime> dateArriveePrevue = const Value.absent(),
                Value<DateTime?> dateDepartReelle = const Value.absent(),
                Value<DateTime?> dateArriveeReelle = const Value.absent(),
                Value<int?> compteurDepart = const Value.absent(),
                Value<int?> compteurRetour = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<String?> vehicleName = const Value.absent(),
                Value<int> chauffeurId = const Value.absent(),
                Value<String?> chauffeurName = const Value.absent(),
                Value<int?> transporteurId = const Value.absent(),
                Value<int> cargaisonId = const Value.absent(),
                Value<String?> cargaisonName = const Value.absent(),
                Value<int?> agenceDepartId = const Value.absent(),
                Value<String?> agenceDepartName = const Value.absent(),
                Value<int?> agenceArriveeId = const Value.absent(),
                Value<String?> agenceArriveeName = const Value.absent(),
                Value<String?> agenceDepartIds = const Value.absent(),
                Value<String?> zoneDeportIds = const Value.absent(),
                Value<String?> agenceArriveeIds = const Value.absent(),
                Value<String?> zoneArriveeIds = const Value.absent(),
                Value<String?> instructionsParticulieres = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<double?> distanceParcourue = const Value.absent(),
                Value<String?> routePlanifiee = const Value.absent(),
                Value<bool> isEnRetour = const Value.absent(),
                Value<String?> codeConfirmation = const Value.absent(),
                Value<bool> livraisonConfirmee = const Value.absent(),
                Value<DateTime?> heureRetard = const Value.absent(),
                Value<int> nombreTentativesCode = const Value.absent(),
                Value<bool> notificationEnvoyee = const Value.absent(),
                Value<String?> photoSignature = const Value.absent(),
                Value<double?> latitudeDepart = const Value.absent(),
                Value<double?> longitudeDepart = const Value.absent(),
                Value<double?> latitudeArrivee = const Value.absent(),
                Value<double?> longitudeArrivee = const Value.absent(),
                Value<double?> revenuVoyage = const Value.absent(),
                Value<int?> currencyId = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => VoyagesCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                name: name,
                status: status,
                writeDate: writeDate,
                createDate: createDate,
                dateDepartPrevue: dateDepartPrevue,
                dateArriveePrevue: dateArriveePrevue,
                dateDepartReelle: dateDepartReelle,
                dateArriveeReelle: dateArriveeReelle,
                compteurDepart: compteurDepart,
                compteurRetour: compteurRetour,
                vehicleId: vehicleId,
                vehicleName: vehicleName,
                chauffeurId: chauffeurId,
                chauffeurName: chauffeurName,
                transporteurId: transporteurId,
                cargaisonId: cargaisonId,
                cargaisonName: cargaisonName,
                agenceDepartId: agenceDepartId,
                agenceDepartName: agenceDepartName,
                agenceArriveeId: agenceArriveeId,
                agenceArriveeName: agenceArriveeName,
                agenceDepartIds: agenceDepartIds,
                zoneDeportIds: zoneDeportIds,
                agenceArriveeIds: agenceArriveeIds,
                zoneArriveeIds: zoneArriveeIds,
                instructionsParticulieres: instructionsParticulieres,
                createdAt: createdAt,
                updatedAt: updatedAt,
                distanceParcourue: distanceParcourue,
                routePlanifiee: routePlanifiee,
                isEnRetour: isEnRetour,
                codeConfirmation: codeConfirmation,
                livraisonConfirmee: livraisonConfirmee,
                heureRetard: heureRetard,
                nombreTentativesCode: nombreTentativesCode,
                notificationEnvoyee: notificationEnvoyee,
                photoSignature: photoSignature,
                latitudeDepart: latitudeDepart,
                longitudeDepart: longitudeDepart,
                latitudeArrivee: latitudeArrivee,
                longitudeArrivee: longitudeArrivee,
                revenuVoyage: revenuVoyage,
                currencyId: currencyId,
                synchronise: synchronise,
                active: active,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                required String name,
                required String status,
                Value<DateTime?> writeDate = const Value.absent(),
                Value<DateTime?> createDate = const Value.absent(),
                required DateTime dateDepartPrevue,
                required DateTime dateArriveePrevue,
                Value<DateTime?> dateDepartReelle = const Value.absent(),
                Value<DateTime?> dateArriveeReelle = const Value.absent(),
                Value<int?> compteurDepart = const Value.absent(),
                Value<int?> compteurRetour = const Value.absent(),
                required int vehicleId,
                Value<String?> vehicleName = const Value.absent(),
                required int chauffeurId,
                Value<String?> chauffeurName = const Value.absent(),
                Value<int?> transporteurId = const Value.absent(),
                required int cargaisonId,
                Value<String?> cargaisonName = const Value.absent(),
                Value<int?> agenceDepartId = const Value.absent(),
                Value<String?> agenceDepartName = const Value.absent(),
                Value<int?> agenceArriveeId = const Value.absent(),
                Value<String?> agenceArriveeName = const Value.absent(),
                Value<String?> agenceDepartIds = const Value.absent(),
                Value<String?> zoneDeportIds = const Value.absent(),
                Value<String?> agenceArriveeIds = const Value.absent(),
                Value<String?> zoneArriveeIds = const Value.absent(),
                Value<String?> instructionsParticulieres = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<double?> distanceParcourue = const Value.absent(),
                Value<String?> routePlanifiee = const Value.absent(),
                Value<bool> isEnRetour = const Value.absent(),
                Value<String?> codeConfirmation = const Value.absent(),
                Value<bool> livraisonConfirmee = const Value.absent(),
                Value<DateTime?> heureRetard = const Value.absent(),
                Value<int> nombreTentativesCode = const Value.absent(),
                Value<bool> notificationEnvoyee = const Value.absent(),
                Value<String?> photoSignature = const Value.absent(),
                Value<double?> latitudeDepart = const Value.absent(),
                Value<double?> longitudeDepart = const Value.absent(),
                Value<double?> latitudeArrivee = const Value.absent(),
                Value<double?> longitudeArrivee = const Value.absent(),
                Value<double?> revenuVoyage = const Value.absent(),
                Value<int?> currencyId = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => VoyagesCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                name: name,
                status: status,
                writeDate: writeDate,
                createDate: createDate,
                dateDepartPrevue: dateDepartPrevue,
                dateArriveePrevue: dateArriveePrevue,
                dateDepartReelle: dateDepartReelle,
                dateArriveeReelle: dateArriveeReelle,
                compteurDepart: compteurDepart,
                compteurRetour: compteurRetour,
                vehicleId: vehicleId,
                vehicleName: vehicleName,
                chauffeurId: chauffeurId,
                chauffeurName: chauffeurName,
                transporteurId: transporteurId,
                cargaisonId: cargaisonId,
                cargaisonName: cargaisonName,
                agenceDepartId: agenceDepartId,
                agenceDepartName: agenceDepartName,
                agenceArriveeId: agenceArriveeId,
                agenceArriveeName: agenceArriveeName,
                agenceDepartIds: agenceDepartIds,
                zoneDeportIds: zoneDeportIds,
                agenceArriveeIds: agenceArriveeIds,
                zoneArriveeIds: zoneArriveeIds,
                instructionsParticulieres: instructionsParticulieres,
                createdAt: createdAt,
                updatedAt: updatedAt,
                distanceParcourue: distanceParcourue,
                routePlanifiee: routePlanifiee,
                isEnRetour: isEnRetour,
                codeConfirmation: codeConfirmation,
                livraisonConfirmee: livraisonConfirmee,
                heureRetard: heureRetard,
                nombreTentativesCode: nombreTentativesCode,
                notificationEnvoyee: notificationEnvoyee,
                photoSignature: photoSignature,
                latitudeDepart: latitudeDepart,
                longitudeDepart: longitudeDepart,
                latitudeArrivee: latitudeArrivee,
                longitudeArrivee: longitudeArrivee,
                revenuVoyage: revenuVoyage,
                currencyId: currencyId,
                synchronise: synchronise,
                active: active,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VoyagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                reservationsRefs = false,
                chargementsRefs = false,
                dechargementsRefs = false,
                feedbacksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (reservationsRefs) db.reservations,
                    if (chargementsRefs) db.chargements,
                    if (dechargementsRefs) db.dechargements,
                    if (feedbacksRefs) db.feedbacks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (reservationsRefs)
                        await $_getPrefetchedData<
                          VoyageData,
                          $VoyagesTable,
                          ReservationData
                        >(
                          currentTable: table,
                          referencedTable: $$VoyagesTableReferences
                              ._reservationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoyagesTableReferences(
                                db,
                                table,
                                p0,
                              ).reservationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.voyageId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (chargementsRefs)
                        await $_getPrefetchedData<
                          VoyageData,
                          $VoyagesTable,
                          ChargementData
                        >(
                          currentTable: table,
                          referencedTable: $$VoyagesTableReferences
                              ._chargementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoyagesTableReferences(
                                db,
                                table,
                                p0,
                              ).chargementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.voyageId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (dechargementsRefs)
                        await $_getPrefetchedData<
                          VoyageData,
                          $VoyagesTable,
                          DechargementData
                        >(
                          currentTable: table,
                          referencedTable: $$VoyagesTableReferences
                              ._dechargementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoyagesTableReferences(
                                db,
                                table,
                                p0,
                              ).dechargementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.voyageId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (feedbacksRefs)
                        await $_getPrefetchedData<
                          VoyageData,
                          $VoyagesTable,
                          FeedbackData
                        >(
                          currentTable: table,
                          referencedTable: $$VoyagesTableReferences
                              ._feedbacksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VoyagesTableReferences(
                                db,
                                table,
                                p0,
                              ).feedbacksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.voyageId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VoyagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoyagesTable,
      VoyageData,
      $$VoyagesTableFilterComposer,
      $$VoyagesTableOrderingComposer,
      $$VoyagesTableAnnotationComposer,
      $$VoyagesTableCreateCompanionBuilder,
      $$VoyagesTableUpdateCompanionBuilder,
      (VoyageData, $$VoyagesTableReferences),
      VoyageData,
      PrefetchHooks Function({
        bool reservationsRefs,
        bool chargementsRefs,
        bool dechargementsRefs,
        bool feedbacksRefs,
      })
    >;
typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      required String name,
      required String licensePlate,
      required String typeVehicule,
      required String typeCarrosserie,
      Value<double?> ptac,
      Value<double?> tonnage,
      Value<double?> consommation100km,
      Value<double?> capaciteReservoir,
      required String disponibilite,
      Value<double?> odometer,
      Value<String?> model,
      Value<String?> brand,
      Value<String?> couleur,
      Value<int?> anneeConstruction,
      Value<String?> numeroMoteur,
      Value<String?> numeroChassis,
      Value<DateTime?> dateDernierEntretien,
      Value<double?> kilometrageProchainEntretien,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> synchronise,
      Value<bool> active,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<int> id,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<String> name,
      Value<String> licensePlate,
      Value<String> typeVehicule,
      Value<String> typeCarrosserie,
      Value<double?> ptac,
      Value<double?> tonnage,
      Value<double?> consommation100km,
      Value<double?> capaciteReservoir,
      Value<String> disponibilite,
      Value<double?> odometer,
      Value<String?> model,
      Value<String?> brand,
      Value<String?> couleur,
      Value<int?> anneeConstruction,
      Value<String?> numeroMoteur,
      Value<String?> numeroChassis,
      Value<DateTime?> dateDernierEntretien,
      Value<double?> kilometrageProchainEntretien,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> synchronise,
      Value<bool> active,
    });

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeVehicule => $composableBuilder(
    column: $table.typeVehicule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeCarrosserie => $composableBuilder(
    column: $table.typeCarrosserie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ptac => $composableBuilder(
    column: $table.ptac,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tonnage => $composableBuilder(
    column: $table.tonnage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get consommation100km => $composableBuilder(
    column: $table.consommation100km,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get capaciteReservoir => $composableBuilder(
    column: $table.capaciteReservoir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disponibilite => $composableBuilder(
    column: $table.disponibilite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get couleur => $composableBuilder(
    column: $table.couleur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anneeConstruction => $composableBuilder(
    column: $table.anneeConstruction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numeroMoteur => $composableBuilder(
    column: $table.numeroMoteur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numeroChassis => $composableBuilder(
    column: $table.numeroChassis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDernierEntretien => $composableBuilder(
    column: $table.dateDernierEntretien,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kilometrageProchainEntretien => $composableBuilder(
    column: $table.kilometrageProchainEntretien,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeVehicule => $composableBuilder(
    column: $table.typeVehicule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeCarrosserie => $composableBuilder(
    column: $table.typeCarrosserie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ptac => $composableBuilder(
    column: $table.ptac,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tonnage => $composableBuilder(
    column: $table.tonnage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get consommation100km => $composableBuilder(
    column: $table.consommation100km,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get capaciteReservoir => $composableBuilder(
    column: $table.capaciteReservoir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disponibilite => $composableBuilder(
    column: $table.disponibilite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get couleur => $composableBuilder(
    column: $table.couleur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anneeConstruction => $composableBuilder(
    column: $table.anneeConstruction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numeroMoteur => $composableBuilder(
    column: $table.numeroMoteur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numeroChassis => $composableBuilder(
    column: $table.numeroChassis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDernierEntretien => $composableBuilder(
    column: $table.dateDernierEntretien,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kilometrageProchainEntretien =>
      $composableBuilder(
        column: $table.kilometrageProchainEntretien,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get typeVehicule => $composableBuilder(
    column: $table.typeVehicule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get typeCarrosserie => $composableBuilder(
    column: $table.typeCarrosserie,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ptac =>
      $composableBuilder(column: $table.ptac, builder: (column) => column);

  GeneratedColumn<double> get tonnage =>
      $composableBuilder(column: $table.tonnage, builder: (column) => column);

  GeneratedColumn<double> get consommation100km => $composableBuilder(
    column: $table.consommation100km,
    builder: (column) => column,
  );

  GeneratedColumn<double> get capaciteReservoir => $composableBuilder(
    column: $table.capaciteReservoir,
    builder: (column) => column,
  );

  GeneratedColumn<String> get disponibilite => $composableBuilder(
    column: $table.disponibilite,
    builder: (column) => column,
  );

  GeneratedColumn<double> get odometer =>
      $composableBuilder(column: $table.odometer, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get couleur =>
      $composableBuilder(column: $table.couleur, builder: (column) => column);

  GeneratedColumn<int> get anneeConstruction => $composableBuilder(
    column: $table.anneeConstruction,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numeroMoteur => $composableBuilder(
    column: $table.numeroMoteur,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numeroChassis => $composableBuilder(
    column: $table.numeroChassis,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateDernierEntretien => $composableBuilder(
    column: $table.dateDernierEntretien,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kilometrageProchainEntretien =>
      $composableBuilder(
        column: $table.kilometrageProchainEntretien,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          VehicleData,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (
            VehicleData,
            BaseReferences<_$AppDatabase, $VehiclesTable, VehicleData>,
          ),
          VehicleData,
          PrefetchHooks Function()
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> licensePlate = const Value.absent(),
                Value<String> typeVehicule = const Value.absent(),
                Value<String> typeCarrosserie = const Value.absent(),
                Value<double?> ptac = const Value.absent(),
                Value<double?> tonnage = const Value.absent(),
                Value<double?> consommation100km = const Value.absent(),
                Value<double?> capaciteReservoir = const Value.absent(),
                Value<String> disponibilite = const Value.absent(),
                Value<double?> odometer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> couleur = const Value.absent(),
                Value<int?> anneeConstruction = const Value.absent(),
                Value<String?> numeroMoteur = const Value.absent(),
                Value<String?> numeroChassis = const Value.absent(),
                Value<DateTime?> dateDernierEntretien = const Value.absent(),
                Value<double?> kilometrageProchainEntretien =
                    const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                serverId: serverId,
                writeDate: writeDate,
                name: name,
                licensePlate: licensePlate,
                typeVehicule: typeVehicule,
                typeCarrosserie: typeCarrosserie,
                ptac: ptac,
                tonnage: tonnage,
                consommation100km: consommation100km,
                capaciteReservoir: capaciteReservoir,
                disponibilite: disponibilite,
                odometer: odometer,
                model: model,
                brand: brand,
                couleur: couleur,
                anneeConstruction: anneeConstruction,
                numeroMoteur: numeroMoteur,
                numeroChassis: numeroChassis,
                dateDernierEntretien: dateDernierEntretien,
                kilometrageProchainEntretien: kilometrageProchainEntretien,
                createdAt: createdAt,
                updatedAt: updatedAt,
                synchronise: synchronise,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                required String name,
                required String licensePlate,
                required String typeVehicule,
                required String typeCarrosserie,
                Value<double?> ptac = const Value.absent(),
                Value<double?> tonnage = const Value.absent(),
                Value<double?> consommation100km = const Value.absent(),
                Value<double?> capaciteReservoir = const Value.absent(),
                required String disponibilite,
                Value<double?> odometer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> couleur = const Value.absent(),
                Value<int?> anneeConstruction = const Value.absent(),
                Value<String?> numeroMoteur = const Value.absent(),
                Value<String?> numeroChassis = const Value.absent(),
                Value<DateTime?> dateDernierEntretien = const Value.absent(),
                Value<double?> kilometrageProchainEntretien =
                    const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                serverId: serverId,
                writeDate: writeDate,
                name: name,
                licensePlate: licensePlate,
                typeVehicule: typeVehicule,
                typeCarrosserie: typeCarrosserie,
                ptac: ptac,
                tonnage: tonnage,
                consommation100km: consommation100km,
                capaciteReservoir: capaciteReservoir,
                disponibilite: disponibilite,
                odometer: odometer,
                model: model,
                brand: brand,
                couleur: couleur,
                anneeConstruction: anneeConstruction,
                numeroMoteur: numeroMoteur,
                numeroChassis: numeroChassis,
                dateDernierEntretien: dateDernierEntretien,
                kilometrageProchainEntretien: kilometrageProchainEntretien,
                createdAt: createdAt,
                updatedAt: updatedAt,
                synchronise: synchronise,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      VehicleData,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (VehicleData, BaseReferences<_$AppDatabase, $VehiclesTable, VehicleData>),
      VehicleData,
      PrefetchHooks Function()
    >;
typedef $$IncidentsTableCreateCompanionBuilder =
    IncidentsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int?> voyageId,
      Value<int?> vehicleId,
      Value<int?> chauffeurId,
      required String typeIncident,
      required String gravite,
      required DateTime dateIncident,
      required double latitude,
      required double longitude,
      required String description,
      Value<String?> fichierPath,
      Value<String?> fichierUrl,
      required String status,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<String?> lieuIncident,
      Value<String?> observations,
      Value<bool> notificationEnvoyee,
      Value<bool> synchronise,
      Value<String?> photoPath,
      Value<String?> videoPath,
      Value<bool> active,
    });
typedef $$IncidentsTableUpdateCompanionBuilder =
    IncidentsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int?> voyageId,
      Value<int?> vehicleId,
      Value<int?> chauffeurId,
      Value<String> typeIncident,
      Value<String> gravite,
      Value<DateTime> dateIncident,
      Value<double> latitude,
      Value<double> longitude,
      Value<String> description,
      Value<String?> fichierPath,
      Value<String?> fichierUrl,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String?> lieuIncident,
      Value<String?> observations,
      Value<bool> notificationEnvoyee,
      Value<bool> synchronise,
      Value<String?> photoPath,
      Value<String?> videoPath,
      Value<bool> active,
    });

class $$IncidentsTableFilterComposer
    extends Composer<_$AppDatabase, $IncidentsTable> {
  $$IncidentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeIncident => $composableBuilder(
    column: $table.typeIncident,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gravite => $composableBuilder(
    column: $table.gravite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateIncident => $composableBuilder(
    column: $table.dateIncident,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fichierUrl => $composableBuilder(
    column: $table.fichierUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lieuIncident => $composableBuilder(
    column: $table.lieuIncident,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoPath => $composableBuilder(
    column: $table.videoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IncidentsTableOrderingComposer
    extends Composer<_$AppDatabase, $IncidentsTable> {
  $$IncidentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeIncident => $composableBuilder(
    column: $table.typeIncident,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gravite => $composableBuilder(
    column: $table.gravite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateIncident => $composableBuilder(
    column: $table.dateIncident,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fichierUrl => $composableBuilder(
    column: $table.fichierUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lieuIncident => $composableBuilder(
    column: $table.lieuIncident,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoPath => $composableBuilder(
    column: $table.videoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IncidentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncidentsTable> {
  $$IncidentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<int> get voyageId =>
      $composableBuilder(column: $table.voyageId, builder: (column) => column);

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get typeIncident => $composableBuilder(
    column: $table.typeIncident,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gravite =>
      $composableBuilder(column: $table.gravite, builder: (column) => column);

  GeneratedColumn<DateTime> get dateIncident => $composableBuilder(
    column: $table.dateIncident,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fichierUrl => $composableBuilder(
    column: $table.fichierUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get lieuIncident => $composableBuilder(
    column: $table.lieuIncident,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationEnvoyee => $composableBuilder(
    column: $table.notificationEnvoyee,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get videoPath =>
      $composableBuilder(column: $table.videoPath, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$IncidentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IncidentsTable,
          IncidentData,
          $$IncidentsTableFilterComposer,
          $$IncidentsTableOrderingComposer,
          $$IncidentsTableAnnotationComposer,
          $$IncidentsTableCreateCompanionBuilder,
          $$IncidentsTableUpdateCompanionBuilder,
          (
            IncidentData,
            BaseReferences<_$AppDatabase, $IncidentsTable, IncidentData>,
          ),
          IncidentData,
          PrefetchHooks Function()
        > {
  $$IncidentsTableTableManager(_$AppDatabase db, $IncidentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncidentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncidentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncidentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> chauffeurId = const Value.absent(),
                Value<String> typeIncident = const Value.absent(),
                Value<String> gravite = const Value.absent(),
                Value<DateTime> dateIncident = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> fichierPath = const Value.absent(),
                Value<String?> fichierUrl = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> lieuIncident = const Value.absent(),
                Value<String?> observations = const Value.absent(),
                Value<bool> notificationEnvoyee = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> videoPath = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => IncidentsCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                vehicleId: vehicleId,
                chauffeurId: chauffeurId,
                typeIncident: typeIncident,
                gravite: gravite,
                dateIncident: dateIncident,
                latitude: latitude,
                longitude: longitude,
                description: description,
                fichierPath: fichierPath,
                fichierUrl: fichierUrl,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lieuIncident: lieuIncident,
                observations: observations,
                notificationEnvoyee: notificationEnvoyee,
                synchronise: synchronise,
                photoPath: photoPath,
                videoPath: videoPath,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> chauffeurId = const Value.absent(),
                required String typeIncident,
                required String gravite,
                required DateTime dateIncident,
                required double latitude,
                required double longitude,
                required String description,
                Value<String?> fichierPath = const Value.absent(),
                Value<String?> fichierUrl = const Value.absent(),
                required String status,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<String?> lieuIncident = const Value.absent(),
                Value<String?> observations = const Value.absent(),
                Value<bool> notificationEnvoyee = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> videoPath = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => IncidentsCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                vehicleId: vehicleId,
                chauffeurId: chauffeurId,
                typeIncident: typeIncident,
                gravite: gravite,
                dateIncident: dateIncident,
                latitude: latitude,
                longitude: longitude,
                description: description,
                fichierPath: fichierPath,
                fichierUrl: fichierUrl,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lieuIncident: lieuIncident,
                observations: observations,
                notificationEnvoyee: notificationEnvoyee,
                synchronise: synchronise,
                photoPath: photoPath,
                videoPath: videoPath,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IncidentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IncidentsTable,
      IncidentData,
      $$IncidentsTableFilterComposer,
      $$IncidentsTableOrderingComposer,
      $$IncidentsTableAnnotationComposer,
      $$IncidentsTableCreateCompanionBuilder,
      $$IncidentsTableUpdateCompanionBuilder,
      (
        IncidentData,
        BaseReferences<_$AppDatabase, $IncidentsTable, IncidentData>,
      ),
      IncidentData,
      PrefetchHooks Function()
    >;
typedef $$DepensesTableCreateCompanionBuilder =
    DepensesCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int?> voyageId,
      Value<int?> vehicleId,
      required String typeDepense,
      required DateTime dateDepense,
      required double montantHt,
      Value<double?> montantTva,
      Value<double?> montantTtc,
      Value<int?> currencyId,
      required String description,
      required String status,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<double?> litreCarburant,
      Value<int?> odometreCarburant,
      Value<String?> observations,
      Value<bool> synchronisee,
      Value<String?> photoPath,
      Value<bool> active,
    });
typedef $$DepensesTableUpdateCompanionBuilder =
    DepensesCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int?> voyageId,
      Value<int?> vehicleId,
      Value<String> typeDepense,
      Value<DateTime> dateDepense,
      Value<double> montantHt,
      Value<double?> montantTva,
      Value<double?> montantTtc,
      Value<int?> currencyId,
      Value<String> description,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<double?> litreCarburant,
      Value<int?> odometreCarburant,
      Value<String?> observations,
      Value<bool> synchronisee,
      Value<String?> photoPath,
      Value<bool> active,
    });

class $$DepensesTableFilterComposer
    extends Composer<_$AppDatabase, $DepensesTable> {
  $$DepensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeDepense => $composableBuilder(
    column: $table.typeDepense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDepense => $composableBuilder(
    column: $table.dateDepense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montantHt => $composableBuilder(
    column: $table.montantHt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montantTva => $composableBuilder(
    column: $table.montantTva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montantTtc => $composableBuilder(
    column: $table.montantTtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get litreCarburant => $composableBuilder(
    column: $table.litreCarburant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometreCarburant => $composableBuilder(
    column: $table.odometreCarburant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DepensesTableOrderingComposer
    extends Composer<_$AppDatabase, $DepensesTable> {
  $$DepensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeDepense => $composableBuilder(
    column: $table.typeDepense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDepense => $composableBuilder(
    column: $table.dateDepense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montantHt => $composableBuilder(
    column: $table.montantHt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montantTva => $composableBuilder(
    column: $table.montantTva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montantTtc => $composableBuilder(
    column: $table.montantTtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get litreCarburant => $composableBuilder(
    column: $table.litreCarburant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometreCarburant => $composableBuilder(
    column: $table.odometreCarburant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DepensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepensesTable> {
  $$DepensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<int> get voyageId =>
      $composableBuilder(column: $table.voyageId, builder: (column) => column);

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<String> get typeDepense => $composableBuilder(
    column: $table.typeDepense,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateDepense => $composableBuilder(
    column: $table.dateDepense,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montantHt =>
      $composableBuilder(column: $table.montantHt, builder: (column) => column);

  GeneratedColumn<double> get montantTva => $composableBuilder(
    column: $table.montantTva,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montantTtc => $composableBuilder(
    column: $table.montantTtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyId => $composableBuilder(
    column: $table.currencyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<double> get litreCarburant => $composableBuilder(
    column: $table.litreCarburant,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometreCarburant => $composableBuilder(
    column: $table.odometreCarburant,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observations => $composableBuilder(
    column: $table.observations,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$DepensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepensesTable,
          DepenseData,
          $$DepensesTableFilterComposer,
          $$DepensesTableOrderingComposer,
          $$DepensesTableAnnotationComposer,
          $$DepensesTableCreateCompanionBuilder,
          $$DepensesTableUpdateCompanionBuilder,
          (
            DepenseData,
            BaseReferences<_$AppDatabase, $DepensesTable, DepenseData>,
          ),
          DepenseData,
          PrefetchHooks Function()
        > {
  $$DepensesTableTableManager(_$AppDatabase db, $DepensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<String> typeDepense = const Value.absent(),
                Value<DateTime> dateDepense = const Value.absent(),
                Value<double> montantHt = const Value.absent(),
                Value<double?> montantTva = const Value.absent(),
                Value<double?> montantTtc = const Value.absent(),
                Value<int?> currencyId = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<double?> litreCarburant = const Value.absent(),
                Value<int?> odometreCarburant = const Value.absent(),
                Value<String?> observations = const Value.absent(),
                Value<bool> synchronisee = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => DepensesCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                vehicleId: vehicleId,
                typeDepense: typeDepense,
                dateDepense: dateDepense,
                montantHt: montantHt,
                montantTva: montantTva,
                montantTtc: montantTtc,
                currencyId: currencyId,
                description: description,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                litreCarburant: litreCarburant,
                odometreCarburant: odometreCarburant,
                observations: observations,
                synchronisee: synchronisee,
                photoPath: photoPath,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                required String typeDepense,
                required DateTime dateDepense,
                required double montantHt,
                Value<double?> montantTva = const Value.absent(),
                Value<double?> montantTtc = const Value.absent(),
                Value<int?> currencyId = const Value.absent(),
                required String description,
                required String status,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<double?> litreCarburant = const Value.absent(),
                Value<int?> odometreCarburant = const Value.absent(),
                Value<String?> observations = const Value.absent(),
                Value<bool> synchronisee = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => DepensesCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                vehicleId: vehicleId,
                typeDepense: typeDepense,
                dateDepense: dateDepense,
                montantHt: montantHt,
                montantTva: montantTva,
                montantTtc: montantTtc,
                currencyId: currencyId,
                description: description,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                litreCarburant: litreCarburant,
                odometreCarburant: odometreCarburant,
                observations: observations,
                synchronisee: synchronisee,
                photoPath: photoPath,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DepensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepensesTable,
      DepenseData,
      $$DepensesTableFilterComposer,
      $$DepensesTableOrderingComposer,
      $$DepensesTableAnnotationComposer,
      $$DepensesTableCreateCompanionBuilder,
      $$DepensesTableUpdateCompanionBuilder,
      (DepenseData, BaseReferences<_$AppDatabase, $DepensesTable, DepenseData>),
      DepenseData,
      PrefetchHooks Function()
    >;
typedef $$GpsPositionsTableCreateCompanionBuilder =
    GpsPositionsCompanion Function({
      Value<int> id,
      required int voyageId,
      required double latitude,
      required double longitude,
      required DateTime timestamp,
      Value<double?> altitude,
      Value<double?> precision,
      Value<double?> vitesse,
      Value<String?> adresse,
      Value<bool> synchronisee,
      Value<String?> commentaire,
    });
typedef $$GpsPositionsTableUpdateCompanionBuilder =
    GpsPositionsCompanion Function({
      Value<int> id,
      Value<int> voyageId,
      Value<double> latitude,
      Value<double> longitude,
      Value<DateTime> timestamp,
      Value<double?> altitude,
      Value<double?> precision,
      Value<double?> vitesse,
      Value<String?> adresse,
      Value<bool> synchronisee,
      Value<String?> commentaire,
    });

class $$GpsPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $GpsPositionsTable> {
  $$GpsPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precision => $composableBuilder(
    column: $table.precision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vitesse => $composableBuilder(
    column: $table.vitesse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adresse => $composableBuilder(
    column: $table.adresse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentaire => $composableBuilder(
    column: $table.commentaire,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GpsPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GpsPositionsTable> {
  $$GpsPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precision => $composableBuilder(
    column: $table.precision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vitesse => $composableBuilder(
    column: $table.vitesse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adresse => $composableBuilder(
    column: $table.adresse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentaire => $composableBuilder(
    column: $table.commentaire,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GpsPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GpsPositionsTable> {
  $$GpsPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get voyageId =>
      $composableBuilder(column: $table.voyageId, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumn<double> get precision =>
      $composableBuilder(column: $table.precision, builder: (column) => column);

  GeneratedColumn<double> get vitesse =>
      $composableBuilder(column: $table.vitesse, builder: (column) => column);

  GeneratedColumn<String> get adresse =>
      $composableBuilder(column: $table.adresse, builder: (column) => column);

  GeneratedColumn<bool> get synchronisee => $composableBuilder(
    column: $table.synchronisee,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentaire => $composableBuilder(
    column: $table.commentaire,
    builder: (column) => column,
  );
}

class $$GpsPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GpsPositionsTable,
          GpsPositionData,
          $$GpsPositionsTableFilterComposer,
          $$GpsPositionsTableOrderingComposer,
          $$GpsPositionsTableAnnotationComposer,
          $$GpsPositionsTableCreateCompanionBuilder,
          $$GpsPositionsTableUpdateCompanionBuilder,
          (
            GpsPositionData,
            BaseReferences<_$AppDatabase, $GpsPositionsTable, GpsPositionData>,
          ),
          GpsPositionData,
          PrefetchHooks Function()
        > {
  $$GpsPositionsTableTableManager(_$AppDatabase db, $GpsPositionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GpsPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GpsPositionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GpsPositionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> voyageId = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<double?> precision = const Value.absent(),
                Value<double?> vitesse = const Value.absent(),
                Value<String?> adresse = const Value.absent(),
                Value<bool> synchronisee = const Value.absent(),
                Value<String?> commentaire = const Value.absent(),
              }) => GpsPositionsCompanion(
                id: id,
                voyageId: voyageId,
                latitude: latitude,
                longitude: longitude,
                timestamp: timestamp,
                altitude: altitude,
                precision: precision,
                vitesse: vitesse,
                adresse: adresse,
                synchronisee: synchronisee,
                commentaire: commentaire,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int voyageId,
                required double latitude,
                required double longitude,
                required DateTime timestamp,
                Value<double?> altitude = const Value.absent(),
                Value<double?> precision = const Value.absent(),
                Value<double?> vitesse = const Value.absent(),
                Value<String?> adresse = const Value.absent(),
                Value<bool> synchronisee = const Value.absent(),
                Value<String?> commentaire = const Value.absent(),
              }) => GpsPositionsCompanion.insert(
                id: id,
                voyageId: voyageId,
                latitude: latitude,
                longitude: longitude,
                timestamp: timestamp,
                altitude: altitude,
                precision: precision,
                vitesse: vitesse,
                adresse: adresse,
                synchronisee: synchronisee,
                commentaire: commentaire,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GpsPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GpsPositionsTable,
      GpsPositionData,
      $$GpsPositionsTableFilterComposer,
      $$GpsPositionsTableOrderingComposer,
      $$GpsPositionsTableAnnotationComposer,
      $$GpsPositionsTableCreateCompanionBuilder,
      $$GpsPositionsTableUpdateCompanionBuilder,
      (
        GpsPositionData,
        BaseReferences<_$AppDatabase, $GpsPositionsTable, GpsPositionData>,
      ),
      GpsPositionData,
      PrefetchHooks Function()
    >;
typedef $$MessagesTableCreateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> id,
      required int voyageId,
      required int expediteurId,
      required String expediteurNom,
      required String contenu,
      required DateTime timestamp,
      required String type,
      Value<bool> lu,
      Value<bool> synchronise,
      Value<String?> pieceJointe,
      Value<bool> estUrgent,
      Value<String?> reponseA,
    });
typedef $$MessagesTableUpdateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> id,
      Value<int> voyageId,
      Value<int> expediteurId,
      Value<String> expediteurNom,
      Value<String> contenu,
      Value<DateTime> timestamp,
      Value<String> type,
      Value<bool> lu,
      Value<bool> synchronise,
      Value<String?> pieceJointe,
      Value<bool> estUrgent,
      Value<String?> reponseA,
    });

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expediteurId => $composableBuilder(
    column: $table.expediteurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expediteurNom => $composableBuilder(
    column: $table.expediteurNom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contenu => $composableBuilder(
    column: $table.contenu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lu => $composableBuilder(
    column: $table.lu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pieceJointe => $composableBuilder(
    column: $table.pieceJointe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get estUrgent => $composableBuilder(
    column: $table.estUrgent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reponseA => $composableBuilder(
    column: $table.reponseA,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expediteurId => $composableBuilder(
    column: $table.expediteurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expediteurNom => $composableBuilder(
    column: $table.expediteurNom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contenu => $composableBuilder(
    column: $table.contenu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lu => $composableBuilder(
    column: $table.lu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pieceJointe => $composableBuilder(
    column: $table.pieceJointe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get estUrgent => $composableBuilder(
    column: $table.estUrgent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reponseA => $composableBuilder(
    column: $table.reponseA,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get voyageId =>
      $composableBuilder(column: $table.voyageId, builder: (column) => column);

  GeneratedColumn<int> get expediteurId => $composableBuilder(
    column: $table.expediteurId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expediteurNom => $composableBuilder(
    column: $table.expediteurNom,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contenu =>
      $composableBuilder(column: $table.contenu, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get lu =>
      $composableBuilder(column: $table.lu, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pieceJointe => $composableBuilder(
    column: $table.pieceJointe,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get estUrgent =>
      $composableBuilder(column: $table.estUrgent, builder: (column) => column);

  GeneratedColumn<String> get reponseA =>
      $composableBuilder(column: $table.reponseA, builder: (column) => column);
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessagesTable,
          MessageData,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (
            MessageData,
            BaseReferences<_$AppDatabase, $MessagesTable, MessageData>,
          ),
          MessageData,
          PrefetchHooks Function()
        > {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> voyageId = const Value.absent(),
                Value<int> expediteurId = const Value.absent(),
                Value<String> expediteurNom = const Value.absent(),
                Value<String> contenu = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool> lu = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> pieceJointe = const Value.absent(),
                Value<bool> estUrgent = const Value.absent(),
                Value<String?> reponseA = const Value.absent(),
              }) => MessagesCompanion(
                id: id,
                voyageId: voyageId,
                expediteurId: expediteurId,
                expediteurNom: expediteurNom,
                contenu: contenu,
                timestamp: timestamp,
                type: type,
                lu: lu,
                synchronise: synchronise,
                pieceJointe: pieceJointe,
                estUrgent: estUrgent,
                reponseA: reponseA,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int voyageId,
                required int expediteurId,
                required String expediteurNom,
                required String contenu,
                required DateTime timestamp,
                required String type,
                Value<bool> lu = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> pieceJointe = const Value.absent(),
                Value<bool> estUrgent = const Value.absent(),
                Value<String?> reponseA = const Value.absent(),
              }) => MessagesCompanion.insert(
                id: id,
                voyageId: voyageId,
                expediteurId: expediteurId,
                expediteurNom: expediteurNom,
                contenu: contenu,
                timestamp: timestamp,
                type: type,
                lu: lu,
                synchronise: synchronise,
                pieceJointe: pieceJointe,
                estUrgent: estUrgent,
                reponseA: reponseA,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessagesTable,
      MessageData,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (MessageData, BaseReferences<_$AppDatabase, $MessagesTable, MessageData>),
      MessageData,
      PrefetchHooks Function()
    >;
typedef $$PlanningsTableCreateCompanionBuilder =
    PlanningsCompanion Function({
      Value<int> id,
      required String name,
      required String status,
      required DateTime dateDebut,
      required DateTime dateFin,
      required double dureeHeures,
      required int vehicleId,
      required int chauffeurId,
      Value<int?> cargaisonId,
      Value<int?> voyageId,
      required String activiteType,
      Value<String?> motif,
      Value<String?> notes,
      required String planningPriority,
      Value<String?> notesPlanification,
      Value<double?> slaDelaiAffectation,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> synchronise,
    });
typedef $$PlanningsTableUpdateCompanionBuilder =
    PlanningsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> status,
      Value<DateTime> dateDebut,
      Value<DateTime> dateFin,
      Value<double> dureeHeures,
      Value<int> vehicleId,
      Value<int> chauffeurId,
      Value<int?> cargaisonId,
      Value<int?> voyageId,
      Value<String> activiteType,
      Value<String?> motif,
      Value<String?> notes,
      Value<String> planningPriority,
      Value<String?> notesPlanification,
      Value<double?> slaDelaiAffectation,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> synchronise,
    });

class $$PlanningsTableFilterComposer
    extends Composer<_$AppDatabase, $PlanningsTable> {
  $$PlanningsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDebut => $composableBuilder(
    column: $table.dateDebut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateFin => $composableBuilder(
    column: $table.dateFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motif => $composableBuilder(
    column: $table.motif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get slaDelaiAffectation => $composableBuilder(
    column: $table.slaDelaiAffectation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanningsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanningsTable> {
  $$PlanningsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDebut => $composableBuilder(
    column: $table.dateDebut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateFin => $composableBuilder(
    column: $table.dateFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voyageId => $composableBuilder(
    column: $table.voyageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motif => $composableBuilder(
    column: $table.motif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get slaDelaiAffectation => $composableBuilder(
    column: $table.slaDelaiAffectation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanningsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanningsTable> {
  $$PlanningsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get dateDebut =>
      $composableBuilder(column: $table.dateDebut, builder: (column) => column);

  GeneratedColumn<DateTime> get dateFin =>
      $composableBuilder(column: $table.dateFin, builder: (column) => column);

  GeneratedColumn<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get voyageId =>
      $composableBuilder(column: $table.voyageId, builder: (column) => column);

  GeneratedColumn<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motif =>
      $composableBuilder(column: $table.motif, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => column,
  );

  GeneratedColumn<double> get slaDelaiAffectation => $composableBuilder(
    column: $table.slaDelaiAffectation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );
}

class $$PlanningsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanningsTable,
          PlanningData,
          $$PlanningsTableFilterComposer,
          $$PlanningsTableOrderingComposer,
          $$PlanningsTableAnnotationComposer,
          $$PlanningsTableCreateCompanionBuilder,
          $$PlanningsTableUpdateCompanionBuilder,
          (
            PlanningData,
            BaseReferences<_$AppDatabase, $PlanningsTable, PlanningData>,
          ),
          PlanningData,
          PrefetchHooks Function()
        > {
  $$PlanningsTableTableManager(_$AppDatabase db, $PlanningsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanningsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanningsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanningsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> dateDebut = const Value.absent(),
                Value<DateTime> dateFin = const Value.absent(),
                Value<double> dureeHeures = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<int> chauffeurId = const Value.absent(),
                Value<int?> cargaisonId = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<String> activiteType = const Value.absent(),
                Value<String?> motif = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> planningPriority = const Value.absent(),
                Value<String?> notesPlanification = const Value.absent(),
                Value<double?> slaDelaiAffectation = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
              }) => PlanningsCompanion(
                id: id,
                name: name,
                status: status,
                dateDebut: dateDebut,
                dateFin: dateFin,
                dureeHeures: dureeHeures,
                vehicleId: vehicleId,
                chauffeurId: chauffeurId,
                cargaisonId: cargaisonId,
                voyageId: voyageId,
                activiteType: activiteType,
                motif: motif,
                notes: notes,
                planningPriority: planningPriority,
                notesPlanification: notesPlanification,
                slaDelaiAffectation: slaDelaiAffectation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                synchronise: synchronise,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String status,
                required DateTime dateDebut,
                required DateTime dateFin,
                required double dureeHeures,
                required int vehicleId,
                required int chauffeurId,
                Value<int?> cargaisonId = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                required String activiteType,
                Value<String?> motif = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String planningPriority,
                Value<String?> notesPlanification = const Value.absent(),
                Value<double?> slaDelaiAffectation = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> synchronise = const Value.absent(),
              }) => PlanningsCompanion.insert(
                id: id,
                name: name,
                status: status,
                dateDebut: dateDebut,
                dateFin: dateFin,
                dureeHeures: dureeHeures,
                vehicleId: vehicleId,
                chauffeurId: chauffeurId,
                cargaisonId: cargaisonId,
                voyageId: voyageId,
                activiteType: activiteType,
                motif: motif,
                notes: notes,
                planningPriority: planningPriority,
                notesPlanification: notesPlanification,
                slaDelaiAffectation: slaDelaiAffectation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                synchronise: synchronise,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanningsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanningsTable,
      PlanningData,
      $$PlanningsTableFilterComposer,
      $$PlanningsTableOrderingComposer,
      $$PlanningsTableAnnotationComposer,
      $$PlanningsTableCreateCompanionBuilder,
      $$PlanningsTableUpdateCompanionBuilder,
      (
        PlanningData,
        BaseReferences<_$AppDatabase, $PlanningsTable, PlanningData>,
      ),
      PlanningData,
      PrefetchHooks Function()
    >;
typedef $$DocumentsTableCreateCompanionBuilder =
    DocumentsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      required String name,
      required String typeDocument,
      required String status,
      required DateTime dateEmission,
      required DateTime dateExpiration,
      required int delaisAlert,
      Value<bool> isBlocking,
      Value<int?> vehicleId,
      Value<int?> partnerId,
      Value<String?> fichierPath,
      Value<String?> nomFichier,
      Value<bool> active,
      Value<bool> synchronise,
    });
typedef $$DocumentsTableUpdateCompanionBuilder =
    DocumentsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<String> name,
      Value<String> typeDocument,
      Value<String> status,
      Value<DateTime> dateEmission,
      Value<DateTime> dateExpiration,
      Value<int> delaisAlert,
      Value<bool> isBlocking,
      Value<int?> vehicleId,
      Value<int?> partnerId,
      Value<String?> fichierPath,
      Value<String?> nomFichier,
      Value<bool> active,
      Value<bool> synchronise,
    });

class $$DocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeDocument => $composableBuilder(
    column: $table.typeDocument,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateExpiration => $composableBuilder(
    column: $table.dateExpiration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get delaisAlert => $composableBuilder(
    column: $table.delaisAlert,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBlocking => $composableBuilder(
    column: $table.isBlocking,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nomFichier => $composableBuilder(
    column: $table.nomFichier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeDocument => $composableBuilder(
    column: $table.typeDocument,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateExpiration => $composableBuilder(
    column: $table.dateExpiration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get delaisAlert => $composableBuilder(
    column: $table.delaisAlert,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocking => $composableBuilder(
    column: $table.isBlocking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nomFichier => $composableBuilder(
    column: $table.nomFichier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get typeDocument => $composableBuilder(
    column: $table.typeDocument,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateExpiration => $composableBuilder(
    column: $table.dateExpiration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get delaisAlert => $composableBuilder(
    column: $table.delaisAlert,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBlocking => $composableBuilder(
    column: $table.isBlocking,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get fichierPath => $composableBuilder(
    column: $table.fichierPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nomFichier => $composableBuilder(
    column: $table.nomFichier,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );
}

class $$DocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentsTable,
          DocumentData,
          $$DocumentsTableFilterComposer,
          $$DocumentsTableOrderingComposer,
          $$DocumentsTableAnnotationComposer,
          $$DocumentsTableCreateCompanionBuilder,
          $$DocumentsTableUpdateCompanionBuilder,
          (
            DocumentData,
            BaseReferences<_$AppDatabase, $DocumentsTable, DocumentData>,
          ),
          DocumentData,
          PrefetchHooks Function()
        > {
  $$DocumentsTableTableManager(_$AppDatabase db, $DocumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> typeDocument = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> dateEmission = const Value.absent(),
                Value<DateTime> dateExpiration = const Value.absent(),
                Value<int> delaisAlert = const Value.absent(),
                Value<bool> isBlocking = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> partnerId = const Value.absent(),
                Value<String?> fichierPath = const Value.absent(),
                Value<String?> nomFichier = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
              }) => DocumentsCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                name: name,
                typeDocument: typeDocument,
                status: status,
                dateEmission: dateEmission,
                dateExpiration: dateExpiration,
                delaisAlert: delaisAlert,
                isBlocking: isBlocking,
                vehicleId: vehicleId,
                partnerId: partnerId,
                fichierPath: fichierPath,
                nomFichier: nomFichier,
                active: active,
                synchronise: synchronise,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                required String name,
                required String typeDocument,
                required String status,
                required DateTime dateEmission,
                required DateTime dateExpiration,
                required int delaisAlert,
                Value<bool> isBlocking = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> partnerId = const Value.absent(),
                Value<String?> fichierPath = const Value.absent(),
                Value<String?> nomFichier = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
              }) => DocumentsCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                name: name,
                typeDocument: typeDocument,
                status: status,
                dateEmission: dateEmission,
                dateExpiration: dateExpiration,
                delaisAlert: delaisAlert,
                isBlocking: isBlocking,
                vehicleId: vehicleId,
                partnerId: partnerId,
                fichierPath: fichierPath,
                nomFichier: nomFichier,
                active: active,
                synchronise: synchronise,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentsTable,
      DocumentData,
      $$DocumentsTableFilterComposer,
      $$DocumentsTableOrderingComposer,
      $$DocumentsTableAnnotationComposer,
      $$DocumentsTableCreateCompanionBuilder,
      $$DocumentsTableUpdateCompanionBuilder,
      (
        DocumentData,
        BaseReferences<_$AppDatabase, $DocumentsTable, DocumentData>,
      ),
      DocumentData,
      PrefetchHooks Function()
    >;
typedef $$ReservationsTableCreateCompanionBuilder =
    ReservationsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      required String name,
      required String status,
      Value<DateTime?> writeDate,
      Value<DateTime?> dateDebut,
      Value<DateTime?> dateFin,
      Value<double?> dureeHeures,
      Value<int?> vehicleId,
      Value<int?> voyageId,
      Value<int?> chauffeurId,
      Value<int?> transporteurId,
      Value<String?> convoyeurIds,
      Value<String?> modeTransport,
      Value<String?> activiteType,
      Value<int?> cargaisonId,
      Value<int?> conteneurId,
      Value<String?> agenceDepartIds,
      Value<String?> zoneDepartIds,
      Value<String?> agenceArriveeIds,
      Value<String?> zoneArriveeIds,
      Value<String?> contactDepartIds,
      Value<String?> contactArriveeIds,
      Value<String?> planningPriority,
      Value<String?> motif,
      Value<String?> notesPlanification,
      Value<double?> revenuPrevisionnelMission,
      Value<double?> coutPrevisionnelMission,
      Value<bool> synchronise,
      Value<bool> active,
      Value<String?> notes,
    });
typedef $$ReservationsTableUpdateCompanionBuilder =
    ReservationsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<String> name,
      Value<String> status,
      Value<DateTime?> writeDate,
      Value<DateTime?> dateDebut,
      Value<DateTime?> dateFin,
      Value<double?> dureeHeures,
      Value<int?> vehicleId,
      Value<int?> voyageId,
      Value<int?> chauffeurId,
      Value<int?> transporteurId,
      Value<String?> convoyeurIds,
      Value<String?> modeTransport,
      Value<String?> activiteType,
      Value<int?> cargaisonId,
      Value<int?> conteneurId,
      Value<String?> agenceDepartIds,
      Value<String?> zoneDepartIds,
      Value<String?> agenceArriveeIds,
      Value<String?> zoneArriveeIds,
      Value<String?> contactDepartIds,
      Value<String?> contactArriveeIds,
      Value<String?> planningPriority,
      Value<String?> motif,
      Value<String?> notesPlanification,
      Value<double?> revenuPrevisionnelMission,
      Value<double?> coutPrevisionnelMission,
      Value<bool> synchronise,
      Value<bool> active,
      Value<String?> notes,
    });

final class $$ReservationsTableReferences
    extends BaseReferences<_$AppDatabase, $ReservationsTable, ReservationData> {
  $$ReservationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoyagesTable _voyageIdTable(_$AppDatabase db) =>
      db.voyages.createAlias(
        $_aliasNameGenerator(db.reservations.voyageId, db.voyages.id),
      );

  $$VoyagesTableProcessedTableManager? get voyageId {
    final $_column = $_itemColumn<int>('voyage_id');
    if ($_column == null) return null;
    final manager = $$VoyagesTableTableManager(
      $_db,
      $_db.voyages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voyageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDebut => $composableBuilder(
    column: $table.dateDebut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateFin => $composableBuilder(
    column: $table.dateFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get convoyeurIds => $composableBuilder(
    column: $table.convoyeurIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeTransport => $composableBuilder(
    column: $table.modeTransport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conteneurId => $composableBuilder(
    column: $table.conteneurId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneDepartIds => $composableBuilder(
    column: $table.zoneDepartIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactDepartIds => $composableBuilder(
    column: $table.contactDepartIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactArriveeIds => $composableBuilder(
    column: $table.contactArriveeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motif => $composableBuilder(
    column: $table.motif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get revenuPrevisionnelMission => $composableBuilder(
    column: $table.revenuPrevisionnelMission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get coutPrevisionnelMission => $composableBuilder(
    column: $table.coutPrevisionnelMission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$VoyagesTableFilterComposer get voyageId {
    final $$VoyagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableFilterComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDebut => $composableBuilder(
    column: $table.dateDebut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateFin => $composableBuilder(
    column: $table.dateFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get convoyeurIds => $composableBuilder(
    column: $table.convoyeurIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeTransport => $composableBuilder(
    column: $table.modeTransport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conteneurId => $composableBuilder(
    column: $table.conteneurId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneDepartIds => $composableBuilder(
    column: $table.zoneDepartIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactDepartIds => $composableBuilder(
    column: $table.contactDepartIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactArriveeIds => $composableBuilder(
    column: $table.contactArriveeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motif => $composableBuilder(
    column: $table.motif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get revenuPrevisionnelMission => $composableBuilder(
    column: $table.revenuPrevisionnelMission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get coutPrevisionnelMission => $composableBuilder(
    column: $table.coutPrevisionnelMission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoyagesTableOrderingComposer get voyageId {
    final $$VoyagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableOrderingComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReservationsTable> {
  $$ReservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<DateTime> get dateDebut =>
      $composableBuilder(column: $table.dateDebut, builder: (column) => column);

  GeneratedColumn<DateTime> get dateFin =>
      $composableBuilder(column: $table.dateFin, builder: (column) => column);

  GeneratedColumn<double> get dureeHeures => $composableBuilder(
    column: $table.dureeHeures,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get chauffeurId => $composableBuilder(
    column: $table.chauffeurId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get transporteurId => $composableBuilder(
    column: $table.transporteurId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get convoyeurIds => $composableBuilder(
    column: $table.convoyeurIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modeTransport => $composableBuilder(
    column: $table.modeTransport,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activiteType => $composableBuilder(
    column: $table.activiteType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cargaisonId => $composableBuilder(
    column: $table.cargaisonId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conteneurId => $composableBuilder(
    column: $table.conteneurId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceDepartIds => $composableBuilder(
    column: $table.agenceDepartIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get zoneDepartIds => $composableBuilder(
    column: $table.zoneDepartIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agenceArriveeIds => $composableBuilder(
    column: $table.agenceArriveeIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get zoneArriveeIds => $composableBuilder(
    column: $table.zoneArriveeIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactDepartIds => $composableBuilder(
    column: $table.contactDepartIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactArriveeIds => $composableBuilder(
    column: $table.contactArriveeIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planningPriority => $composableBuilder(
    column: $table.planningPriority,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motif =>
      $composableBuilder(column: $table.motif, builder: (column) => column);

  GeneratedColumn<String> get notesPlanification => $composableBuilder(
    column: $table.notesPlanification,
    builder: (column) => column,
  );

  GeneratedColumn<double> get revenuPrevisionnelMission => $composableBuilder(
    column: $table.revenuPrevisionnelMission,
    builder: (column) => column,
  );

  GeneratedColumn<double> get coutPrevisionnelMission => $composableBuilder(
    column: $table.coutPrevisionnelMission,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$VoyagesTableAnnotationComposer get voyageId {
    final $$VoyagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableAnnotationComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReservationsTable,
          ReservationData,
          $$ReservationsTableFilterComposer,
          $$ReservationsTableOrderingComposer,
          $$ReservationsTableAnnotationComposer,
          $$ReservationsTableCreateCompanionBuilder,
          $$ReservationsTableUpdateCompanionBuilder,
          (ReservationData, $$ReservationsTableReferences),
          ReservationData,
          PrefetchHooks Function({bool voyageId})
        > {
  $$ReservationsTableTableManager(_$AppDatabase db, $ReservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<DateTime?> dateDebut = const Value.absent(),
                Value<DateTime?> dateFin = const Value.absent(),
                Value<double?> dureeHeures = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> chauffeurId = const Value.absent(),
                Value<int?> transporteurId = const Value.absent(),
                Value<String?> convoyeurIds = const Value.absent(),
                Value<String?> modeTransport = const Value.absent(),
                Value<String?> activiteType = const Value.absent(),
                Value<int?> cargaisonId = const Value.absent(),
                Value<int?> conteneurId = const Value.absent(),
                Value<String?> agenceDepartIds = const Value.absent(),
                Value<String?> zoneDepartIds = const Value.absent(),
                Value<String?> agenceArriveeIds = const Value.absent(),
                Value<String?> zoneArriveeIds = const Value.absent(),
                Value<String?> contactDepartIds = const Value.absent(),
                Value<String?> contactArriveeIds = const Value.absent(),
                Value<String?> planningPriority = const Value.absent(),
                Value<String?> motif = const Value.absent(),
                Value<String?> notesPlanification = const Value.absent(),
                Value<double?> revenuPrevisionnelMission = const Value.absent(),
                Value<double?> coutPrevisionnelMission = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ReservationsCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                name: name,
                status: status,
                writeDate: writeDate,
                dateDebut: dateDebut,
                dateFin: dateFin,
                dureeHeures: dureeHeures,
                vehicleId: vehicleId,
                voyageId: voyageId,
                chauffeurId: chauffeurId,
                transporteurId: transporteurId,
                convoyeurIds: convoyeurIds,
                modeTransport: modeTransport,
                activiteType: activiteType,
                cargaisonId: cargaisonId,
                conteneurId: conteneurId,
                agenceDepartIds: agenceDepartIds,
                zoneDepartIds: zoneDepartIds,
                agenceArriveeIds: agenceArriveeIds,
                zoneArriveeIds: zoneArriveeIds,
                contactDepartIds: contactDepartIds,
                contactArriveeIds: contactArriveeIds,
                planningPriority: planningPriority,
                motif: motif,
                notesPlanification: notesPlanification,
                revenuPrevisionnelMission: revenuPrevisionnelMission,
                coutPrevisionnelMission: coutPrevisionnelMission,
                synchronise: synchronise,
                active: active,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                required String name,
                required String status,
                Value<DateTime?> writeDate = const Value.absent(),
                Value<DateTime?> dateDebut = const Value.absent(),
                Value<DateTime?> dateFin = const Value.absent(),
                Value<double?> dureeHeures = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<int?> voyageId = const Value.absent(),
                Value<int?> chauffeurId = const Value.absent(),
                Value<int?> transporteurId = const Value.absent(),
                Value<String?> convoyeurIds = const Value.absent(),
                Value<String?> modeTransport = const Value.absent(),
                Value<String?> activiteType = const Value.absent(),
                Value<int?> cargaisonId = const Value.absent(),
                Value<int?> conteneurId = const Value.absent(),
                Value<String?> agenceDepartIds = const Value.absent(),
                Value<String?> zoneDepartIds = const Value.absent(),
                Value<String?> agenceArriveeIds = const Value.absent(),
                Value<String?> zoneArriveeIds = const Value.absent(),
                Value<String?> contactDepartIds = const Value.absent(),
                Value<String?> contactArriveeIds = const Value.absent(),
                Value<String?> planningPriority = const Value.absent(),
                Value<String?> motif = const Value.absent(),
                Value<String?> notesPlanification = const Value.absent(),
                Value<double?> revenuPrevisionnelMission = const Value.absent(),
                Value<double?> coutPrevisionnelMission = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ReservationsCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                name: name,
                status: status,
                writeDate: writeDate,
                dateDebut: dateDebut,
                dateFin: dateFin,
                dureeHeures: dureeHeures,
                vehicleId: vehicleId,
                voyageId: voyageId,
                chauffeurId: chauffeurId,
                transporteurId: transporteurId,
                convoyeurIds: convoyeurIds,
                modeTransport: modeTransport,
                activiteType: activiteType,
                cargaisonId: cargaisonId,
                conteneurId: conteneurId,
                agenceDepartIds: agenceDepartIds,
                zoneDepartIds: zoneDepartIds,
                agenceArriveeIds: agenceArriveeIds,
                zoneArriveeIds: zoneArriveeIds,
                contactDepartIds: contactDepartIds,
                contactArriveeIds: contactArriveeIds,
                planningPriority: planningPriority,
                motif: motif,
                notesPlanification: notesPlanification,
                revenuPrevisionnelMission: revenuPrevisionnelMission,
                coutPrevisionnelMission: coutPrevisionnelMission,
                synchronise: synchronise,
                active: active,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReservationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({voyageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (voyageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.voyageId,
                                referencedTable: $$ReservationsTableReferences
                                    ._voyageIdTable(db),
                                referencedColumn: $$ReservationsTableReferences
                                    ._voyageIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReservationsTable,
      ReservationData,
      $$ReservationsTableFilterComposer,
      $$ReservationsTableOrderingComposer,
      $$ReservationsTableAnnotationComposer,
      $$ReservationsTableCreateCompanionBuilder,
      $$ReservationsTableUpdateCompanionBuilder,
      (ReservationData, $$ReservationsTableReferences),
      ReservationData,
      PrefetchHooks Function({bool voyageId})
    >;
typedef $$ChargementsTableCreateCompanionBuilder =
    ChargementsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      required int voyageId,
      required String produit,
      required double quantite,
      required String unite,
      required DateTime dateChargement,
      required String lieu,
      Value<bool> synchronise,
      Value<String?> notes,
      Value<bool> active,
    });
typedef $$ChargementsTableUpdateCompanionBuilder =
    ChargementsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int> voyageId,
      Value<String> produit,
      Value<double> quantite,
      Value<String> unite,
      Value<DateTime> dateChargement,
      Value<String> lieu,
      Value<bool> synchronise,
      Value<String?> notes,
      Value<bool> active,
    });

final class $$ChargementsTableReferences
    extends BaseReferences<_$AppDatabase, $ChargementsTable, ChargementData> {
  $$ChargementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoyagesTable _voyageIdTable(_$AppDatabase db) =>
      db.voyages.createAlias(
        $_aliasNameGenerator(db.chargements.voyageId, db.voyages.id),
      );

  $$VoyagesTableProcessedTableManager get voyageId {
    final $_column = $_itemColumn<int>('voyage_id')!;

    final manager = $$VoyagesTableTableManager(
      $_db,
      $_db.voyages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voyageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChargementsTableFilterComposer
    extends Composer<_$AppDatabase, $ChargementsTable> {
  $$ChargementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get produit => $composableBuilder(
    column: $table.produit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unite => $composableBuilder(
    column: $table.unite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateChargement => $composableBuilder(
    column: $table.dateChargement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  $$VoyagesTableFilterComposer get voyageId {
    final $$VoyagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableFilterComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargementsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChargementsTable> {
  $$ChargementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produit => $composableBuilder(
    column: $table.produit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unite => $composableBuilder(
    column: $table.unite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateChargement => $composableBuilder(
    column: $table.dateChargement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoyagesTableOrderingComposer get voyageId {
    final $$VoyagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableOrderingComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChargementsTable> {
  $$ChargementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<String> get produit =>
      $composableBuilder(column: $table.produit, builder: (column) => column);

  GeneratedColumn<double> get quantite =>
      $composableBuilder(column: $table.quantite, builder: (column) => column);

  GeneratedColumn<String> get unite =>
      $composableBuilder(column: $table.unite, builder: (column) => column);

  GeneratedColumn<DateTime> get dateChargement => $composableBuilder(
    column: $table.dateChargement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lieu =>
      $composableBuilder(column: $table.lieu, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  $$VoyagesTableAnnotationComposer get voyageId {
    final $$VoyagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableAnnotationComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChargementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChargementsTable,
          ChargementData,
          $$ChargementsTableFilterComposer,
          $$ChargementsTableOrderingComposer,
          $$ChargementsTableAnnotationComposer,
          $$ChargementsTableCreateCompanionBuilder,
          $$ChargementsTableUpdateCompanionBuilder,
          (ChargementData, $$ChargementsTableReferences),
          ChargementData,
          PrefetchHooks Function({bool voyageId})
        > {
  $$ChargementsTableTableManager(_$AppDatabase db, $ChargementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChargementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChargementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChargementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int> voyageId = const Value.absent(),
                Value<String> produit = const Value.absent(),
                Value<double> quantite = const Value.absent(),
                Value<String> unite = const Value.absent(),
                Value<DateTime> dateChargement = const Value.absent(),
                Value<String> lieu = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => ChargementsCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                produit: produit,
                quantite: quantite,
                unite: unite,
                dateChargement: dateChargement,
                lieu: lieu,
                synchronise: synchronise,
                notes: notes,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                required int voyageId,
                required String produit,
                required double quantite,
                required String unite,
                required DateTime dateChargement,
                required String lieu,
                Value<bool> synchronise = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => ChargementsCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                produit: produit,
                quantite: quantite,
                unite: unite,
                dateChargement: dateChargement,
                lieu: lieu,
                synchronise: synchronise,
                notes: notes,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChargementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({voyageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (voyageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.voyageId,
                                referencedTable: $$ChargementsTableReferences
                                    ._voyageIdTable(db),
                                referencedColumn: $$ChargementsTableReferences
                                    ._voyageIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChargementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChargementsTable,
      ChargementData,
      $$ChargementsTableFilterComposer,
      $$ChargementsTableOrderingComposer,
      $$ChargementsTableAnnotationComposer,
      $$ChargementsTableCreateCompanionBuilder,
      $$ChargementsTableUpdateCompanionBuilder,
      (ChargementData, $$ChargementsTableReferences),
      ChargementData,
      PrefetchHooks Function({bool voyageId})
    >;
typedef $$DechargementsTableCreateCompanionBuilder =
    DechargementsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      required int voyageId,
      required String produit,
      required double quantite,
      required String unite,
      required DateTime dateDechargement,
      required String lieu,
      Value<bool> synchronise,
      Value<String?> notes,
      Value<bool> active,
    });
typedef $$DechargementsTableUpdateCompanionBuilder =
    DechargementsCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int> voyageId,
      Value<String> produit,
      Value<double> quantite,
      Value<String> unite,
      Value<DateTime> dateDechargement,
      Value<String> lieu,
      Value<bool> synchronise,
      Value<String?> notes,
      Value<bool> active,
    });

final class $$DechargementsTableReferences
    extends
        BaseReferences<_$AppDatabase, $DechargementsTable, DechargementData> {
  $$DechargementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VoyagesTable _voyageIdTable(_$AppDatabase db) =>
      db.voyages.createAlias(
        $_aliasNameGenerator(db.dechargements.voyageId, db.voyages.id),
      );

  $$VoyagesTableProcessedTableManager get voyageId {
    final $_column = $_itemColumn<int>('voyage_id')!;

    final manager = $$VoyagesTableTableManager(
      $_db,
      $_db.voyages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voyageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DechargementsTableFilterComposer
    extends Composer<_$AppDatabase, $DechargementsTable> {
  $$DechargementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get produit => $composableBuilder(
    column: $table.produit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unite => $composableBuilder(
    column: $table.unite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateDechargement => $composableBuilder(
    column: $table.dateDechargement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  $$VoyagesTableFilterComposer get voyageId {
    final $$VoyagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableFilterComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DechargementsTableOrderingComposer
    extends Composer<_$AppDatabase, $DechargementsTable> {
  $$DechargementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produit => $composableBuilder(
    column: $table.produit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantite => $composableBuilder(
    column: $table.quantite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unite => $composableBuilder(
    column: $table.unite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateDechargement => $composableBuilder(
    column: $table.dateDechargement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoyagesTableOrderingComposer get voyageId {
    final $$VoyagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableOrderingComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DechargementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DechargementsTable> {
  $$DechargementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<String> get produit =>
      $composableBuilder(column: $table.produit, builder: (column) => column);

  GeneratedColumn<double> get quantite =>
      $composableBuilder(column: $table.quantite, builder: (column) => column);

  GeneratedColumn<String> get unite =>
      $composableBuilder(column: $table.unite, builder: (column) => column);

  GeneratedColumn<DateTime> get dateDechargement => $composableBuilder(
    column: $table.dateDechargement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lieu =>
      $composableBuilder(column: $table.lieu, builder: (column) => column);

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  $$VoyagesTableAnnotationComposer get voyageId {
    final $$VoyagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableAnnotationComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DechargementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DechargementsTable,
          DechargementData,
          $$DechargementsTableFilterComposer,
          $$DechargementsTableOrderingComposer,
          $$DechargementsTableAnnotationComposer,
          $$DechargementsTableCreateCompanionBuilder,
          $$DechargementsTableUpdateCompanionBuilder,
          (DechargementData, $$DechargementsTableReferences),
          DechargementData,
          PrefetchHooks Function({bool voyageId})
        > {
  $$DechargementsTableTableManager(_$AppDatabase db, $DechargementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DechargementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DechargementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DechargementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int> voyageId = const Value.absent(),
                Value<String> produit = const Value.absent(),
                Value<double> quantite = const Value.absent(),
                Value<String> unite = const Value.absent(),
                Value<DateTime> dateDechargement = const Value.absent(),
                Value<String> lieu = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => DechargementsCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                produit: produit,
                quantite: quantite,
                unite: unite,
                dateDechargement: dateDechargement,
                lieu: lieu,
                synchronise: synchronise,
                notes: notes,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                required int voyageId,
                required String produit,
                required double quantite,
                required String unite,
                required DateTime dateDechargement,
                required String lieu,
                Value<bool> synchronise = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => DechargementsCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                produit: produit,
                quantite: quantite,
                unite: unite,
                dateDechargement: dateDechargement,
                lieu: lieu,
                synchronise: synchronise,
                notes: notes,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DechargementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({voyageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (voyageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.voyageId,
                                referencedTable: $$DechargementsTableReferences
                                    ._voyageIdTable(db),
                                referencedColumn: $$DechargementsTableReferences
                                    ._voyageIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DechargementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DechargementsTable,
      DechargementData,
      $$DechargementsTableFilterComposer,
      $$DechargementsTableOrderingComposer,
      $$DechargementsTableAnnotationComposer,
      $$DechargementsTableCreateCompanionBuilder,
      $$DechargementsTableUpdateCompanionBuilder,
      (DechargementData, $$DechargementsTableReferences),
      DechargementData,
      PrefetchHooks Function({bool voyageId})
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      required String modelName,
      required int recordId,
      required String operation,
      required String data,
      required DateTime timestamp,
      Value<int> retryCount,
      required String status,
      Value<String?> errorMessage,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      Value<String> modelName,
      Value<int> recordId,
      Value<String> operation,
      Value<String> data,
      Value<DateTime> timestamp,
      Value<int> retryCount,
      Value<String> status,
      Value<String?> errorMessage,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<int> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<int> recordId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                modelName: modelName,
                recordId: recordId,
                operation: operation,
                data: data,
                timestamp: timestamp,
                retryCount: retryCount,
                status: status,
                errorMessage: errorMessage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String modelName,
                required int recordId,
                required String operation,
                required String data,
                required DateTime timestamp,
                Value<int> retryCount = const Value.absent(),
                required String status,
                Value<String?> errorMessage = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                modelName: modelName,
                recordId: recordId,
                operation: operation,
                data: data,
                timestamp: timestamp,
                retryCount: retryCount,
                status: status,
                errorMessage: errorMessage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$OdooSessionsTableCreateCompanionBuilder =
    OdooSessionsCompanion Function({
      Value<int> id,
      required String sessionId,
      required int userId,
      required String username,
      Value<String?> fullName,
      required String server,
      required int port,
      required String database,
      Value<int?> partnerId,
      required DateTime createdAt,
      required DateTime lastUsedAt,
      Value<bool> isActive,
    });
typedef $$OdooSessionsTableUpdateCompanionBuilder =
    OdooSessionsCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<int> userId,
      Value<String> username,
      Value<String?> fullName,
      Value<String> server,
      Value<int> port,
      Value<String> database,
      Value<int?> partnerId,
      Value<DateTime> createdAt,
      Value<DateTime> lastUsedAt,
      Value<bool> isActive,
    });

class $$OdooSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $OdooSessionsTable> {
  $$OdooSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get server => $composableBuilder(
    column: $table.server,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OdooSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $OdooSessionsTable> {
  $$OdooSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get server => $composableBuilder(
    column: $table.server,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OdooSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OdooSessionsTable> {
  $$OdooSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get server =>
      $composableBuilder(column: $table.server, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get database =>
      $composableBuilder(column: $table.database, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$OdooSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OdooSessionsTable,
          OdooSessionData,
          $$OdooSessionsTableFilterComposer,
          $$OdooSessionsTableOrderingComposer,
          $$OdooSessionsTableAnnotationComposer,
          $$OdooSessionsTableCreateCompanionBuilder,
          $$OdooSessionsTableUpdateCompanionBuilder,
          (
            OdooSessionData,
            BaseReferences<_$AppDatabase, $OdooSessionsTable, OdooSessionData>,
          ),
          OdooSessionData,
          PrefetchHooks Function()
        > {
  $$OdooSessionsTableTableManager(_$AppDatabase db, $OdooSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OdooSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OdooSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OdooSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String> server = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> database = const Value.absent(),
                Value<int?> partnerId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastUsedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => OdooSessionsCompanion(
                id: id,
                sessionId: sessionId,
                userId: userId,
                username: username,
                fullName: fullName,
                server: server,
                port: port,
                database: database,
                partnerId: partnerId,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required int userId,
                required String username,
                Value<String?> fullName = const Value.absent(),
                required String server,
                required int port,
                required String database,
                Value<int?> partnerId = const Value.absent(),
                required DateTime createdAt,
                required DateTime lastUsedAt,
                Value<bool> isActive = const Value.absent(),
              }) => OdooSessionsCompanion.insert(
                id: id,
                sessionId: sessionId,
                userId: userId,
                username: username,
                fullName: fullName,
                server: server,
                port: port,
                database: database,
                partnerId: partnerId,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OdooSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OdooSessionsTable,
      OdooSessionData,
      $$OdooSessionsTableFilterComposer,
      $$OdooSessionsTableOrderingComposer,
      $$OdooSessionsTableAnnotationComposer,
      $$OdooSessionsTableCreateCompanionBuilder,
      $$OdooSessionsTableUpdateCompanionBuilder,
      (
        OdooSessionData,
        BaseReferences<_$AppDatabase, $OdooSessionsTable, OdooSessionData>,
      ),
      OdooSessionData,
      PrefetchHooks Function()
    >;
typedef $$FeedbacksTableCreateCompanionBuilder =
    FeedbacksCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      required int voyageId,
      Value<int?> contactId,
      Value<String?> nom,
      Value<String?> telephone,
      Value<String?> lieu,
      Value<String?> observation,
      Value<DateTime?> dateLivraison,
      Value<String?> satisfaction,
      Value<bool> synchronise,
      Value<bool> active,
    });
typedef $$FeedbacksTableUpdateCompanionBuilder =
    FeedbacksCompanion Function({
      Value<int> id,
      Value<String?> localUuid,
      Value<int?> serverId,
      Value<DateTime?> writeDate,
      Value<int> voyageId,
      Value<int?> contactId,
      Value<String?> nom,
      Value<String?> telephone,
      Value<String?> lieu,
      Value<String?> observation,
      Value<DateTime?> dateLivraison,
      Value<String?> satisfaction,
      Value<bool> synchronise,
      Value<bool> active,
    });

final class $$FeedbacksTableReferences
    extends BaseReferences<_$AppDatabase, $FeedbacksTable, FeedbackData> {
  $$FeedbacksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoyagesTable _voyageIdTable(_$AppDatabase db) => db.voyages
      .createAlias($_aliasNameGenerator(db.feedbacks.voyageId, db.voyages.id));

  $$VoyagesTableProcessedTableManager get voyageId {
    final $_column = $_itemColumn<int>('voyage_id')!;

    final manager = $$VoyagesTableTableManager(
      $_db,
      $_db.voyages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voyageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeedbacksTableFilterComposer
    extends Composer<_$AppDatabase, $FeedbacksTable> {
  $$FeedbacksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateLivraison => $composableBuilder(
    column: $table.dateLivraison,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satisfaction => $composableBuilder(
    column: $table.satisfaction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  $$VoyagesTableFilterComposer get voyageId {
    final $$VoyagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableFilterComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedbacksTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedbacksTable> {
  $$FeedbacksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localUuid => $composableBuilder(
    column: $table.localUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get writeDate => $composableBuilder(
    column: $table.writeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lieu => $composableBuilder(
    column: $table.lieu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateLivraison => $composableBuilder(
    column: $table.dateLivraison,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satisfaction => $composableBuilder(
    column: $table.satisfaction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  $$VoyagesTableOrderingComposer get voyageId {
    final $$VoyagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableOrderingComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedbacksTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedbacksTable> {
  $$FeedbacksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localUuid =>
      $composableBuilder(column: $table.localUuid, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<DateTime> get writeDate =>
      $composableBuilder(column: $table.writeDate, builder: (column) => column);

  GeneratedColumn<int> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<String> get lieu =>
      $composableBuilder(column: $table.lieu, builder: (column) => column);

  GeneratedColumn<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateLivraison => $composableBuilder(
    column: $table.dateLivraison,
    builder: (column) => column,
  );

  GeneratedColumn<String> get satisfaction => $composableBuilder(
    column: $table.satisfaction,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get synchronise => $composableBuilder(
    column: $table.synchronise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  $$VoyagesTableAnnotationComposer get voyageId {
    final $$VoyagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.voyageId,
      referencedTable: $db.voyages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VoyagesTableAnnotationComposer(
            $db: $db,
            $table: $db.voyages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedbacksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedbacksTable,
          FeedbackData,
          $$FeedbacksTableFilterComposer,
          $$FeedbacksTableOrderingComposer,
          $$FeedbacksTableAnnotationComposer,
          $$FeedbacksTableCreateCompanionBuilder,
          $$FeedbacksTableUpdateCompanionBuilder,
          (FeedbackData, $$FeedbacksTableReferences),
          FeedbackData,
          PrefetchHooks Function({bool voyageId})
        > {
  $$FeedbacksTableTableManager(_$AppDatabase db, $FeedbacksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedbacksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedbacksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedbacksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                Value<int> voyageId = const Value.absent(),
                Value<int?> contactId = const Value.absent(),
                Value<String?> nom = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                Value<String?> lieu = const Value.absent(),
                Value<String?> observation = const Value.absent(),
                Value<DateTime?> dateLivraison = const Value.absent(),
                Value<String?> satisfaction = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => FeedbacksCompanion(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                contactId: contactId,
                nom: nom,
                telephone: telephone,
                lieu: lieu,
                observation: observation,
                dateLivraison: dateLivraison,
                satisfaction: satisfaction,
                synchronise: synchronise,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> localUuid = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<DateTime?> writeDate = const Value.absent(),
                required int voyageId,
                Value<int?> contactId = const Value.absent(),
                Value<String?> nom = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                Value<String?> lieu = const Value.absent(),
                Value<String?> observation = const Value.absent(),
                Value<DateTime?> dateLivraison = const Value.absent(),
                Value<String?> satisfaction = const Value.absent(),
                Value<bool> synchronise = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => FeedbacksCompanion.insert(
                id: id,
                localUuid: localUuid,
                serverId: serverId,
                writeDate: writeDate,
                voyageId: voyageId,
                contactId: contactId,
                nom: nom,
                telephone: telephone,
                lieu: lieu,
                observation: observation,
                dateLivraison: dateLivraison,
                satisfaction: satisfaction,
                synchronise: synchronise,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FeedbacksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({voyageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (voyageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.voyageId,
                                referencedTable: $$FeedbacksTableReferences
                                    ._voyageIdTable(db),
                                referencedColumn: $$FeedbacksTableReferences
                                    ._voyageIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FeedbacksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedbacksTable,
      FeedbackData,
      $$FeedbacksTableFilterComposer,
      $$FeedbacksTableOrderingComposer,
      $$FeedbacksTableAnnotationComposer,
      $$FeedbacksTableCreateCompanionBuilder,
      $$FeedbacksTableUpdateCompanionBuilder,
      (FeedbackData, $$FeedbacksTableReferences),
      FeedbackData,
      PrefetchHooks Function({bool voyageId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VoyagesTableTableManager get voyages =>
      $$VoyagesTableTableManager(_db, _db.voyages);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$IncidentsTableTableManager get incidents =>
      $$IncidentsTableTableManager(_db, _db.incidents);
  $$DepensesTableTableManager get depenses =>
      $$DepensesTableTableManager(_db, _db.depenses);
  $$GpsPositionsTableTableManager get gpsPositions =>
      $$GpsPositionsTableTableManager(_db, _db.gpsPositions);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
  $$PlanningsTableTableManager get plannings =>
      $$PlanningsTableTableManager(_db, _db.plannings);
  $$DocumentsTableTableManager get documents =>
      $$DocumentsTableTableManager(_db, _db.documents);
  $$ReservationsTableTableManager get reservations =>
      $$ReservationsTableTableManager(_db, _db.reservations);
  $$ChargementsTableTableManager get chargements =>
      $$ChargementsTableTableManager(_db, _db.chargements);
  $$DechargementsTableTableManager get dechargements =>
      $$DechargementsTableTableManager(_db, _db.dechargements);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$OdooSessionsTableTableManager get odooSessions =>
      $$OdooSessionsTableTableManager(_db, _db.odooSessions);
  $$FeedbacksTableTableManager get feedbacks =>
      $$FeedbacksTableTableManager(_db, _db.feedbacks);
}
