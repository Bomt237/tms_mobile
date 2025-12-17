import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'providers/app_provider.dart';
import 'services/notification_service.dart';
import 'services/document_alert_service.dart';
import 'services/confirmation_code_service.dart';
import 'services/sync_service.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/planning_screen.dart';
import 'screens/documents_alerts_screen.dart';
import 'screens/maintenance_screen.dart';
import 'screens/maps_navigation_screen.dart';
import 'utils/app_theme.dart';
import 'package:latlong2/latlong.dart';
import 'utils/app_navigator.dart';
import 'screens/messagerie_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialiser le formatage des dates pour la locale française
  await initializeDateFormatting('fr_FR', null);
  
  // Initialiser Firebase
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('⚠️ Erreur Firebase: $e');
  }
  
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    // Initialiser les services en arrière-plan
    try {
      await NotificationService().initialize();
      await DocumentAlertService().initialize();
      await ConfirmationCodeService().loadSavedConfirmations();
      await SyncService().initialize();
    } catch (e) {
      print('⚠️ Erreur lors de l\'initialisation des services: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: MaterialApp(
        title: 'TMS Mobile SOREPCO',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        navigatorKey: appNavigatorKey,
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
        routes: {
          '/login': (context) => LoginScreen(),
          '/home': (context) => HomeScreen(),
          '/planning': (context) => PlanningScreen(),
          '/documents_alerts': (context) => DocumentsAlertsScreen(),
          '/maintenance': (context) => MaintenanceScreen(),
          '/messagerie': (context) => MessagerieScreen(),
        },
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/maps_navigation':
              final args = settings.arguments as Map<String, dynamic>?;
              final rawDest = args?['destination'];
              LatLng? destination;
              if (rawDest is LatLng) {
                destination = rawDest;
              } else if (rawDest is Map) {
                final lat = rawDest['lat'] ?? rawDest['latitude'];
                final lng = rawDest['lng'] ?? rawDest['lon'] ?? rawDest['longitude'];
                if (lat is num && lng is num) {
                  destination = LatLng(lat.toDouble(), lng.toDouble());
                }
              } else if (rawDest != null) {
                // Supporte des objets type Google LatLng (latitude/longitude) sans dépendre du type
                try {
                  final lat = (rawDest as dynamic).latitude;
                  final lng = (rawDest as dynamic).longitude;
                  if (lat is num && lng is num) {
                    destination = LatLng(lat.toDouble(), lng.toDouble());
                  }
                } catch (_) {}
              }
              return MaterialPageRoute(
                builder: (context) => MapsNavigationScreen(
                  voyage: args?['voyage'],
                  destination: destination,
                  destinationName: args?['destinationName'],
                ),
              );
            default:
              return null;
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    // Nettoyer les services
    NotificationService().dispose();
    DocumentAlertService().dispose();
    ConfirmationCodeService().dispose();
    SyncService().dispose();
    super.dispose();
  }
}
