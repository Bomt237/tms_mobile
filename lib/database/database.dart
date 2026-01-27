import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

// Tables de la base de données
@DataClassName('VoyageData')
class Voyages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  DateTimeColumn get createDate => dateTime().nullable()();
  DateTimeColumn get dateDepartPrevue => dateTime()();
  DateTimeColumn get dateArriveePrevue => dateTime()();
  DateTimeColumn get dateDepartReelle => dateTime().nullable()();
  DateTimeColumn get dateArriveeReelle => dateTime().nullable()();
  IntColumn get compteurDepart => integer().nullable()();
  IntColumn get compteurRetour => integer().nullable()();
  IntColumn get vehicleId => integer()();
  TextColumn get vehicleName => text().nullable()();
  IntColumn get chauffeurId => integer()();
  TextColumn get chauffeurName => text().nullable()();
  IntColumn get transporteurId => integer().nullable()();
  IntColumn get cargaisonId => integer()();
  TextColumn get cargaisonName => text().nullable()();
  IntColumn get agenceDepartId => integer().nullable()();
  TextColumn get agenceDepartName => text().nullable()();
  IntColumn get agenceArriveeId => integer().nullable()();
  TextColumn get agenceArriveeName => text().nullable()();
  TextColumn get agenceDepartIds => text().nullable()();
  TextColumn get zoneDeportIds => text().nullable()();
  TextColumn get agenceArriveeIds => text().nullable()();
  TextColumn get zoneArriveeIds => text().nullable()();
  TextColumn get instructionsParticulieres => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  RealColumn get distanceParcourue => real().nullable()();
  TextColumn get routePlanifiee => text().nullable()();
  BoolColumn get isEnRetour => boolean().withDefault(const Constant(false))();
  TextColumn get codeConfirmation => text().nullable()();
  BoolColumn get livraisonConfirmee =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get heureRetard => dateTime().nullable()();
  IntColumn get nombreTentativesCode =>
      integer().withDefault(const Constant(0))();
  BoolColumn get notificationEnvoyee =>
      boolean().withDefault(const Constant(false))();
  TextColumn get photoSignature => text().nullable()();
  RealColumn get latitudeDepart => real().nullable()();
  RealColumn get longitudeDepart => real().nullable()();
  RealColumn get latitudeArrivee => real().nullable()();
  RealColumn get longitudeArrivee => real().nullable()();
  RealColumn get revenuVoyage => real().nullable()();
  IntColumn get currencyId => integer().nullable()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('VehicleData')
class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  TextColumn get name => text()();
  TextColumn get licensePlate => text()();
  TextColumn get typeVehicule => text()();
  TextColumn get typeCarrosserie => text()();
  RealColumn get ptac => real().nullable()();
  RealColumn get tonnage => real().nullable()();
  RealColumn get consommation100km => real().nullable()();
  RealColumn get capaciteReservoir => real().nullable()();
  TextColumn get disponibilite => text()();
  RealColumn get odometer => real().nullable()();
  TextColumn get model => text().nullable()();
  TextColumn get brand => text().nullable()();
  TextColumn get couleur => text().nullable()();
  IntColumn get anneeConstruction => integer().nullable()();
  TextColumn get numeroMoteur => text().nullable()();
  TextColumn get numeroChassis => text().nullable()();
  DateTimeColumn get dateDernierEntretien => dateTime().nullable()();
  RealColumn get kilometrageProchainEntretien => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('IncidentData')
class Incidents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get chauffeurId => integer().nullable()();
  TextColumn get typeIncident => text()();
  TextColumn get gravite => text()();
  DateTimeColumn get dateIncident => dateTime()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get description => text()();
  TextColumn get fichierPath => text().nullable()();
  TextColumn get fichierUrl => text().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get lieuIncident => text().nullable()();
  TextColumn get observations => text().nullable()();
  BoolColumn get notificationEnvoyee =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  TextColumn get photoPath => text().nullable()();
  TextColumn get videoPath => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('DepenseData')
class Depenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  TextColumn get typeDepense => text()();
  DateTimeColumn get dateDepense => dateTime()();
  RealColumn get montantHt => real()();
  RealColumn get montantTva => real().nullable()();
  RealColumn get montantTtc => real().nullable()();
  IntColumn get currencyId => integer().nullable()();
  TextColumn get description => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  RealColumn get litreCarburant => real().nullable()();
  IntColumn get odometreCarburant => integer().nullable()();
  TextColumn get observations => text().nullable()();
  BoolColumn get synchronisee => boolean().withDefault(const Constant(false))();
  TextColumn get photoPath => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('GpsPositionData')
class GpsPositions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get voyageId => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  DateTimeColumn get timestamp => dateTime()();
  RealColumn get altitude => real().nullable()();
  RealColumn get precision => real().nullable()();
  RealColumn get vitesse => real().nullable()();
  TextColumn get adresse => text().nullable()();
  BoolColumn get synchronisee => boolean().withDefault(const Constant(false))();
  TextColumn get commentaire => text().nullable()();
}

@DataClassName('MessageData')
class Messages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get voyageId => integer()();
  IntColumn get expediteurId => integer()();
  TextColumn get expediteurNom => text()();
  TextColumn get contenu => text()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get type => text()();
  BoolColumn get lu => boolean().withDefault(const Constant(false))();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  TextColumn get pieceJointe => text().nullable()();
  BoolColumn get estUrgent => boolean().withDefault(const Constant(false))();
  TextColumn get reponseA => text().nullable()();
}

@DataClassName('PlanningData')
class Plannings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get dateDebut => dateTime()();
  DateTimeColumn get dateFin => dateTime()();
  RealColumn get dureeHeures => real()();
  IntColumn get vehicleId => integer()();
  IntColumn get chauffeurId => integer()();
  IntColumn get cargaisonId => integer().nullable()();
  IntColumn get voyageId => integer().nullable()();
  TextColumn get activiteType => text()();
  TextColumn get motif => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get planningPriority => text()();
  TextColumn get notesPlanification => text().nullable()();
  RealColumn get slaDelaiAffectation => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
}

@DataClassName('DocumentData')
class Documents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  TextColumn get name => text()();
  TextColumn get typeDocument => text()();
  TextColumn get status => text()();
  DateTimeColumn get dateEmission => dateTime()();
  DateTimeColumn get dateExpiration => dateTime()();
  IntColumn get delaisAlert => integer()();
  BoolColumn get isBlocking => boolean().withDefault(const Constant(false))();
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get partnerId => integer().nullable()();
  TextColumn get fichierPath => text().nullable()();
  TextColumn get nomFichier => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('ReservationData')
class Reservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  DateTimeColumn get dateDebut => dateTime().nullable()();
  DateTimeColumn get dateFin => dateTime().nullable()();
  RealColumn get dureeHeures => real().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get voyageId => integer().nullable().references(Voyages, #id)();
  IntColumn get chauffeurId => integer().nullable()();
  IntColumn get transporteurId => integer().nullable()();
  TextColumn get convoyeurIds => text().nullable()();
  TextColumn get modeTransport => text().nullable()();
  TextColumn get activiteType => text().nullable()();
  IntColumn get cargaisonId => integer().nullable()();
  IntColumn get conteneurId => integer().nullable()();
  TextColumn get agenceDepartIds => text().nullable()();
  TextColumn get zoneDepartIds => text().nullable()();
  TextColumn get agenceArriveeIds => text().nullable()();
  TextColumn get zoneArriveeIds => text().nullable()();
  TextColumn get contactDepartIds => text().nullable()();
  TextColumn get contactArriveeIds => text().nullable()();
  TextColumn get planningPriority => text().nullable()();
  TextColumn get motif => text().nullable()();
  TextColumn get notesPlanification => text().nullable()();
  RealColumn get revenuPrevisionnelMission => real().nullable()();
  RealColumn get coutPrevisionnelMission => real().nullable()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('ChargementData')
class Chargements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  IntColumn get voyageId => integer().references(Voyages, #id)();
  TextColumn get produit => text()();
  RealColumn get quantite => real()();
  TextColumn get unite => text()(); // NOUVEAU CHAMP
  DateTimeColumn get dateChargement => dateTime()();
  TextColumn get lieu => text()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('DechargementData')
class Dechargements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  IntColumn get voyageId => integer().references(Voyages, #id)();
  TextColumn get produit => text()();
  RealColumn get quantite => real()();
  TextColumn get unite => text()(); // NOUVEAU CHAMP
  DateTimeColumn get dateDechargement => dateTime()();
  TextColumn get lieu => text()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  // Indexes créés via migration (voir schema v6)
}

@DataClassName('SyncQueueData')
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get modelName => text()();
  IntColumn get recordId => integer()();
  TextColumn get operation => text()(); // create, update, delete
  TextColumn get data => text()(); // JSON data
  DateTimeColumn get timestamp => dateTime()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text()(); // pending, processing, completed, failed
  TextColumn get errorMessage => text().nullable()();
}

@DataClassName('OdooSessionData')
class OdooSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId => text()();
  IntColumn get userId => integer()();
  TextColumn get username => text()();
  TextColumn get fullName => text().nullable()();
  TextColumn get server => text()();
  IntColumn get port => integer()();
  TextColumn get database => text()();
  // Nouveau: conserver le partner_id (nullable car peut être récupéré après auth)
  IntColumn get partnerId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastUsedAt => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

@DataClassName('FeedbackData')
class Feedbacks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  IntColumn get voyageId => integer().references(Voyages, #id)();
  IntColumn get contactId => integer().nullable()();
  TextColumn get nom => text().nullable()();
  TextColumn get telephone => text().nullable()();
  TextColumn get lieu => text().nullable()();
  TextColumn get observation => text().nullable()();
  DateTimeColumn get dateLivraison => dateTime().nullable()();
  TextColumn get satisfaction =>
      text().nullable()(); // tres_satisfait, satisfait, neutre, insatisfait
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}

// Base de données principale
@DriftDatabase(
  tables: [
    Voyages,
    Vehicles,
    Incidents,
    Depenses,
    GpsPositions,
    Messages,
    Plannings,
    Documents,
    Reservations,
    Chargements,
    Dechargements,
    SyncQueue,
    OdooSessions,
    Feedbacks,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 10; // v10: ajout colonne unite dans dechargements

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(odooSessions);
      }
      if (from < 3) {
        await migrator.createTable(reservations);
        await migrator.createTable(chargements);
        await migrator.createTable(dechargements);
      }
      if (from < 4) {
        // Ajouter la colonne partner_id à la table des sessions
        await migrator.addColumn(odooSessions, odooSessions.partnerId);
      }
      if (from < 5) {
        // Ajout des colonnes de synchronisation sur les tables existantes
        await migrator.addColumn(voyages, voyages.localUuid);
        await migrator.addColumn(voyages, voyages.serverId);
        await migrator.addColumn(voyages, voyages.writeDate);
        await migrator.addColumn(voyages, voyages.createDate);
        await migrator.addColumn(voyages, voyages.vehicleName);
        await migrator.addColumn(voyages, voyages.chauffeurName);
        await migrator.addColumn(voyages, voyages.transporteurId);
        await migrator.addColumn(voyages, voyages.cargaisonName);
        await migrator.addColumn(voyages, voyages.agenceDepartIds);
        await migrator.addColumn(voyages, voyages.zoneDeportIds);
        await migrator.addColumn(voyages, voyages.agenceArriveeIds);
        await migrator.addColumn(voyages, voyages.zoneArriveeIds);
        await migrator.addColumn(voyages, voyages.distanceParcourue);
        await migrator.addColumn(voyages, voyages.routePlanifiee);
        await migrator.addColumn(voyages, voyages.revenuVoyage);
        await migrator.addColumn(voyages, voyages.currencyId);
        await migrator.addColumn(voyages, voyages.active);
        await migrator.addColumn(voyages, voyages.notes);

        await migrator.addColumn(vehicles, vehicles.serverId);
        await migrator.addColumn(vehicles, vehicles.writeDate);
        await migrator.addColumn(vehicles, vehicles.active);

        await migrator.addColumn(incidents, incidents.localUuid);
        await migrator.addColumn(incidents, incidents.serverId);
        await migrator.addColumn(incidents, incidents.writeDate);
        await migrator.addColumn(incidents, incidents.chauffeurId);
        await migrator.addColumn(incidents, incidents.active);

        await migrator.addColumn(depenses, depenses.localUuid);
        await migrator.addColumn(depenses, depenses.serverId);
        await migrator.addColumn(depenses, depenses.writeDate);
        await migrator.addColumn(depenses, depenses.montantTva);
        await migrator.addColumn(depenses, depenses.montantTtc);
        await migrator.addColumn(depenses, depenses.currencyId);
        await migrator.addColumn(depenses, depenses.active);

        await migrator.addColumn(documents, documents.localUuid);
        await migrator.addColumn(documents, documents.serverId);
        await migrator.addColumn(documents, documents.writeDate);
        await migrator.addColumn(documents, documents.active);
        await migrator.addColumn(documents, documents.synchronise);

        await migrator.addColumn(reservations, reservations.localUuid);
        await migrator.addColumn(reservations, reservations.serverId);
        await migrator.addColumn(reservations, reservations.writeDate);
        await migrator.addColumn(reservations, reservations.dateDebut);
        await migrator.addColumn(reservations, reservations.dateFin);
        await migrator.addColumn(reservations, reservations.dureeHeures);
        await migrator.addColumn(reservations, reservations.vehicleId);
        await migrator.addColumn(reservations, reservations.chauffeurId);
        await migrator.addColumn(reservations, reservations.transporteurId);
        await migrator.addColumn(reservations, reservations.convoyeurIds);
        await migrator.addColumn(reservations, reservations.modeTransport);
        await migrator.addColumn(reservations, reservations.activiteType);
        await migrator.addColumn(reservations, reservations.cargaisonId);
        await migrator.addColumn(reservations, reservations.conteneurId);
        await migrator.addColumn(reservations, reservations.agenceDepartIds);
        await migrator.addColumn(reservations, reservations.zoneDepartIds);
        await migrator.addColumn(reservations, reservations.agenceArriveeIds);
        await migrator.addColumn(reservations, reservations.zoneArriveeIds);
        await migrator.addColumn(reservations, reservations.contactDepartIds);
        await migrator.addColumn(reservations, reservations.contactArriveeIds);
        await migrator.addColumn(reservations, reservations.planningPriority);
        await migrator.addColumn(reservations, reservations.motif);
        await migrator.addColumn(reservations, reservations.notesPlanification);
        await migrator.addColumn(
          reservations,
          reservations.revenuPrevisionnelMission,
        );
        await migrator.addColumn(
          reservations,
          reservations.coutPrevisionnelMission,
        );
        await migrator.addColumn(reservations, reservations.active);
        await migrator.addColumn(reservations, reservations.notes);

        await migrator.addColumn(chargements, chargements.localUuid);
        await migrator.addColumn(chargements, chargements.serverId);
        await migrator.addColumn(chargements, chargements.writeDate);
        await migrator.addColumn(chargements, chargements.notes);
        await migrator.addColumn(chargements, chargements.active);

        await migrator.addColumn(dechargements, dechargements.localUuid);
        await migrator.addColumn(dechargements, dechargements.serverId);
        await migrator.addColumn(dechargements, dechargements.writeDate);
        await migrator.addColumn(dechargements, dechargements.notes);
        await migrator.addColumn(dechargements, dechargements.active);
      }
      if (from < 6) {
        // Création des indexes pour accélérer la synchronisation incrémentale
        await migrator.createIndex(
          Index(
            'voyages_server_write_idx',
            'CREATE INDEX IF NOT EXISTS voyages_server_write_idx ON voyages (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'vehicles_server_write_idx',
            'CREATE INDEX IF NOT EXISTS vehicles_server_write_idx ON vehicles (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'incidents_server_write_idx',
            'CREATE INDEX IF NOT EXISTS incidents_server_write_idx ON incidents (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'depenses_server_write_idx',
            'CREATE INDEX IF NOT EXISTS depenses_server_write_idx ON depenses (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'documents_server_write_idx',
            'CREATE INDEX IF NOT EXISTS documents_server_write_idx ON documents (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'reservations_server_write_idx',
            'CREATE INDEX IF NOT EXISTS reservations_server_write_idx ON reservations (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'chargements_server_write_idx',
            'CREATE INDEX IF NOT EXISTS chargements_server_write_idx ON chargements (server_id, write_date)',
          ),
        );
        await migrator.createIndex(
          Index(
            'dechargements_server_write_idx',
            'CREATE INDEX IF NOT EXISTS dechargements_server_write_idx ON dechargements (server_id, write_date)',
          ),
        );
      }
      if (from < 7) {
        // v7: Créer la table feedbacks sans dépendre des getters générés
        await migrator.database.customStatement('''
          CREATE TABLE IF NOT EXISTS feedbacks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            local_uuid TEXT,
            server_id INTEGER,
            write_date INTEGER,
            voyage_id INTEGER NOT NULL,
            contact_id INTEGER,
            nom TEXT,
            telephone TEXT,
            lieu TEXT,
            observation TEXT,
            date_livraison INTEGER,
            satisfaction TEXT,
            synchronise INTEGER NOT NULL DEFAULT 0,
            active INTEGER NOT NULL DEFAULT 1,
            FOREIGN KEY(voyage_id) REFERENCES voyages (id)
          )
        ''');
      }
      if (from < 8) {
        // v8: Ajout colonnes pour les noms des agences
        await migrator.addColumn(voyages, voyages.agenceDepartName);
        await migrator.addColumn(voyages, voyages.agenceArriveeName);
      }
      if (from < 9) {
        // v9: Ajout de la colonne unite à la table chargements
        await migrator.database.customStatement('''
    ALTER TABLE chargements ADD COLUMN unite
  ''');
      }

      if (from < 10) {
        // v10: Ajout de la colonne unite à la table dechargements (nullable)
        await migrator.database.customStatement('''
    ALTER TABLE dechargements ADD COLUMN unite TEXT
  ''');
      }
    },
  );

  // Méthodes pour les voyages
  Future<List<VoyageData>> getAllVoyages() => select(voyages).get();

  Future<DateTime?> getMaxVoyageWriteDate() async {
    final row = await (selectOnly(
      voyages,
    )..addColumns([voyages.writeDate.max()])).getSingle();
    return row.read(voyages.writeDate.max());
  }

  Future<VoyageData?> getVoyageById(int id) =>
      (select(voyages)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<List<VoyageData>> getVoyagesByStatus(String status) =>
      (select(voyages)..where((tbl) => tbl.status.equals(status))).get();

  Future<int> insertVoyage(VoyagesCompanion voyage) =>
      into(voyages).insert(voyage);

  Future<bool> updateVoyage(VoyagesCompanion voyage) =>
      update(voyages).replace(voyage);

  Future<int> deleteVoyage(int id) =>
      (delete(voyages)..where((tbl) => tbl.id.equals(id))).go();

  // Méthodes pour les véhicules
  Future<List<VehicleData>> getAllVehicles() => select(vehicles).get();

  Future<DateTime?> getMaxVehicleWriteDate() async {
    final row = await (selectOnly(
      vehicles,
    )..addColumns([vehicles.writeDate.max()])).getSingle();
    return row.read(vehicles.writeDate.max());
  }

  Future<VehicleData?> getVehicleById(int id) =>
      (select(vehicles)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<int> insertVehicle(VehiclesCompanion vehicle) =>
      into(vehicles).insert(vehicle);

  Future<bool> updateVehicle(VehiclesCompanion vehicle) =>
      update(vehicles).replace(vehicle);

  // Méthodes pour les incidents
  Future<List<IncidentData>> getAllIncidents() => select(incidents).get();

  Future<DateTime?> getMaxIncidentWriteDate() async {
    final row = await (selectOnly(
      incidents,
    )..addColumns([incidents.writeDate.max()])).getSingle();
    return row.read(incidents.writeDate.max());
  }

  Future<List<IncidentData>> getIncidentsByVoyage(int voyageId) =>
      (select(incidents)..where((tbl) => tbl.voyageId.equals(voyageId))).get();

  Future<int> insertIncident(IncidentsCompanion incident) =>
      into(incidents).insert(incident);

  Future<bool> updateIncident(IncidentsCompanion incident) =>
      update(incidents).replace(incident);

  // Méthodes pour les dépenses
  Future<List<DepenseData>> getAllDepenses() => select(depenses).get();

  Future<DateTime?> getMaxDepenseWriteDate() async {
    final row = await (selectOnly(
      depenses,
    )..addColumns([depenses.writeDate.max()])).getSingle();
    return row.read(depenses.writeDate.max());
  }

  Future<List<DepenseData>> getDepensesByVoyage(int voyageId) =>
      (select(depenses)..where((tbl) => tbl.voyageId.equals(voyageId))).get();

  Future<int> insertDepense(DepensesCompanion depense) =>
      into(depenses).insert(depense);

  Future<bool> updateDepense(DepensesCompanion depense) =>
      update(depenses).replace(depense);

  // Méthodes pour les positions GPS
  Future<List<GpsPositionData>> getAllGpsPositions() =>
      select(gpsPositions).get();

  Future<List<GpsPositionData>> getGpsPositionsByVoyage(int voyageId) =>
      (select(
        gpsPositions,
      )..where((tbl) => tbl.voyageId.equals(voyageId))).get();

  Future<int> insertGpsPosition(GpsPositionsCompanion position) =>
      into(gpsPositions).insert(position);

  // Méthodes pour les messages
  Future<List<MessageData>> getAllMessages() => select(messages).get();

  Future<List<MessageData>> getMessagesByVoyage(int voyageId) =>
      (select(messages)..where((tbl) => tbl.voyageId.equals(voyageId))).get();

  Future<List<MessageData>> getUnreadMessages() =>
      (select(messages)..where((tbl) => tbl.lu.equals(false))).get();

  Future<int> insertMessage(MessagesCompanion message) =>
      into(messages).insert(message);

  Future<bool> updateMessage(MessagesCompanion message) =>
      update(messages).replace(message);

  // Méthodes pour les plannings
  Future<List<PlanningData>> getAllPlannings() => select(plannings).get();

  Future<List<PlanningData>> getPlanningsByDateRange(
    DateTime start,
    DateTime end,
  ) => (select(
    plannings,
  )..where((tbl) => tbl.dateDebut.isBetweenValues(start, end))).get();

  Future<int> insertPlanning(PlanningsCompanion planning) =>
      into(plannings).insert(planning);

  Future<bool> updatePlanning(PlanningsCompanion planning) =>
      update(plannings).replace(planning);

  // Méthodes pour les documents
  Future<List<DocumentData>> getAllDocuments() => select(documents).get();

  Future<DateTime?> getMaxDocumentWriteDate() async {
    final row = await (selectOnly(
      documents,
    )..addColumns([documents.writeDate.max()])).getSingle();
    return row.read(documents.writeDate.max());
  }

  Future<List<DocumentData>> getDocumentsByVehicle(int vehicleId) => (select(
    documents,
  )..where((tbl) => tbl.vehicleId.equals(vehicleId))).get();

  Future<List<DocumentData>> getDocumentsByPartner(int partnerId) => (select(
    documents,
  )..where((tbl) => tbl.partnerId.equals(partnerId))).get();

  Future<List<DocumentData>> getExpiringDocuments(DateTime beforeDate) =>
      (select(documents)
            ..where((tbl) => tbl.dateExpiration.isSmallerThanValue(beforeDate)))
          .get();

  Future<int> insertDocument(DocumentsCompanion document) =>
      into(documents).insert(document);

  Future<bool> updateDocument(DocumentsCompanion document) =>
      update(documents).replace(document);

  Future<void> upsertDocument(DocumentsCompanion document) async {
    await into(documents).insertOnConflictUpdate(document);
  }

  // Méthodes pour les réservations
  Future<void> upsertReservation(ReservationsCompanion reservation) async {
    await into(reservations).insertOnConflictUpdate(reservation);
  }

  Future<DateTime?> getMaxReservationWriteDate() async {
    final row = await (selectOnly(
      reservations,
    )..addColumns([reservations.writeDate.max()])).getSingle();
    return row.read(reservations.writeDate.max());
  }

  // Méthodes pour les chargements
  Future<void> upsertChargement(ChargementsCompanion chargement) async {
    await into(chargements).insertOnConflictUpdate(chargement);
  }

  Future<DateTime?> getMaxChargementWriteDate() async {
    final row = await (selectOnly(
      chargements,
    )..addColumns([chargements.writeDate.max()])).getSingle();
    return row.read(chargements.writeDate.max());
  }

  // Méthodes pour les déchargements
  Future<void> upsertDechargement(DechargementsCompanion dechargement) async {
    await into(dechargements).insertOnConflictUpdate(dechargement);
  }

  Future<DateTime?> getMaxDechargementWriteDate() async {
    final row = await (selectOnly(
      dechargements,
    )..addColumns([dechargements.writeDate.max()])).getSingle();
    return row.read(dechargements.writeDate.max());
  }

  // Upsert génériques par serverId (fallback sur id si serverId null)
  Future<void> upsertVoyageByServerId(VoyagesCompanion voyage) async {
    final serverIdVal = voyage.serverId.present ? voyage.serverId.value : null;
    if (serverIdVal != null) {
      final existing = await (select(
        voyages,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(voyages).replace(voyage.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(voyages).insertOnConflictUpdate(voyage);
  }

  Future<void> upsertVehicleByServerId(VehiclesCompanion vehicle) async {
    final serverIdVal = vehicle.serverId.present
        ? vehicle.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        vehicles,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          vehicles,
        ).replace(vehicle.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(vehicles).insertOnConflictUpdate(vehicle);
  }

  Future<void> upsertIncidentByServerId(IncidentsCompanion incident) async {
    final serverIdVal = incident.serverId.present
        ? incident.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        incidents,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          incidents,
        ).replace(incident.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(incidents).insertOnConflictUpdate(incident);
  }

  Future<void> upsertDepenseByServerId(DepensesCompanion depense) async {
    final serverIdVal = depense.serverId.present
        ? depense.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        depenses,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          depenses,
        ).replace(depense.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(depenses).insertOnConflictUpdate(depense);
  }

  Future<void> upsertReservationByServerId(
    ReservationsCompanion reservation,
  ) async {
    final serverIdVal = reservation.serverId.present
        ? reservation.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        reservations,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          reservations,
        ).replace(reservation.copyWith(id: Value(existing.id)));
        return;
      }
      // Compatibilité: certaines anciennes lignes utilisaient `id` comme serverId.
      final legacy = await (select(
        reservations,
      )..where((t) => t.id.equals(serverIdVal))).getSingleOrNull();
      if (legacy != null) {
        await update(
          reservations,
        ).replace(reservation.copyWith(id: Value(legacy.id)));
        return;
      }
    }
    await into(reservations).insertOnConflictUpdate(reservation);
  }

  Future<void> upsertDocumentByServerId(DocumentsCompanion document) async {
    final serverIdVal = document.serverId.present
        ? document.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        documents,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          documents,
        ).replace(document.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(documents).insertOnConflictUpdate(document);
  }

  Future<void> upsertChargementByServerId(
    ChargementsCompanion chargement,
  ) async {
    final serverIdVal = chargement.serverId.present
        ? chargement.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        chargements,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          chargements,
        ).replace(chargement.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(chargements).insertOnConflictUpdate(chargement);
  }

  Future<void> upsertDechargementByServerId(
    DechargementsCompanion dechargement,
  ) async {
    final serverIdVal = dechargement.serverId.present
        ? dechargement.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        dechargements,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          dechargements,
        ).replace(dechargement.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(dechargements).insertOnConflictUpdate(dechargement);
  }

  // Feedbacks (utilise une requête brute pour éviter la dépendance aux getters générés)
  Future<List<Map<String, dynamic>>> getFeedbacksByVoyage(int voyageId) async {
    final rows = await customSelect(
      'SELECT * FROM feedbacks WHERE voyage_id = ? AND active = 1',
      variables: [Variable<int>(voyageId)],
    ).get();
    return rows.map((r) => r.data).toList();
  }

  Future<void> upsertFeedbackByServerId(FeedbacksCompanion feedback) async {
    final serverIdVal = feedback.serverId.present
        ? feedback.serverId.value
        : null;
    if (serverIdVal != null) {
      final existing = await (select(
        feedbacks,
      )..where((t) => t.serverId.equals(serverIdVal))).getSingleOrNull();
      if (existing != null) {
        await update(
          feedbacks,
        ).replace(feedback.copyWith(id: Value(existing.id)));
        return;
      }
    }
    await into(feedbacks).insertOnConflictUpdate(feedback);
  }

  // Méthodes pour la queue de synchronisation
  Future<List<SyncQueueData>> getPendingSyncItems() =>
      (select(syncQueue)..where((tbl) => tbl.status.equals('pending'))).get();

  Future<int> addToSyncQueue(SyncQueueCompanion item) =>
      into(syncQueue).insert(item);

  Future<bool> updateSyncItem(SyncQueueCompanion item) =>
      update(syncQueue).replace(item);

  Future<int> deleteSyncItem(int id) =>
      (delete(syncQueue)..where((tbl) => tbl.id.equals(id))).go();

  Future<void> clearCompletedSyncItems() async {
    await (delete(
      syncQueue,
    )..where((tbl) => tbl.status.equals('completed'))).go();
  }

  // Méthodes pour les sessions Odoo
  Future<OdooSessionData?> getActiveSession() async {
    final sessions =
        await (select(odooSessions)
              ..where((tbl) => tbl.isActive.equals(true))
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.lastUsedAt)])
              ..limit(1))
            .get();
    return sessions.isEmpty ? null : sessions.first;
  }

  Future<int> saveOdooSession(OdooSessionsCompanion session) async {
    // Désactiver toutes les sessions existantes
    await (update(odooSessions)..where((tbl) => tbl.isActive.equals(true)))
        .write(const OdooSessionsCompanion(isActive: Value(false)));

    // Insérer la nouvelle session active
    return await into(odooSessions).insert(session);
  }

  Future<bool> updateSessionLastUsed(int sessionId) async {
    final count =
        await (update(odooSessions)..where((tbl) => tbl.id.equals(sessionId)))
            .write(OdooSessionsCompanion(lastUsedAt: Value(DateTime.now())));
    return count > 0;
  }

  Future<void> deactivateAllSessions() async {
    await (update(odooSessions)..where((tbl) => tbl.isActive.equals(true)))
        .write(const OdooSessionsCompanion(isActive: Value(false)));
  }

  // Méthodes utilitaires
  Future<void> clearAllData() async {
    await delete(voyages).go();
    await delete(vehicles).go();
    await delete(incidents).go();
    await delete(depenses).go();
    await delete(gpsPositions).go();
    await delete(messages).go();
    await delete(plannings).go();
    await delete(documents).go();
    await delete(syncQueue).go();
  }

  Future<Map<String, int>> getDatabaseStatistics() async {
    final voyageCount = await (selectOnly(
      voyages,
    )..addColumns([voyages.id.count()])).getSingle();
    final vehicleCount = await (selectOnly(
      vehicles,
    )..addColumns([vehicles.id.count()])).getSingle();
    final incidentCount = await (selectOnly(
      incidents,
    )..addColumns([incidents.id.count()])).getSingle();
    final depenseCount = await (selectOnly(
      depenses,
    )..addColumns([depenses.id.count()])).getSingle();
    final positionCount = await (selectOnly(
      gpsPositions,
    )..addColumns([gpsPositions.id.count()])).getSingle();
    final messageCount = await (selectOnly(
      messages,
    )..addColumns([messages.id.count()])).getSingle();
    final planningCount = await (selectOnly(
      plannings,
    )..addColumns([plannings.id.count()])).getSingle();
    final documentCount = await (selectOnly(
      documents,
    )..addColumns([documents.id.count()])).getSingle();
    final syncCount = await (selectOnly(
      syncQueue,
    )..addColumns([syncQueue.id.count()])).getSingle();

    return {
      'voyages': voyageCount.read(voyages.id.count()) ?? 0,
      'vehicles': vehicleCount.read(vehicles.id.count()) ?? 0,
      'incidents': incidentCount.read(incidents.id.count()) ?? 0,
      'depenses': depenseCount.read(depenses.id.count()) ?? 0,
      'positions': positionCount.read(gpsPositions.id.count()) ?? 0,
      'messages': messageCount.read(messages.id.count()) ?? 0,
      'plannings': planningCount.read(plannings.id.count()) ?? 0,
      'documents': documentCount.read(documents.id.count()) ?? 0,
      'syncQueue': syncCount.read(syncQueue.id.count()) ?? 0,
    };
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'tms_mobile.db'));

    return NativeDatabase.createInBackground(file, logStatements: true);
  });
}
