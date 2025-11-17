import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../models/voyage.dart';
import '../services/location_service.dart';
import '../utils/app_theme.dart';

class MapsNavigationScreen extends StatefulWidget {
  final Voyage? voyage;
  final LatLng? destination;
  final String? destinationName;

  const MapsNavigationScreen({
    super.key,
    this.voyage,
    this.destination,
    this.destinationName,
  });

  @override
  State<MapsNavigationScreen> createState() => _MapsNavigationScreenState();
}

class _MapsNavigationScreenState extends State<MapsNavigationScreen> {
  GoogleMapController? _mapController;
  final LocationService _locationService = LocationService();
  
  LatLng? _currentPosition;
  LatLng? _destination;
  String? _destinationName;
  
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  
  bool _isNavigating = false;
  bool _isTrackingLocation = false;
  double? _distanceToDestination;
  double? _estimatedTimeArrival;
  
  StreamSubscription<Position>? _positionSubscription;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _initializeNavigation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNavigating ? 'Navigation' : 'Carte'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(_isTrackingLocation ? Icons.my_location : Icons.location_disabled),
            onPressed: _toggleLocationTracking,
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuSelection,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'center_position',
                child: Row(
                  children: [
                    Icon(Icons.center_focus_strong),
                    SizedBox(width: 8),
                    Text('Centrer sur ma position'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'map_type',
                child: Row(
                  children: [
                    Icon(Icons.layers),
                    SizedBox(width: 8),
                    Text('Type de carte'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'traffic',
                child: Row(
                  children: [
                    Icon(Icons.traffic),
                    SizedBox(width: 8),
                    Text('Afficher le trafic'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          _buildMap(),
          if (_currentPosition != null && _destination != null)
            _buildNavigationInfo(),
          _buildControlButtons(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return GoogleMap(
      onMapCreated: _onMapCreated,
      initialCameraPosition: CameraPosition(
        target: _currentPosition ?? const LatLng(4.0511, 9.7679), // Douala par défaut
        zoom: 15.0,
      ),
      markers: _markers,
      polylines: _polylines,
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      trafficEnabled: true,
      buildingsEnabled: true,
      compassEnabled: true,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
      onTap: _onMapTap,
    );
  }

  Widget _buildNavigationInfo() {
    if (!_isNavigating || _distanceToDestination == null) return SizedBox.shrink();

    return Positioned(
      top: 16,
      left: 16,
      right: 16,
      child: Card(
        elevation: 8,
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade700, Colors.blue.shade500],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.navigation, color: Colors.white, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Navigation vers',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          _destinationName ?? 'Destination',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.white),
                    onPressed: _stopNavigation,
                  ),
                ],
              ),
              
              SizedBox(height: 12),
              
              Row(
                children: [
                  Expanded(
                    child: _buildNavigationStat(
                      icon: Icons.straighten,
                      label: 'Distance',
                      value: _formatDistance(_distanceToDestination!),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildNavigationStat(
                      icon: Icons.access_time,
                      label: 'Temps estimé',
                      value: _formatDuration(_estimatedTimeArrival ?? 0),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationStat({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildControlButtons() {
    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Column(
        children: [
          if (_destination != null && !_isNavigating)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _startNavigation,
                icon: Icon(Icons.navigation),
                label: Text('DÉMARRER LA NAVIGATION'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          
          if (_isNavigating) ...[
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _stopNavigation,
                    icon: Icon(Icons.stop),
                    label: Text('ARRÊTER'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _showAlternativeRoutes,
                    icon: Icon(Icons.alt_route),
                    label: Text('ALTERNATIVES'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
          ],
          
          Row(
            children: [
              FloatingActionButton(
                heroTag: 'center_location',
                onPressed: _centerOnCurrentLocation,
                backgroundColor: Colors.blue,
                child: Icon(Icons.my_location, color: Colors.white),
                mini: true,
              ),
              SizedBox(width: 8),
              FloatingActionButton(
                heroTag: 'zoom_in',
                onPressed: _zoomIn,
                backgroundColor: Colors.grey[700],
                child: Icon(Icons.zoom_in, color: Colors.white),
                mini: true,
              ),
              SizedBox(width: 8),
              FloatingActionButton(
                heroTag: 'zoom_out',
                onPressed: _zoomOut,
                backgroundColor: Colors.grey[700],
                child: Icon(Icons.zoom_out, color: Colors.white),
                mini: true,
              ),
              Spacer(),
              if (widget.voyage != null)
                FloatingActionButton(
                  heroTag: 'voyage_info',
                  onPressed: _showVoyageInfo,
                  backgroundColor: AppTheme.primaryColor,
                  child: Icon(Icons.info, color: Colors.white),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Méthodes d'initialisation
  Future<void> _initializeNavigation() async {
    await _getCurrentLocation();
    _setupDestination();
    await _startLocationTracking();
  }

  Future<void> _getCurrentLocation() async {
    try {
      // Vérifier et demander les permissions avant d'obtenir la position
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('⚠️ Permission de localisation refusée');
          if (mounted) {
            _showPermissionDialog();
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('⚠️ Permission de localisation définitivement refusée');
        if (mounted) {
          _showPermissionDialog();
        }
        return;
      }

      // Vérifier que le service de localisation est activé
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          _showLocationServiceDialog();
        }
        return;
      }

      final position = await _locationService.getCurrentPosition();
      if (position != null) {
        setState(() {
          _currentPosition = LatLng(position.latitude, position.longitude);
        });
        _addCurrentLocationMarker();
      }
    } catch (e) {
      print('❌ Erreur lors de l\'obtention de la position: $e');
      if (mounted && e.toString().contains('denied')) {
        _showPermissionDialog();
      }
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Permission de localisation requise'),
        content: Text(
          'Cette application a besoin de votre position pour afficher la carte et la navigation. '
          'Veuillez autoriser l\'accès à la localisation dans les paramètres de l\'application.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Geolocator.openLocationSettings();
            },
            child: Text('Ouvrir les paramètres'),
          ),
        ],
      ),
    );
  }

  void _showLocationServiceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Service de localisation désactivé'),
        content: Text(
          'Le service de localisation GPS est désactivé. Veuillez l\'activer pour utiliser la navigation.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Geolocator.openLocationSettings();
            },
            child: Text('Ouvrir les paramètres'),
          ),
        ],
      ),
    );
  }

  void _setupDestination() {
    if (widget.destination != null) {
      _destination = widget.destination;
      _destinationName = widget.destinationName;
    } else if (widget.voyage != null) {
      // Utiliser l'agence d'arrivée du voyage
      if (widget.voyage!.agenceArrivee.latitude != null && 
          widget.voyage!.agenceArrivee.longitude != null) {
        _destination = LatLng(
          widget.voyage!.agenceArrivee.latitude!,
          widget.voyage!.agenceArrivee.longitude!,
        );
        _destinationName = widget.voyage!.agenceArrivee.name;
      }
    }
    
    if (_destination != null) {
      _addDestinationMarker();
    }
  }

  Future<void> _startLocationTracking() async {
    if (_isTrackingLocation) return;
    
    // Vérifier les permissions avant de démarrer le suivi
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || 
        permission == LocationPermission.deniedForever) {
      print('⚠️ Permission de localisation requise pour le suivi');
      return;
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Service de localisation désactivé');
      return;
    }
    
    setState(() {
      _isTrackingLocation = true;
    });

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      (Position position) {
        final newPosition = LatLng(position.latitude, position.longitude);
        
        setState(() {
          _currentPosition = newPosition;
        });
        
        _updateCurrentLocationMarker();
        
        if (_isNavigating && _destination != null) {
          _updateNavigationInfo();
          _checkForDeviationAlert();
        }
      },
      onError: (error) {
        print('❌ Erreur de suivi GPS: $error');
        if (mounted && error.toString().contains('denied')) {
          setState(() {
            _isTrackingLocation = false;
          });
          _showPermissionDialog();
        }
      },
    );
  }

  // Méthodes de contrôle de la carte
  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    
    if (_currentPosition != null) {
      _centerOnCurrentLocation();
    }
    
    if (_destination != null && _currentPosition != null) {
      _fitMarkersOnScreen();
    }
  }

  void _onMapTap(LatLng position) {
    if (!_isNavigating) {
      _showDestinationDialog(position);
    }
  }

  // Méthodes de navigation
  void _startNavigation() {
    if (_destination == null || _currentPosition == null) return;
    
    setState(() {
      _isNavigating = true;
    });
    
    _drawRoute();
    _updateNavigationInfo();
    _startNavigationTimer();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🧭 Navigation démarrée vers $_destinationName'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _stopNavigation() {
    setState(() {
      _isNavigating = false;
      _polylines.clear();
    });
    
    _navigationTimer?.cancel();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Navigation arrêtée')),
    );
  }

  void _startNavigationTimer() {
    _navigationTimer?.cancel();
    _navigationTimer = Timer.periodic(Duration(seconds: 30), (_) {
      if (_isNavigating) {
        _updateNavigationInfo();
      }
    });
  }

  // Méthodes de mise à jour
  void _updateNavigationInfo() {
    if (_currentPosition == null || _destination == null) return;
    
    final distance = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _destination!.latitude,
      _destination!.longitude,
    );
    
    setState(() {
      _distanceToDestination = distance;
      _estimatedTimeArrival = _calculateETA(distance);
    });
  }

  double _calculateETA(double distanceMeters) {
    // Estimation basée sur une vitesse moyenne de 50 km/h en ville
    const averageSpeedKmh = 50.0;
    final distanceKm = distanceMeters / 1000;
    return (distanceKm / averageSpeedKmh) * 60; // minutes
  }

  void _checkForDeviationAlert() {
    // TODO: Implémenter la détection de déviation d'itinéraire
    if (_distanceToDestination != null && _distanceToDestination! < 100) {
      // Destination atteinte
      _showArrivalAlert();
    }
  }

  // Méthodes de marqueurs
  void _addCurrentLocationMarker() {
    if (_currentPosition == null) return;
    
    _markers.add(Marker(
      markerId: const MarkerId('current_location'),
      position: _currentPosition!,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      infoWindow: const InfoWindow(title: 'Ma position'),
    ));
  }

  void _updateCurrentLocationMarker() {
    if (_currentPosition == null) return;
    
    _markers.removeWhere((marker) => marker.markerId.value == 'current_location');
    _addCurrentLocationMarker();
  }

  void _addDestinationMarker() {
    if (_destination == null) return;
    
    _markers.add(Marker(
      markerId: const MarkerId('destination'),
      position: _destination!,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: InfoWindow(title: _destinationName ?? 'Destination'),
    ));
  }

  // Méthodes de routage
  void _drawRoute() {
    if (_currentPosition == null || _destination == null) return;
    
    // Route simple (ligne droite) - En production, utiliser une API de routage
    final polyline = Polyline(
      polylineId: const PolylineId('route'),
      points: [_currentPosition!, _destination!],
      color: Colors.blue,
      width: 5,
      patterns: [PatternItem.dash(20), PatternItem.gap(10)],
    );
    
    setState(() {
      _polylines.add(polyline);
    });
  }

  // Méthodes de contrôle de la caméra
  void _centerOnCurrentLocation() {
    if (_mapController == null || _currentPosition == null) return;
    
    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: _currentPosition!,
          zoom: 16.0,
        ),
      ),
    );
  }

  void _fitMarkersOnScreen() {
    if (_mapController == null || _markers.length < 2) return;
    
    final bounds = _calculateBounds(_markers.map((m) => m.position).toList());
    
    _mapController!.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 100.0),
    );
  }

  LatLngBounds _calculateBounds(List<LatLng> positions) {
    double minLat = positions.first.latitude;
    double maxLat = positions.first.latitude;
    double minLng = positions.first.longitude;
    double maxLng = positions.first.longitude;
    
    for (final position in positions) {
      minLat = min(minLat, position.latitude);
      maxLat = max(maxLat, position.latitude);
      minLng = min(minLng, position.longitude);
      maxLng = max(maxLng, position.longitude);
    }
    
    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  void _zoomIn() {
    _mapController?.animateCamera(CameraUpdate.zoomIn());
  }

  void _zoomOut() {
    _mapController?.animateCamera(CameraUpdate.zoomOut());
  }

  // Méthodes d'interface utilisateur
  void _toggleLocationTracking() {
    if (_isTrackingLocation) {
      _positionSubscription?.cancel();
      setState(() {
        _isTrackingLocation = false;
      });
    } else {
      _startLocationTracking();
    }
  }

  void _handleMenuSelection(String value) {
    switch (value) {
      case 'center_position':
        _centerOnCurrentLocation();
        break;
      case 'map_type':
        _showMapTypeDialog();
        break;
      case 'traffic':
        // TODO: Toggle traffic
        break;
    }
  }

  void _showDestinationDialog(LatLng position) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nouvelle Destination'),
        content: Text('Définir cette position comme destination ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _destination = position;
                _destinationName = 'Destination personnalisée';
              });
              _addDestinationMarker();
              Navigator.pop(context);
            },
            child: Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _showMapTypeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Type de Carte'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Normal'),
              onTap: () {
                // TODO: Changer le type de carte
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Satellite'),
              onTap: () {
                // TODO: Changer le type de carte
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Hybride'),
              onTap: () {
                // TODO: Changer le type de carte
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAlternativeRoutes() {
    // TODO: Implémenter les itinéraires alternatifs
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Recherche d\'itinéraires alternatifs...')),
    );
  }

  void _showVoyageInfo() {
    if (widget.voyage == null) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Informations du Voyage'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Voyage: ${widget.voyage!.name}'),
            Text('Statut: ${widget.voyage!.statusDisplay}'),
            Text('Départ: ${widget.voyage!.agenceDepart.name}'),
            Text('Destination: ${widget.voyage!.agenceArrivee.name}'),
            if (_distanceToDestination != null)
              Text('Distance restante: ${_formatDistance(_distanceToDestination!)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showArrivalAlert() {
    if (!_isNavigating) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.flag, color: Colors.green),
            SizedBox(width: 8),
            Text('Destination Atteinte'),
          ],
        ),
        content: Text('Vous êtes arrivé à destination !'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _stopNavigation();
              
              if (widget.voyage != null) {
                // TODO: Proposer de marquer le voyage comme arrivé
              }
            },
            child: Text('Terminer'),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires
  String _formatDistance(double meters) {
    if (meters < 1000) {
      return '${meters.toInt()} m';
    } else {
      return '${(meters / 1000).toStringAsFixed(1)} km';
    }
  }

  String _formatDuration(double minutes) {
    if (minutes < 60) {
      return '${minutes.toInt()} min';
    } else {
      final hours = minutes / 60;
      final remainingMinutes = minutes % 60;
      return '${hours.toInt()}h ${remainingMinutes.toInt()}min';
    }
  }

  @override
  void dispose() {
    _positionSubscription?.cancel();
    _navigationTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }
}
