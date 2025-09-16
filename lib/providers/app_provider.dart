import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../models/incident.dart';
import '../services/odoo_service.dart';
import '../services/location_service.dart';

class AppProvider extends ChangeNotifier {
  final OdooService _odooService = OdooService();
  final LocationService _locationService = LocationService();

  // État de l'application
  bool _isAuthenticated = true; // Par défaut authentifié
  bool _isLoading = false;
  bool _isConnected = false;
  String? _errorMessage;

  // Données utilisateur
  Map<String, dynamic> _user = {
    'id': 1,
    'name': 'Jean Dupont',
    'email': 'jean.dupont@sorepco.com',
    'phone': '+237 6XX XXX XXX',
    'vehicle_id': 1, // ID du véhicule par défaut du chauffeur
  };

  // Données de l'application
  List<Voyage> _voyages = [];
  List<Depense> _expenses = [];
  List<Incident> _incidents = [];
  Voyage? _currentVoyage;

  // File d'attente hors ligne
  List<Map<String, dynamic>> _offlineQueue = [];

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  bool get isConnected => _isConnected;
  bool get isOnline => _isConnected;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic> get user => _user;
  List<Voyage> get voyages => _voyages;
  List<Depense> get expenses => _expenses;
  List<Incident> get incidents => _incidents;
  Voyage? get currentVoyage => _currentVoyage;
  List<Map<String, dynamic>> get offlineQueue => _offlineQueue;

  AppProvider() {
    _initializeApp();
  }

  // Initialisation de l'application
  Future<void> _initializeApp() async {
    _setLoading(true);
    
    try {
      // Simuler une connexion automatique à Odoo
      await _connectToOdoo();
      
      // Charger les données
      await _loadVoyages();
      await _loadExpenses();
      await _loadIncidents();
      
      // Démarrer le suivi GPS
      // await _locationService.startTracking();
      
      _setLoading(false);
    } catch (e) {
      _setError('Erreur lors de l\'initialisation: $e');
      _setLoading(false);
    }
  }

  // Connexion à Odoo
  Future<void> _connectToOdoo() async {
    try {
      final result = await _odooService.authenticate('demo', 'demo');
      if (result == true) {
        _isConnected = true;
        _errorMessage = null;
        notifyListeners();
      } else {
        _isConnected = false;
        _errorMessage = 'Échec de l\'authentification';
        notifyListeners();
      }
    } catch (e) {
      _isConnected = false;
      _errorMessage = 'Erreur de connexion: $e';
      notifyListeners();
    }
  }

  // Chargement des voyages
  Future<void> _loadVoyages() async {
    try {
      if (_isConnected) {
        final voyages = await _odooService.getVoyages();
        _voyages = voyages;
      } else {
        // Mode hors ligne - charger les données locales
        _voyages = _getOfflineVoyages();
      }
      
      if (_voyages.isNotEmpty) {
        _setCurrentVoyage(_voyages.first);
      }
      
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement des voyages: $e');
    }
  }

  // Chargement des dépenses
  Future<void> _loadExpenses() async {
    try {
      if (_isConnected) {
        // TODO: Implémenter getExpenses dans OdooService
        _expenses = [];
      } else {
        // Mode hors ligne - charger les données locales
        _expenses = [];
      }
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement des dépenses: $e');
    }
  }

  // Chargement des incidents
  Future<void> _loadIncidents() async {
    try {
      if (_isConnected) {
        // TODO: Implémenter getIncidents dans OdooService
        _incidents = [];
      } else {
        // Mode hors ligne - charger les données locales
        _incidents = [];
      }
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement des incidents: $e');
    }
  }

  // Démarrage d'un voyage
  Future<void> startVoyage(int voyageId, int odometreDepart) async {
    try {
      if (_isConnected) {
        final success = await _odooService.startVoyage(voyageId, odometreDepart);
        if (success == true) {
          // Mettre à jour le voyage local
          final index = _voyages.indexWhere((v) => v.id == voyageId);
          if (index != -1) {
            _voyages[index] = _voyages[index].copyWith(
              status: 'en_cours',
              dateDepartReelle: DateTime.now(),
              compteurDepart: odometreDepart,
            );
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'start_voyage',
          'voyageId': voyageId,
          'odometreDepart': odometreDepart,
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      _setError('Erreur lors du démarrage du voyage: $e');
    }
  }

  // Fin d'un voyage
  Future<void> finishVoyage(int voyageId, int odometreRetour) async {
    try {
      if (_isConnected) {
        final success = await _odooService.finishVoyage(voyageId, odometreRetour);
        if (success == true) {
          // Mettre à jour le voyage local
          final index = _voyages.indexWhere((v) => v.id == voyageId);
          if (index != -1) {
            _voyages[index] = _voyages[index].copyWith(
              status: 'termine',
              dateArriveeReelle: DateTime.now(),
              compteurRetour: odometreRetour,
            );
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'finish_voyage',
          'voyageId': voyageId,
          'odometreRetour': odometreRetour,
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      _setError('Erreur lors de la fin du voyage: $e');
    }
  }

  // Création d'une dépense
  Future<void> createExpense(Map<String, dynamic> expenseData) async {
    try {
      final depense = Depense(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: expenseData['voyageId'], // Peut être null si lié au véhicule
        vehicleId: expenseData['vehicleId'], // Peut être null si lié au voyage
        typeDepense: expenseData['typeDepense'],
        dateDepense: expenseData['dateDepense'],
        montantHt: expenseData['montantHt'],
        description: expenseData['description'],
        litreCarburant: expenseData['litreCarburant'],
        odometreCarburant: expenseData['odometreCarburant'],
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Ajouter à la liste locale
      _expenses.add(depense);
      notifyListeners();

      if (_isConnected) {
        // Envoyer à Odoo
        final success = await _odooService.createDepense(depense);
        if (success == true) {
          // Marquer comme synchronisée
          final index = _expenses.indexWhere((d) => d.id == depense.id);
          if (index != -1) {
            _expenses[index] = depense.copyWith(status: 'synchronise');
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'create_expense',
          'expense': depense.toJson(),
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      _setError('Erreur lors de la création de la dépense: $e');
    }
  }

  // Création d'un incident
  Future<void> createIncident(Map<String, dynamic> incidentData) async {
    try {
      final incident = Incident(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: incidentData['voyageId'], // Peut être null si lié au véhicule
        vehicleId: incidentData['vehicleId'], // Peut être null si lié au voyage
        typeIncident: incidentData['typeIncident'],
        gravite: incidentData['gravite'],
        dateIncident: incidentData['dateIncident'],
        latitude: incidentData['latitude'],
        longitude: incidentData['longitude'],
        description: incidentData['description'],
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Ajouter à la liste locale
      _incidents.add(incident);
      notifyListeners();

      if (_isConnected) {
        // Envoyer à Odoo
        final success = await _odooService.createIncident(incident);
        if (success == true) {
          // Marquer comme synchronisé
          final index = _incidents.indexWhere((i) => i.id == incident.id);
          if (index != -1) {
            _incidents[index] = incident.copyWith(status: 'synchronise');
            notifyListeners();
          }
        }
      } else {
        // Mode hors ligne - ajouter à la file d'attente
        _offlineQueue.add({
          'action': 'create_incident',
          'incident': incident.toJson(),
          'timestamp': DateTime.now(),
        });
        notifyListeners();
      }
    } catch (e) {
      _setError('Erreur lors de la création de l\'incident: $e');
    }
  }

  // Synchronisation des données hors ligne
  Future<void> syncOfflineData() async {
    if (!_isConnected || _offlineQueue.isEmpty) return;

    _setLoading(true);
    
    try {
      final queueCopy = List<Map<String, dynamic>>.from(_offlineQueue);
      
      for (final action in queueCopy) {
        try {
          switch (action['action']) {
            case 'start_voyage':
              await _odooService.startVoyage(
                action['voyageId'],
                action['odometreDepart'],
              );
              break;
            case 'finish_voyage':
              await _odooService.finishVoyage(
                action['voyageId'],
                action['odometreRetour'],
              );
              break;
            case 'create_expense':
              final depense = Depense.fromJson(action['expense']);
              await _odooService.createDepense(depense);
              break;
            case 'create_incident':
              final incident = Incident.fromJson(action['incident']);
              await _odooService.createIncident(incident);
              break;
          }
          
          // Retirer de la file d'attente
          _offlineQueue.remove(action);
        } catch (e) {
          // Garder l'action dans la file d'attente pour réessayer plus tard
          print('Erreur lors de la synchronisation de l\'action ${action['action']}: $e');
        }
      }
      
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la synchronisation: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Test de connexion
  Future<bool> testConnection(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      return await _odooService.testConnection(
        server,
        port,
        database,
        username,
        password,
        authMethod,
      );
    } catch (e) {
      _setError('Erreur lors du test de connexion: $e');
      return false;
    }
  }

  // Chargement des paramètres de connexion
  Future<Map<String, dynamic>?> loadConnectionSettings() async {
    try {
      return await _odooService.loadConnectionSettings();
    } catch (e) {
      _setError('Erreur lors du chargement des paramètres: $e');
      return null;
    }
  }

  // Sauvegarde des paramètres de connexion
  Future<void> saveConnectionSettings(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      await _odooService.saveConnectionSettings(
        server,
        port,
        database,
        username,
        password,
        authMethod,
      );
    } catch (e) {
      _setError('Erreur lors de la sauvegarde des paramètres: $e');
    }
  }

  // Méthodes utilitaires
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _setCurrentVoyage(Voyage voyage) {
    _currentVoyage = voyage;
    notifyListeners();
  }

  // Données hors ligne pour les tests
  List<Voyage> _getOfflineVoyages() {
    return [
      Voyage(
        id: 1,
        name: 'VY/2025/0001',
        status: 'planifie',
        dateDepartPrevue: DateTime.now().add(Duration(days: 1)),
        dateArriveePrevue: DateTime.now().add(Duration(days: 2)),
        vehicle: Vehicle(
          id: 1,
          name: 'Camion 001',
          licensePlate: 'AB-123-CD',
          documents: [],
        ),
        chauffeur: Chauffeur(
          id: 1,
          name: 'Jean Dupont',
          documents: [],
        ),
        cargaison: Cargaison(
          id: 1,
          name: 'Marchandises diverses',
          description: 'Marchandises diverses',
          poidsTotal: 5000.0,
          volumeTotal: 50.0,
          produits: [
            ProduitCargaison(
              id: 1,
              name: 'Produit A',
              quantitePrevue: 100,
              unite: 'kg',
              poidsUnitaire: 50.0,
            ),
          ],
        ),
        agenceDepart: Agence(
          id: 1,
          name: 'Agence Douala',
          adresse: 'Douala, Cameroun',
        ),
        agenceArrivee: Agence(
          id: 2,
          name: 'Agence Yaoundé',
          adresse: 'Yaoundé, Cameroun',
        ),
        chargements: [
          Chargement(
            id: 1,
            status: 'planifie',
            produits: [
              ProduitChargement(
                id: 1,
                name: 'Produit A',
                quantitePrevue: 100,
                unite: 'kg',
              ),
            ],
          ),
        ],
        dechargements: [
          Dechargement(
            id: 1,
            status: 'planifie',
            produits: [
              ProduitDechargement(
                id: 1,
                name: 'Produit A',
                quantitePrevue: 100,
                unite: 'kg',
              ),
            ],
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Voyage(
        id: 2,
        name: 'VY/2025/0002',
        status: 'en_cours',
        dateDepartPrevue: DateTime.now().subtract(Duration(hours: 2)),
        dateArriveePrevue: DateTime.now().add(Duration(hours: 4)),
        vehicle: Vehicle(
          id: 2,
          name: 'Camion 002',
          licensePlate: 'EF-456-GH',
          documents: [],
        ),
        chauffeur: Chauffeur(
          id: 2,
          name: 'Marie Martin',
          documents: [],
        ),
        cargaison: Cargaison(
          id: 2,
          name: 'Retour vide',
          description: 'Retour vide',
          poidsTotal: 0.0,
          volumeTotal: 0.0,
          produits: [],
        ),
        agenceDepart: Agence(
          id: 2,
          name: 'Agence Yaoundé',
          adresse: 'Yaoundé, Cameroun',
        ),
        agenceArrivee: Agence(
          id: 1,
          name: 'Agence Douala',
          adresse: 'Douala, Cameroun',
        ),
        chargements: [
          Chargement(
            id: 2,
            status: 'termine',
            produits: [
              ProduitChargement(
                id: 2,
                name: 'Retour vide',
                quantitePrevue: 0,
                unite: 'kg',
              ),
            ],
          ),
        ],
        dechargements: [
          Dechargement(
            id: 2,
            status: 'planifie',
            produits: [
              ProduitDechargement(
                id: 2,
                name: 'Retour vide',
                quantitePrevue: 0,
                unite: 'kg',
              ),
            ],
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }
}

