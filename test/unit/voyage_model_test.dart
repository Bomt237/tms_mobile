import 'package:flutter_test/flutter_test.dart';
import 'package:tms_mobile/models/voyage.dart';

void main() {
  group('Voyage Model Tests', () {
    test('Voyage fromJson should parse correctly', () {
      final json = {
        'id': 1,
        'name': 'Voyage Douala-Yaoundé',
        'status': 'planifie',
        'date_depart_prevue': '2024-01-15T08:00:00Z',
        'date_arrivee_prevue': '2024-01-16T10:00:00Z',
        'vehicle': {
          'id': 1,
          'name': 'Camion 001',
          'license_plate': 'AB-123-CD'
        },
        'chauffeur': {
          'id': 1,
          'name': 'Jean Dupont'
        },
        'cargaison': {
          'id': 1,
          'description': 'Marchandises diverses'
        },
        'agence_depart': {
          'id': 1,
          'name': 'Agence Douala',
          'address': 'Douala, Cameroun'
        },
        'agence_arrivee': {
          'id': 2,
          'name': 'Agence Yaoundé',
          'address': 'Yaoundé, Cameroun'
        }
      };

      final voyage = Voyage.fromJson(json);
      
      expect(voyage.id, 1);
      expect(voyage.name, 'Voyage Douala-Yaoundé');
      expect(voyage.status, 'planifie');
      expect(voyage.vehicle?.name, 'Camion 001');
      expect(voyage.chauffeur?.name, 'Jean Dupont');
    });

    test('Voyage toJson should serialize correctly', () {
      final voyage = Voyage(
        id: 1,
        name: 'Test Voyage',
        status: 'en_cours',
        dateDepartPrevue: DateTime(2024, 1, 15, 8, 0),
        dateArriveePrevue: DateTime(2024, 1, 16, 10, 0),
        vehicle: Vehicle(id: 1, name: 'Test Vehicle', licensePlate: 'TEST-123'),
        chauffeur: Chauffeur(id: 1, name: 'Test Driver'),
        cargaison: Cargaison(id: 1, description: 'Test Cargo'),
        agenceDepart: Agence(id: 1, name: 'Test Agency', address: 'Test Address'),
        agenceArrivee: Agence(id: 2, name: 'Test Agency 2', address: 'Test Address 2'),
      );

      final json = voyage.toJson();
      
      expect(json['id'], 1);
      expect(json['name'], 'Test Voyage');
      expect(json['status'], 'en_cours');
    });

    test('Voyage status display should work correctly', () {
      final voyage = Voyage(
        id: 1,
        name: 'Test',
        status: 'planifie',
        dateDepartPrevue: DateTime.now(),
        dateArriveePrevue: DateTime.now().add(Duration(days: 1)),
      );

      expect(voyage.statusDisplay, 'Planifié');
      
      final voyageEnCours = voyage.copyWith(status: 'en_cours');
      expect(voyageEnCours.statusDisplay, 'En cours');
    });

    test('Voyage copyWith should work correctly', () {
      final original = Voyage(
        id: 1,
        name: 'Original',
        status: 'planifie',
        dateDepartPrevue: DateTime.now(),
        dateArriveePrevue: DateTime.now().add(Duration(days: 1)),
      );

      final modified = original.copyWith(
        status: 'en_cours',
        name: 'Modified'
      );

      expect(modified.id, 1);
      expect(modified.name, 'Modified');
      expect(modified.status, 'en_cours');
      expect(modified.dateDepartPrevue, original.dateDepartPrevue);
    });
  });
}
