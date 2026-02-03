import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tms_mobile/providers/app_provider.dart';
import 'package:tms_mobile/models/reservation.dart';
import 'package:tms_mobile/screens/home_screen.dart';
import 'package:tms_mobile/models/voyage.dart';

void main() {
  group('Dashboard reservations summary', () {
    testWidgets('shows planning summary and top reservations', (WidgetTester tester) async {
      final reservations = <Reservation>[
        Reservation(id: 1, name: 'Res A', status: 'planifie', writeDate: DateTime.now().subtract(const Duration(minutes: 5)), voyageId: 10),
        Reservation(id: 2, name: 'Res B', status: 'planifie', writeDate: DateTime.now().subtract(const Duration(minutes: 2)), voyageId: 11),
        Reservation(id: 3, name: 'Res C', status: 'en_cours', writeDate: DateTime.now().subtract(const Duration(minutes: 1)), voyageId: 12),
      ];

      final provider = AppProvider.test(initialReservations: reservations);

      await tester.pumpWidget(
        ChangeNotifierProvider<AppProvider>.value(
          value: provider,
          child: MaterialApp(home: HomeScreen()),
        ),
      );
      await tester.pumpAndSettle();

      // Expect the Planning summary section present
      expect(find.textContaining('Planning (Réservations)'), findsOneWidget);

      // Expect status chips counts (planifie:2, en_cours:1)
      expect(find.textContaining('planifie: 2'), findsWidgets);
      expect(find.textContaining('en_cours: 1'), findsWidgets);

      // Expect mini rows with reservation names
      expect(find.text('Res A'), findsWidgets);
      expect(find.text('Res B'), findsWidgets);
      expect(find.text('Res C'), findsWidgets);
    });
  });

  group('Voyages freshness badges', () {
    testWidgets('shows writeDate freshness and linked reservations count', (WidgetTester tester) async {
      final now = DateTime.now();
      final voyage = Voyage(
        id: 99,
        name: 'VY/001',
        status: 'planifie',
        writeDate: now.subtract(const Duration(minutes: 3)),
        createDate: now.subtract(const Duration(days: 1)),
        dateDepartPrevue: now,
        dateArriveePrevue: now.add(const Duration(hours: 5)),
        vehicle: Vehicle(id: 1, name: 'Truck', licensePlate: 'AA-123', documents: const [], createdAt: now, updatedAt: now),
        chauffeur: Chauffeur(id: 1, name: 'Driver', documents: const []),
        cargaison: Cargaison(id: 1, name: 'Cargo', description: 'Desc', poidsTotal: 0, volumeTotal: 0, produits: const []),
        agencesDepart: [ // Liste
          Agence(id: 1, name: 'A', adresse: ''),
        ],
        agencesArrivee: [ // Liste
          Agence(id: 2, name: 'B', adresse: ''),
        ],
        chargements: const [],
        dechargements: const [],
        createdAt: now,
        updatedAt: now,
      );

      final reservations = <Reservation>[
        Reservation(id: 10, name: 'R1', status: 'planifie', writeDate: now, voyageId: 99),
        Reservation(id: 11, name: 'R2', status: 'en_cours', writeDate: now, voyageId: 99),
      ];

      final provider = AppProvider.test(initialReservations: reservations, initialVoyages: [voyage]);

      await tester.pumpWidget(
        ChangeNotifierProvider<AppProvider>.value(
          value: provider,
          child: MaterialApp(home: HomeScreen()),
        ),
      );
      await tester.pumpAndSettle();

      // Navigate to Voyages tab
      await tester.tap(find.byIcon(Icons.route).last);
      await tester.pumpAndSettle();

      // Expect freshness text "MàJ:" and reservations linked count
      expect(find.textContaining('MàJ:'), findsWidgets);
      expect(find.textContaining('Reservations liées: 2'), findsWidgets);
    });
  });
}
