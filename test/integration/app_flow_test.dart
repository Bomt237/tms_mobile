import 'package:flutter_test/flutter_test.dart';
import 'package:tms_mobile/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Flow Integration Tests', () {
    testWidgets('Complete user journey test', (tester) async {
      // Lancer l'application
      app.main();
      await tester.pumpAndSettle();

      // Vérifier que l'écran de démarrage s'affiche
      expect(find.text('TMS SOREPCO'), findsOneWidget);
      
      // Attendre la navigation automatique
      await tester.pump(Duration(seconds: 3));
      await tester.pumpAndSettle();

      // Vérifier que l'écran de connexion s'affiche
      expect(find.text('Connexion TMS'), findsOneWidget);
      
      // Remplir les champs de connexion
      await tester.enterText(find.byKey(Key('server_ip')), '162.19.169.28');
      await tester.enterText(find.byKey(Key('port')), '12169');
      await tester.enterText(find.byKey(Key('database')), 'SIL_TMS');
      await tester.enterText(find.byKey(Key('username')), 'demo');
      await tester.enterText(find.byKey(Key('password')), 'demo');
      
      // Cocher "Se souvenir de moi"
      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      
      // Cliquer sur "Se connecter"
      await tester.tap(find.text('Se connecter'));
      await tester.pumpAndSettle();
      
      // Vérifier la navigation vers l'écran d'accueil
      expect(find.text('Tableau de Bord'), findsOneWidget);
      expect(find.text('Voyages'), findsOneWidget);
      expect(find.text('Actions'), findsOneWidget);
      expect(find.text('Messagerie'), findsOneWidget);
    });

    testWidgets('Navigation between tabs test', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      await tester.pump(Duration(seconds: 3));
      await tester.pumpAndSettle();

      // Login
      await tester.enterText(find.byKey(Key('username')), 'demo');
      await tester.enterText(find.byKey(Key('password')), 'demo');
      await tester.tap(find.text('Se connecter'));
      await tester.pumpAndSettle();

      // Naviguer vers l'onglet Voyages
      await tester.tap(find.text('Voyages'));
      await tester.pumpAndSettle();
      expect(find.text('Voyages'), findsOneWidget);

      // Naviguer vers l'onglet Actions
      await tester.tap(find.text('Actions'));
      await tester.pumpAndSettle();
      expect(find.text('Actions'), findsOneWidget);

      // Naviguer vers l'onglet Messagerie
      await tester.tap(find.text('Messagerie'));
      await tester.pumpAndSettle();
      expect(find.text('Messagerie'), findsOneWidget);

      // Retour au Dashboard
      await tester.tap(find.text('Tableau de Bord'));
      await tester.pumpAndSettle();
      expect(find.text('Tableau de Bord'), findsOneWidget);
    });

    testWidgets('SOS button accessibility test', (tester) async {
      app.main();
      await tester.pumpAndSettle();
      await tester.pump(Duration(seconds: 3));
      await tester.pumpAndSettle();

      // Login
      await tester.enterText(find.byKey(Key('username')), 'demo');
      await tester.enterText(find.byKey(Key('password')), 'demo');
      await tester.tap(find.text('Se connecter'));
      await tester.pumpAndSettle();

      // Vérifier que le bouton SOS est présent
      expect(find.byIcon(Icons.emergency), findsOneWidget);
      
      // Tester l'appui long sur le bouton SOS
      await tester.longPress(find.byIcon(Icons.emergency));
      await tester.pumpAndSettle();
      
      // Vérifier qu'un message de confirmation s'affiche
      expect(find.text('SOS'), findsOneWidget);
    });
  });
}
