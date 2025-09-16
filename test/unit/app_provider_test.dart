import 'package:flutter_test/flutter_test.dart';
import 'package:tms_mobile/providers/app_provider.dart';
import 'package:tms_mobile/models/voyage.dart';

void main() {
  group('AppProvider Tests', () {
    late AppProvider appProvider;

    setUp(() {
      appProvider = AppProvider();
    });

    test('Provider should be initialized correctly', () {
      expect(appProvider.isLoading, false);
      expect(appProvider.isOnline, true);
      expect(appProvider.isAuthenticated, false);
      expect(appProvider.voyages, isEmpty);
      expect(appProvider.currentVoyage, isNull);
    });

    test('Login should update authentication state', () async {
      expect(appProvider.isAuthenticated, false);
      
      await appProvider.login('demo', 'demo');
      
      expect(appProvider.isAuthenticated, true);
      expect(appProvider.user?.username, 'demo');
    });

    test('Logout should clear authentication state', () async {
      // Login first
      await appProvider.login('demo', 'demo');
      expect(appProvider.isAuthenticated, true);
      
      // Logout
      await appProvider.logout();
      expect(appProvider.isAuthenticated, false);
      expect(appProvider.user, isNull);
      expect(appProvider.voyages, isEmpty);
    });

    test('Load voyages should update voyages list', () async {
      expect(appProvider.voyages, isEmpty);
      
      await appProvider.loadVoyages();
      
      expect(appProvider.voyages, isNotEmpty);
      expect(appProvider.isLoading, false);
    });

    test('Set current voyage should update currentVoyage', () {
      final voyage = Voyage(
        id: 1,
        name: 'Test Voyage',
        status: 'planifie',
        dateDepartPrevue: DateTime.now(),
        dateArriveePrevue: DateTime.now().add(Duration(days: 1)),
      );
      
      appProvider.setCurrentVoyage(voyage);
      
      expect(appProvider.currentVoyage, equals(voyage));
    });

    test('Start voyage should update voyage status', () async {
      final voyage = Voyage(
        id: 1,
        name: 'Test Voyage',
        status: 'planifie',
        dateDepartPrevue: DateTime.now(),
        dateArriveePrevue: DateTime.now().add(Duration(days: 1)),
      );
      
      appProvider.setCurrentVoyage(voyage);
      
      await appProvider.startVoyage(150000);
      
      expect(appProvider.currentVoyage?.status, 'en_cours');
      expect(appProvider.currentVoyage?.compteurDepart, 150000);
    });

    test('Finish voyage should update voyage status', () async {
      final voyage = Voyage(
        id: 1,
        name: 'Test Voyage',
        status: 'en_cours',
        dateDepartPrevue: DateTime.now(),
        dateArriveePrevue: DateTime.now().add(Duration(days: 1)),
        compteurDepart: 150000,
      );
      
      appProvider.setCurrentVoyage(voyage);
      
      await appProvider.finishVoyage(155000);
      
      expect(appProvider.currentVoyage?.status, 'termine');
      expect(appProvider.currentVoyage?.compteurRetour, 155000);
    });

    test('Create expense should add to expenses list', () async {
      expect(appProvider.expenses, isEmpty);
      
      await appProvider.createExpense({
        'voyage_id': 1,
        'type_depense': 'carburant',
        'montant_ht': 50.0,
        'description': 'Test expense'
      });
      
      expect(appProvider.expenses, isNotEmpty);
      expect(appProvider.expenses.first.montantHt, 50.0);
    });

    test('Create incident should add to incidents list', () async {
      expect(appProvider.incidents, isEmpty);
      
      await appProvider.createIncident({
        'voyage_id': 1,
        'type_incident': 'panne',
        'gravite': 'moyenne',
        'description': 'Test incident'
      });
      
      expect(appProvider.incidents, isNotEmpty);
      expect(appProvider.incidents.first.description, 'Test incident');
    });

    test('Offline mode should queue actions', () {
      appProvider.setOfflineMode();
      expect(appProvider.isOnline, false);
      
      // Actions should be queued when offline
      appProvider.createExpenseOffline({
        'voyage_id': 1,
        'type_depense': 'carburant',
        'montant_ht': 50.0,
        'description': 'Test expense'
      });
      
      expect(appProvider.offlineQueue, isNotEmpty);
    });

    test('Online mode should sync offline actions', () async {
      // Set offline and queue action
      appProvider.setOfflineMode();
      appProvider.createExpenseOffline({
        'voyage_id': 1,
        'type_depense': 'carburant',
        'montant_ht': 50.0,
        'description': 'Test expense'
      });
      
      expect(appProvider.offlineQueue, isNotEmpty);
      
      // Go online and sync
      await appProvider.setOnlineMode();
      
      expect(appProvider.offlineQueue, isEmpty);
    });
  });
}
