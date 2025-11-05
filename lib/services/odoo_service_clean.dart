import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../models/incident.dart';

class OdooService {
  // Configuration dynamique lue depuis SharedPreferences
  String? _server; // ex: '162.19.169.28'
  int? _port; // ex: 12169
  String? _dbName; // ex: 'SIL_TMS'

  String? _sessionId;
  int? _userId;
  String? _username;
  
  // Singleton pattern
  static final OdooService _instance = OdooService._internal();
  factory OdooService() => _instance;
  OdooService._internal();

  // Getters
  String? get sessionId => _sessionId;
  int? get userId => _userId;
  String? get username => _username;
  bool get isAuthenticated => _sessionId != null && _userId != null;

  // URL de base construite à partir de la configuration
  String get baseUrl => 'http://${_server ?? '162.19.169.28'}:${_port ?? 12169}';
  String get database => _dbName ?? 'SIL_TMS';

  // Compatibilité : certains appels utilisent encore `_baseUrl` et `_database`
  String get _baseUrl => baseUrl;
  String get _database => database;

  /// Charger les paramètres de connexion sauvegardés
  Future<Map<String, dynamic>?> loadConnectionSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final server = prefs.getString('odoo_server');
      final port = prefs.getInt('odoo_port');
      final database = prefs.getString('odoo_database');
      final username = prefs.getString('odoo_username');
      final authMethod = prefs.getString('odoo_auth_method');
      
      if (server != null && port != null && database != null && username != null) {
        return {
          'server': server,
          'port': port,
          'database': database,
          'username': username,
          'auth_method': authMethod ?? 'json_rpc',
        };
      }
      return null;
    } catch (e) {
      print('❌ Erreur lors du chargement des paramètres: $e');
      return null;
    }
  }

  /// Configurer le client depuis les préférences
  Future<void> configureFromPrefs() async {
    try {
      final settings = await loadConnectionSettings();
      if (settings != null) {
        _server = settings['server'];
        _port = settings['port'];
        _dbName = settings['database'];
        _username = settings['username'];
      }
    } catch (e) {
      print('❌ Erreur lors du chargement de la configuration: $e');
    }
  }

  /// Restaurer la session
  Future<void> restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _sessionId = prefs.getString('odoo_session_id');
      _userId = prefs.getInt('odoo_user_id');
      _username = prefs.getString('odoo_username');
    } catch (e) {
      print('❌ Erreur lors de la restauration de la session: $e');
    }
  }

  /// Sauvegarder la session
  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('odoo_session_id', _sessionId ?? '');
    await prefs.setInt('odoo_user_id', _userId ?? 0);
    await prefs.setString('odoo_username', _username ?? '');
  }

  /// Effacer la session
  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('odoo_session_id');
    await prefs.remove('odoo_user_id');
    await prefs.remove('odoo_username');
    _sessionId = null;
    _userId = null;
    _username = null;
  }

  /// Authentification
  Future<bool> authenticate(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/session/authenticate'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'db': _database,
            'login': username,
            'password': password,
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result']['uid'] != null) {
          _sessionId = response.headers['set-cookie']?.split(';')[0].split('=')[1];
          _userId = data['result']['uid'];
          _username = username;
          await _saveSession();
          return true;
        }
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de l\'authentification: $e');
      return false;
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    try {
      if (_sessionId != null) {
        await http.post(
          Uri.parse('$_baseUrl/web/session/destroy'),
          headers: {'Cookie': 'session_id=$_sessionId'},
        );
      }
    } catch (e) {
      print('⚠️ Erreur lors de la déconnexion: $e');
    } finally {
      await _clearSession();
    }
  }

  /// Vérifier la session
  Future<bool> checkSession() async {
    if (_sessionId == null) return false;

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/session/get_session_info'),
        headers: {'Cookie': 'session_id=$_sessionId'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] != null && data['result']['uid'] != null;
      }
      return false;
    } catch (e) {
      print('⚠️ Erreur lors de la vérification de session: $e');
      return false;
    }
  }

  /// Test de connexion
  Future<bool> testConnection(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('http://$server:$port/web/session/authenticate'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'db': database,
            'login': username,
            'password': password,
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] != null && data['result']['uid'] != null;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors du test de connexion: $e');
      return false;
    }
  }

  /// Sauvegarder les paramètres
  Future<void> saveConnectionSettings(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('odoo_server', server);
      await prefs.setInt('odoo_port', port);
      await prefs.setString('odoo_database', database);
      await prefs.setString('odoo_username', username);
      await prefs.setString('odoo_password', password);
      await prefs.setString('odoo_auth_method', authMethod);
      
      _server = server;
      _port = port;
      _dbName = database;
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      throw e;
    }
  }

  /// Récupérer les voyages
  Future<List<Voyage>> getVoyages() async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.voyage',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['chauffeur_id', '=', _userId]],
              'fields': [
                'id', 'name', 'status', 'date_depart_prevue', 'date_arrivee_prevue',
                'date_depart_reelle', 'date_arrivee_reelle', 'compteur_depart',
                'compteur_retour', 'instructions_particulieres', 'create_date', 'write_date',
                'vehicle_id', 'chauffeur_id', 'cargaison_id', 'agence_depart_id', 'agence_arrivee_id',
                'is_en_retour', 'code_confirmation', 'livraison_confirmee', 'nombre_tentatives_code'
              ],
              'order': 'date_depart_prevue desc',
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        print("donnee recue pour les voyages ${response.body}");
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          final List<Voyage> voyages = [];
          
          for (final rec in raw) {
            try {
              voyages.add(Voyage.fromJson(rec));
            } catch (e) {
              print('⚠️ Erreur parsing voyage ${rec['id']}: $e');
            }
          }
          return voyages;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des voyages: $e');
      return [];
    }
  }

  /// Créer une dépense
  Future<bool> createDepense(Depense depense) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.depense',
            'method': 'create',
            'args': [{
              'voyage_id': depense.voyageId,
              'vehicle_id': depense.vehicleId,
              'type_depense': depense.typeDepense.name,
              'date_depense': depense.dateDepense.toIso8601String(),
              'montant_ht': depense.montantHt,
              'description': depense.description,
              'litre_carburant': depense.litreCarburant,
              'odometre_carburant': depense.odometreCarburant,
              'observations': depense.observations,
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] != null;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de la création de la dépense: $e');
      return false;
    }
  }

  /// Créer un incident
  Future<bool> createIncident(Incident incident) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.incident',
            'method': 'create',
            'args': [{
              'voyage_id': incident.voyageId,
              'vehicle_id': incident.vehicleId,
              'type_incident': incident.typeIncident.name,
              'gravite': incident.gravite.name,
              'date_incident': incident.dateIncident.toIso8601String(),
              'coordonnees_gps': incident.hasLocation 
                  ? '${incident.latitude},${incident.longitude}'
                  : null,
              'description': incident.description,
              'lieu_incident': incident.lieuIncident,
              'observations': incident.observations,
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] != null;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de la création de l\'incident: $e');
      return false;
    }
  }

  /// Démarrer un voyage
  Future<bool> startVoyage(int voyageId, int compteurDepart) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.voyage',
            'method': 'write',
            'args': [[voyageId], {
              'status': 'en_cours',
              'date_depart_reelle': DateTime.now().toIso8601String(),
              'compteur_depart': compteurDepart,
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] == true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors du démarrage du voyage: $e');
      return false;
    }
  }

  /// Terminer un voyage
  Future<bool> finishVoyage(int voyageId, int compteurRetour) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.voyage',
            'method': 'write',
            'args': [[voyageId], {
              'status': 'termine',
              'date_arrivee_reelle': DateTime.now().toIso8601String(),
              'compteur_retour': compteurRetour,
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] == true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de la finalisation du voyage: $e');
      return false;
    }
  }

  /// Récupérer les plannings
  Future<List<Map<String, dynamic>>> getPlannings() async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.planning',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['chauffeur_id', '=', _userId]],
              'fields': [
                'id', 'name', 'date_debut', 'date_fin', 'status',
                'vehicle_id', 'chauffeur_id', 'description',
              ],
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          return List<Map<String, dynamic>>.from(data['result']);
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des plannings: $e');
      return [];
    }
  }

  /// Démarrer un planning
  Future<bool> startPlanning(int planningId) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.planning',
            'method': 'write',
            'args': [[planningId], {
              'status': 'en_cours',
              'date_debut': DateTime.now().toIso8601String(),
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] == true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors du démarrage du planning: $e');
      return false;
    }
  }

  /// Signaler un problème de maintenance
  Future<bool> reportMaintenanceIssue({
    required int vehicleId,
    required String description,
    required String typeMaintenance,
    required String kilometrage,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'fleet.vehicle.log.services',
            'method': 'create',
            'args': [{
              'vehicle_id': vehicleId,
              'description': description,
              'service_type_id': typeMaintenance,
              'odometer': kilometrage,
              'date': DateTime.now().toIso8601String(),
              'state': 'draft',
            }],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] != null;
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors du signalement de maintenance: $e');
      return false;
    }
  }
}