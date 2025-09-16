import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:tms_mobile/providers/app_provider.dart';
import 'package:tms_mobile/screens/login_screen.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    testWidgets('Login screen displays correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => AppProvider(),
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Vérifier que tous les éléments sont présents
      expect(find.text('Connexion TMS'), findsOneWidget);
      expect(find.text('Serveur IP'), findsOneWidget);
      expect(find.text('Port'), findsOneWidget);
      expect(find.text('Base de données'), findsOneWidget);
      expect(find.text('Nom d\'utilisateur'), findsOneWidget);
      expect(find.text('Mot de passe'), findsOneWidget);
      expect(find.text('Se souvenir de moi'), findsOneWidget);
      expect(find.text('Se connecter'), findsOneWidget);
    });

    testWidgets('Form validation works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => AppProvider(),
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Essayer de se connecter sans remplir les champs
      await tester.tap(find.text('Se connecter'));
      await tester.pump();

      // Vérifier que les erreurs de validation s'affichent
      expect(find.text('Ce champ est requis'), findsNWidgets(5));
    });

    testWidgets('Form submission works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => AppProvider(),
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Remplir tous les champs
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

      // Vérifier que le formulaire est valide
      expect(find.text('Ce champ est requis'), findsNothing);
    });

    testWidgets('Password visibility toggle works', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => AppProvider(),
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Remplir le mot de passe
      await tester.enterText(find.byKey(Key('password')), 'testpassword');
      await tester.pump();

      // Vérifier que le mot de passe est masqué par défaut
      expect(find.text('testpassword'), findsNothing);

      // Cliquer sur l'icône de visibilité
      await tester.tap(find.byIcon(Icons.visibility_off));
      await tester.pump();

      // Vérifier que le mot de passe est maintenant visible
      expect(find.text('testpassword'), findsOneWidget);
    });

    testWidgets('Remember credentials checkbox works', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => AppProvider(),
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Vérifier que la checkbox n'est pas cochée par défaut
      final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
      expect(checkbox.value, false);

      // Cocher la checkbox
      await tester.tap(find.byType(Checkbox));
      await tester.pump();

      // Vérifier que la checkbox est maintenant cochée
      final updatedCheckbox = tester.widget<Checkbox>(find.byType(Checkbox));
      expect(updatedCheckbox.value, true);
    });
  });
}
