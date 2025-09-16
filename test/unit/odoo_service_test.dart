import 'package:flutter_test/flutter_test.dart';
import 'package:tms_mobile/services/odoo_service.dart';
import 'package:tms_mobile/models/voyage.dart';

void main() {
  group('OdooService Tests', () {
    late OdooService odooService;

    setUp(() {
      odooService = OdooService();
    });

    test('Service should be initialized correctly', () {
      expect(odooService, isNotNull);
      expect(odooService.baseUrl, isNotEmpty);
    });

    test('Authentication should return session data', () async {
      // Test avec des données mock
      final result = await odooService.authenticate('demo', 'demo');
      
      expect(result, isA<Map<String, dynamic>>());
      expect(result['session_id'], isNotNull);
      expect(result['user_id'], isNotNull);
    });

    test('Get voyages should return list', () async {
      final voyages = await odooService.getVoyages();
      expect(voyages, isA<List<Voyage>>());
    });

    test('Get voyage details should return voyage', () async {
      final voyage = await odooService.getVoyageDetails(1);
      expect(voyage, isA<Voyage>());
    });

    test('Start voyage should update status', () async {
      final result = await odooService.startVoyage(1, 150000);
      expect(result, isTrue);
    });

    test('Finish voyage should update status', () async {
      final result = await odooService.finishVoyage(1, 155000);
      expect(result, isTrue);
    });

    test('Create expense should return success', () async {
      final result = await odooService.createDepense({
        'voyage_id': 1,
        'type_depense': 'carburant',
        'montant_ht': 50.0,
        'description': 'Test expense'
      });
      expect(result, isTrue);
    });

    test('Create incident should return success', () async {
      final result = await odooService.createIncident({
        'voyage_id': 1,
        'type_incident': 'panne',
        'gravite': 'moyenne',
        'description': 'Test incident'
      });
      expect(result, isTrue);
    });

    test('Send GPS position should return success', () async {
      final result = await odooService.sendGpsPosition(1, 4.0511, 9.7679);
      expect(result, isTrue);
    });
  });
}
