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
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get dateDepartPrevue => dateTime()();
  DateTimeColumn get dateArriveePrevue => dateTime()();
  DateTimeColumn get dateDepartReelle => dateTime().nullable()();
  DateTimeColumn get dateArriveeReelle => dateTime().nullable()();
  IntColumn get compteurDepart => integer().nullable()();
  IntColumn get compteurRetour => integer().nullable()();
  IntColumn get vehicleId => integer()();
  IntColumn get chauffeurId => integer()();
  IntColumn get cargaisonId => integer()();
  IntColumn get agenceDepartId => integer()();
  IntColumn get agenceArriveeId => integer()();
  TextColumn get instructionsParticulieres => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isEnRetour => boolean().withDefault(const Constant(false))();
  TextColumn get codeConfirmation => text().nullable()();
  BoolColumn get livraisonConfirmee => boolean().withDefault(const Constant(false))();
  DateTimeColumn get heureRetard => dateTime().nullable()();
  IntColumn get nombreTentativesCode => integer().withDefault(const Constant(0))();
  BoolColumn get notificationEnvoyee => boolean().withDefault(const Constant(false))();
  TextColumn get photoSignature => text().nullable()();
  RealColumn get latitudeDepart => real().nullable()();
  RealColumn get longitudeDepart => real().nullable()();
  RealColumn get latitudeArrivee => real().nullable()();
  RealColumn get longitudeArrivee => real().nullable()();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
}

@DataClassName('VehicleData')
class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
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
}

@DataClassName('IncidentData')
class Incidents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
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
  BoolColumn get notificationEnvoyee => boolean().withDefault(const Constant(false))();
  BoolColumn get synchronise => boolean().withDefault(const Constant(false))();
  TextColumn get photoPath => text().nullable()();
  TextColumn get videoPath => text().nullable()();
}

@DataClassName('DepenseData')
class Depenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  TextColumn get typeDepense => text()();
  DateTimeColumn get dateDepense => dateTime()();
  RealColumn get montantHt => real()();
  TextColumn get description => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  RealColumn get litreCarburant => real().nullable()();
  IntColumn get odometreCarburant => integer().nullable()();
  TextColumn get observations => text().nullable()();
  BoolColumn get synchronisee => boolean().withDefault(const Constant(false))();
  TextColumn get photoPath => text().nullable()();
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

// Base de données principale
@DriftDatabase(tables: [
  Voyages,
  Vehicles,
  Incidents,
  Depenses,
  GpsPositions,
  Messages,
  Plannings,
  Documents,
  SyncQueue,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Méthodes pour les voyages
  Future<List<VoyageData>> getAllVoyages() => select(voyages).get();
  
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
  
  Future<VehicleData?> getVehicleById(int id) => 
      (select(vehicles)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  
  Future<int> insertVehicle(VehiclesCompanion vehicle) => 
      into(vehicles).insert(vehicle);
  
  Future<bool> updateVehicle(VehiclesCompanion vehicle) => 
      update(vehicles).replace(vehicle);

  // Méthodes pour les incidents
  Future<List<IncidentData>> getAllIncidents() => select(incidents).get();
  
  Future<List<IncidentData>> getIncidentsByVoyage(int voyageId) =>
      (select(incidents)..where((tbl) => tbl.voyageId.equals(voyageId))).get();
  
  Future<int> insertIncident(IncidentsCompanion incident) => 
      into(incidents).insert(incident);
  
  Future<bool> updateIncident(IncidentsCompanion incident) => 
      update(incidents).replace(incident);

  // Méthodes pour les dépenses
  Future<List<DepenseData>> getAllDepenses() => select(depenses).get();
  
  Future<List<DepenseData>> getDepensesByVoyage(int voyageId) =>
      (select(depenses)..where((tbl) => tbl.voyageId.equals(voyageId))).get();
  
  Future<int> insertDepense(DepensesCompanion depense) => 
      into(depenses).insert(depense);
  
  Future<bool> updateDepense(DepensesCompanion depense) => 
      update(depenses).replace(depense);

  // Méthodes pour les positions GPS
  Future<List<GpsPositionData>> getAllGpsPositions() => select(gpsPositions).get();
  
  Future<List<GpsPositionData>> getGpsPositionsByVoyage(int voyageId) =>
      (select(gpsPositions)..where((tbl) => tbl.voyageId.equals(voyageId))).get();
  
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
  
  Future<List<PlanningData>> getPlanningsByDateRange(DateTime start, DateTime end) =>
      (select(plannings)..where((tbl) => 
          tbl.dateDebut.isBetweenValues(start, end))).get();
  
  Future<int> insertPlanning(PlanningsCompanion planning) => 
      into(plannings).insert(planning);
  
  Future<bool> updatePlanning(PlanningsCompanion planning) => 
      update(plannings).replace(planning);

  // Méthodes pour les documents
  Future<List<DocumentData>> getAllDocuments() => select(documents).get();
  
  Future<List<DocumentData>> getDocumentsByVehicle(int vehicleId) =>
      (select(documents)..where((tbl) => tbl.vehicleId.equals(vehicleId))).get();
  
  Future<List<DocumentData>> getDocumentsByPartner(int partnerId) =>
      (select(documents)..where((tbl) => tbl.partnerId.equals(partnerId))).get();
  
  Future<List<DocumentData>> getExpiringDocuments(DateTime beforeDate) =>
      (select(documents)..where((tbl) => tbl.dateExpiration.isSmallerThanValue(beforeDate))).get();
  
  Future<int> insertDocument(DocumentsCompanion document) => 
      into(documents).insert(document);
  
  Future<bool> updateDocument(DocumentsCompanion document) => 
      update(documents).replace(document);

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
    await (delete(syncQueue)..where((tbl) => tbl.status.equals('completed'))).go();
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
    final voyageCount = await (selectOnly(voyages)..addColumns([voyages.id.count()])).getSingle();
    final vehicleCount = await (selectOnly(vehicles)..addColumns([vehicles.id.count()])).getSingle();
    final incidentCount = await (selectOnly(incidents)..addColumns([incidents.id.count()])).getSingle();
    final depenseCount = await (selectOnly(depenses)..addColumns([depenses.id.count()])).getSingle();
    final positionCount = await (selectOnly(gpsPositions)..addColumns([gpsPositions.id.count()])).getSingle();
    final messageCount = await (selectOnly(messages)..addColumns([messages.id.count()])).getSingle();
    final planningCount = await (selectOnly(plannings)..addColumns([plannings.id.count()])).getSingle();
    final documentCount = await (selectOnly(documents)..addColumns([documents.id.count()])).getSingle();
    final syncCount = await (selectOnly(syncQueue)..addColumns([syncQueue.id.count()])).getSingle();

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
