import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/gps_position.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  Timer? _gpsTimer;
  StreamSubscription<Position>? _positionStream;
  bool _isTracking = false;
  
  // Paramètres configurables
  int _delaiCaptureMinutes = 5; // Délai par défaut : 5 minutes
  double _precisionMinimale = 10.0; // Précision minimale en mètres
  double _distanceMinimale = 50.0; // Distance minimale en mètres pour enregistrer

  // Getters
  bool get isTracking => _isTracking;
  int get delaiCaptureMinutes => _delaiCaptureMinutes;
  double get precisionMinimale => _precisionMinimale;
  double get distanceMinimale => _distanceMinimale;

  /// Initialiser le service de localisation
  Future<bool> initialize() async {
    try {
      // Vérifier les permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('❌ Permission de localisation refusée');
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('❌ Permission de localisation définitivement refusée');
        return false;
      }

      // Charger les paramètres sauvegardés
      await _loadSettings();
      
      print('✅ Service de localisation initialisé');
      return true;
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation du service de localisation: $e');
      return false;
    }
  }

  /// Démarrer le suivi GPS
  Future<bool> startTracking() async {
    if (_isTracking) return true;

    try {
      // Vérifier que le service est disponible
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('❌ Service de localisation désactivé');
        return false;
      }

      _isTracking = true;
      
      // Démarrer le timer pour la capture périodique
      _startPeriodicCapture();
      
      // Démarrer l'écoute en temps réel pour les mouvements
      _startRealTimeTracking();
      
      print('✅ Suivi GPS démarré (délai: ${_delaiCaptureMinutes} min)');
      return true;
    } catch (e) {
      print('❌ Erreur lors du démarrage du suivi GPS: $e');
      _isTracking = false;
      return false;
    }
  }

  /// Arrêter le suivi GPS
  Future<void> stopTracking() async {
    if (!_isTracking) return;

    _isTracking = false;
    _gpsTimer?.cancel();
    _positionStream?.cancel();
    
    print('⏹️ Suivi GPS arrêté');
  }

  /// Démarrer la capture périodique
  void _startPeriodicCapture() {
    _gpsTimer?.cancel();
    _gpsTimer = Timer.periodic(
      Duration(minutes: _delaiCaptureMinutes),
      (_) => _capturePosition(),
    );
  }

  /// Démarrer l'écoute en temps réel
  void _startRealTimeTracking() {
    _positionStream?.cancel();
    
    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // 10 mètres
    );

    _positionStream = Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen(
      (Position position) {
        // Enregistrer seulement si la position est suffisamment précise
        if (position.accuracy <= _precisionMinimale) {
          _onPositionUpdate(position);
        }
      },
      onError: (error) {
        print('❌ Erreur lors de l\'écoute GPS: $error');
      },
    );
  }

  /// Capturer une position manuellement
  Future<void> _capturePosition() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      if (position.accuracy <= _precisionMinimale) {
        await _onPositionUpdate(position);
      }
    } catch (e) {
      print('❌ Erreur lors de la capture GPS: $e');
    }
  }

  /// Traiter une mise à jour de position
  Future<void> _onPositionUpdate(Position position) async {
    try {
      // Créer l'objet GpsPosition
      final gpsPosition = GpsPosition(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: 0, // Sera mis à jour par l'appelant
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: position.timestamp ?? DateTime.now(),
        altitude: position.altitude,
        precision: position.accuracy,
        vitesse: position.speed,
        adresse: null, // Sera récupéré plus tard si nécessaire
        synchronisee: false,
      );

      // Sauvegarder localement
      await _savePositionLocally(gpsPosition);
      
      // Notifier les listeners (si implémenté)
      // _notifyPositionUpdate(gpsPosition);
      
      print('📍 Position GPS enregistrée: ${position.latitude}, ${position.longitude}');
    } catch (e) {
      print('❌ Erreur lors du traitement de la position: $e');
    }
  }

  /// Sauvegarder la position localement
  Future<void> _savePositionLocally(GpsPosition position) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final positions = prefs.getStringList('gps_positions') ?? [];
      
      // Ajouter la nouvelle position
      positions.add(position.toJson().toString());
      
      // Garder seulement les 1000 dernières positions
      if (positions.length > 1000) {
        positions.removeRange(0, positions.length - 1000);
      }
      
      await prefs.setStringList('gps_positions', positions);
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde locale: $e');
    }
  }

  /// Récupérer les positions sauvegardées localement
  Future<List<GpsPosition>> getLocalPositions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final positions = prefs.getStringList('gps_positions') ?? [];
      
      return positions
          .map((json) => GpsPosition.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('❌ Erreur lors de la récupération des positions locales: $e');
      return [];
    }
  }

  /// Mettre à jour les paramètres de capture
  Future<void> updateSettings({
    int? delaiCaptureMinutes,
    double? precisionMinimale,
    double? distanceMinimale,
  }) async {
    if (delaiCaptureMinutes != null) {
      _delaiCaptureMinutes = delaiCaptureMinutes;
    }
    if (precisionMinimale != null) {
      _precisionMinimale = precisionMinimale;
    }
    if (distanceMinimale != null) {
      _distanceMinimale = distanceMinimale;
    }

    // Sauvegarder les nouveaux paramètres
    await _saveSettings();
    
    // Redémarrer le suivi si actif
    if (_isTracking) {
      _startPeriodicCapture();
    }
    
    print('✅ Paramètres GPS mis à jour');
  }

  /// Définir les paramètres GPS (alias pour updateSettings)
  Future<void> setGpsSettings(
    int delaiCaptureMinutes,
    double precisionMinimale,
    double distanceMinimale,
  ) async {
    await updateSettings(
      delaiCaptureMinutes: delaiCaptureMinutes,
      precisionMinimale: precisionMinimale,
      distanceMinimale: distanceMinimale,
    );
  }

  /// Sauvegarder les paramètres
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('gps_delai_capture', _delaiCaptureMinutes);
      await prefs.setDouble('gps_precision_minimale', _precisionMinimale);
      await prefs.setDouble('gps_distance_minimale', _distanceMinimale);
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres GPS: $e');
    }
  }

  /// Charger les paramètres sauvegardés
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _delaiCaptureMinutes = prefs.getInt('gps_delai_capture') ?? 5;
      _precisionMinimale = prefs.getDouble('gps_precision_minimale') ?? 10.0;
      _distanceMinimale = prefs.getDouble('gps_distance_minimale') ?? 50.0;
    } catch (e) {
      print('❌ Erreur lors du chargement des paramètres GPS: $e');
    }
  }

  /// Obtenir la position actuelle
  Future<Position?> getCurrentPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      print('❌ Erreur lors de la récupération de la position actuelle: $e');
      return null;
    }
  }

  /// Calculer la distance entre deux points
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  /// Nettoyer les ressources
  void dispose() {
    stopTracking();
    _gpsTimer?.cancel();
    _positionStream?.cancel();
  }
}
