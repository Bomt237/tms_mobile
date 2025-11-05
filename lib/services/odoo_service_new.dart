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

  /// Authentification avec Odoo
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
          return true;
        }
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors de l\'authentification: $e');
      return false;
    }
  }

  /// Tester la connexion
  Future<bool> testConnection(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('http://$server:$port/web/database/list'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'].contains(database);
      }
      return false;
    } catch (e) {
      print('❌ Erreur lors du test de connexion: $e');
      return false;
    }
  }

  /// Sauvegarder les paramètres de connexion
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
      await prefs.setString('odoo_password', password); // À sécuriser en production
      await prefs.setString('odoo_auth_method', authMethod);
      
      // Mettre à jour les paramètres actuels
      _server = server;
      _port = port;
      _dbName = database;
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      throw e;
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

  /// Charge les paramètres de connexion depuis les préférences
  Future<void> configureFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _server = prefs.getString('odoo_server');
    _port = prefs.getInt('odoo_port');
    _dbName = prefs.getString('odoo_database');
  }

  /// Restaure une session existante
  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    _sessionId = prefs.getString('odoo_session_id');
    _userId = prefs.getInt('odoo_user_id');
    _username = prefs.getString('odoo_username');
  }

  /// Charge les paramètres de connexion
  Future<Map<String, dynamic>> loadConnectionSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'server': prefs.getString('odoo_server'),
      'port': prefs.getInt('odoo_port'),
      'database': prefs.getString('odoo_database'),
      'username': prefs.getString('odoo_username'),
      'authMethod': prefs.getString('odoo_auth_method'),
    };
  }
}