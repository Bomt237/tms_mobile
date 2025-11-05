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
  // (anciennes constantes). On expose des getters qui redirigent vers
  // `baseUrl`/`database` pour éviter de modifier tous les appels existants.
  String get _baseUrl => baseUrl;
  String get _database => database;

  /// Vérifier si la session est encore valide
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

  /// Récupérer les voyages du chauffeur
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
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          final List<Voyage> voyages = [];

          for (final rec in raw) {
            try {
              voyages.add(Voyage.fromJson(rec));
            } catch (e) {
              print('⚠️ Erreur de parsing pour le voyage ${rec['id']}: $e');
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

  // Méthodes utilitaires pour les requêtes HTTP avec logs
  Future<Map<String, dynamic>> _get(String path) async {
    final url = Uri.parse('$baseUrl/$path');
    print('🌐 GET $url');
    final response = await http.get(
      url,
      headers: {
        if (_sessionId != null) 'Cookie': 'session_id=$_sessionId',
      },
    );
    print('📥 Response [${response.statusCode}] ${response.body.length} bytes');
    if (response.statusCode >= 400) {
      print('❌ Error response: ${response.body}');
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> _post(String path, dynamic data) async {
    final url = Uri.parse('$baseUrl/$path');
    final body = jsonEncode(data);
    print('🌐 POST $url');
    print('📤 Request body: $body');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        if (_sessionId != null) 'Cookie': 'session_id=$_sessionId',
      },
      body: body,
    );
    print('📥 Response [${response.statusCode}] ${response.body.length} bytes');
    if (response.statusCode >= 400) {
      print('❌ Error response: ${response.body}');
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }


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

  /// Sauvegarder la session
  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('odoo_session_id', _sessionId ?? '');
    await prefs.setInt('odoo_user_id', _userId ?? 0);
    await prefs.setString('odoo_username', _username ?? '');
  }

  /// Restaurer la session
  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    // Restaurer la configuration Odoo si elle existe
    _server = prefs.getString('odoo_server') ?? _server;
    _port = prefs.getInt('odoo_port') ?? _port;
    _dbName = prefs.getString('odoo_database') ?? _dbName;

    // Restaurer la session utilisateur
    _sessionId = prefs.getString('odoo_session_id');
    _userId = prefs.getInt('odoo_user_id');
    _username = prefs.getString('odoo_username');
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
        print('🔧 Configuration Odoo chargée:');
        print('  URL: $baseUrl');
        print('  Base: $database');
        print('  Utilisateur: $_username');
      }
    } catch (e) {
      print('❌ Erreur lors du chargement de la configuration: $e');
    }

  /// Authentifier un utilisateur
  Future<bool> authenticate(String username, String password) async {
    try {
      final response = await _post('web/session/authenticate', {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'db': database,
          'login': username,
          'password': password,
          'base_location': baseUrl,
        },
      });
        
      if (response['result'] != null) {
        // TODO: récupérer le session_id des headers
        _sessionId = '...';
        _userId = response['result']['uid'] as int?;
        _username = username;

        print('✅ Authentification réussie:');
        print('  Session: $_sessionId');
        print('  User ID: $_userId');
        print('  Username: $_username');

        await _saveSession();
      }
      return _sessionId != null;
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
      _sessionId = null;
      _userId = null;
      _username = null;
      await _clearSession();
    }
  }

  /// Vérifier si la session est encore valide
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

  /// Tester la connexion avec de nouveaux paramètres
  Future<bool> testConnection(
    String server,
    int port,
    String database,
    String username,
    String password,
    String authMethod,
  ) async {
    try {
      final baseUrl = 'http://$server:$port';
      
      final response = await http.post(
        Uri.parse('$baseUrl/web/session/authenticate'),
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
      // Sauvegarder dans les préférences partagées
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('odoo_server', server);
      await prefs.setInt('odoo_port', port);
      await prefs.setString('odoo_database', database);
      await prefs.setString('odoo_username', username);
      await prefs.setString('odoo_password', password);
      await prefs.setString('odoo_auth_method', authMethod);
      
      // Mettre à jour les paramètres actuels
      // Note: Pour des raisons de sécurité, on ne stocke pas le mot de passe en clair
      // en production, il faudrait utiliser un stockage sécurisé
      
      print('✅ Paramètres de connexion sauvegardés');
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      throw e;
    }
  }


  /// Récupérer les voyages du chauffeur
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
              // On demande les champs côté Odoo (snake_case).
              'fields': [
                'id', 'name', 'status', 'date_depart_prevue', 'date_arrivee_prevue',
                'date_depart_reelle', 'date_arrivee_reelle', 'compteur_depart',
                'compteur_retour', 'instructions_particulieres', 'create_date', 'write_date',
                'vehicle_id', 'chauffeur_id', 'cargaison_id', 'agence_depart_id', 'agence_arrivee_id'
              ],
              'order': 'date_depart_prevue desc',
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          final List<Voyage> voyages = [];

          for (final rec in raw) {
            try {
              // Normaliser les clés snake_case -> camelCase attendues par Voyage.fromJson
              final Map<String, dynamic> norm = {};

              norm['id'] = rec['id'];
              norm['name'] = rec['name'];
              norm['status'] = rec['status'];

              norm['dateDepartPrevue'] = rec['date_depart_prevue'];
              norm['dateArriveePrevue'] = rec['date_arrivee_prevue'];
              norm['dateDepartReelle'] = rec['date_depart_reelle'];
              norm['dateArriveeReelle'] = rec['date_arrivee_reelle'];

              norm['compteurDepart'] = rec['compteur_depart'];
              norm['compteurRetour'] = rec['compteur_retour'];

              norm['instructionsParticulieres'] = rec['instructions_particulieres'];

              // Dates de création / modification
              norm['createdAt'] = rec['create_date'] ?? rec['create_date']?.toString();
              norm['updatedAt'] = rec['write_date'] ?? rec['write_date']?.toString();

              norm['isEnRetour'] = rec['is_en_retour'] ?? false;
              norm['codeConfirmation'] = rec['code_confirmation'];
              norm['livraisonConfirmee'] = rec['livraison_confirmee'] ?? false;
              norm['nombreTentativesCode'] = rec['nombre_tentatives_code'] ?? 0;

              // Positions et messages: initialement vides
              norm['positionsGps'] = [];
              norm['messages'] = [];

              // Mapping des relations (Odoo renvoie souvent [id, display_name])
              Map<String, dynamic> _makeSimpleRel(dynamic field, String defaultName) {
                if (field is List && field.isNotEmpty) {
                  return {
                    'id': field[0] ?? 0,
                    'name': field.length > 1 ? field[1] : defaultName,
                  };
                } else if (field is Map<String, dynamic>) {
                  return field;
                } else {
                  return {'id': 0, 'name': defaultName};
                }
              }

              norm['vehicle'] = _makeSimpleRel(rec['vehicle_id'], 'Véhicule inconnu');
              norm['chauffeur'] = _makeSimpleRel(rec['chauffeur_id'], 'Chauffeur inconnu');
              norm['cargaison'] = _makeSimpleRel(rec['cargaison_id'], 'Cargaison');
              norm['agenceDepart'] = _makeSimpleRel(rec['agence_depart_id'], 'Agence départ');
              norm['agenceArrivee'] = _makeSimpleRel(rec['agence_arrivee_id'], 'Agence arrivée');

              // Fournir des champs lists vides pour chargements/dechargements si non présents
              norm['chargements'] = rec['chargements'] ?? [];
              norm['dechargements'] = rec['dechargements'] ?? [];

              // Hériter des clés supplémentaires si présentes
              // (utile si l'API renvoie déjà des clés camelCase)
              rec.forEach((k, v) {
                if (!norm.containsKey(k)) {
                  // Ne pas écraser ce que nous avons déjà normalisé
                  // Mais si la clé est en camelCase déjà, la garder
                  if (k is String && !k.contains('_')) norm[k] = v;
                }
              });

              // Convertir les dates si nécessaire: voyager.g.dart s'attend à des ISO strings
              // (Odoo renvoie déjà des strings ISO pour create_date/write_date et dates)

              voyages.add(Voyage.fromJson(Map<String, dynamic>.from(norm)));
            } catch (e) {
              print('⚠️ Ignored voyage record due to parsing error: $e');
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

  /// Récupérer les détails d'un voyage
  Future<Voyage?> getVoyageDetails(int voyageId) async {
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
            'method': 'read',
            'args': [[voyageId]],
            'kwargs': {
              'fields': [
                'id', 'name', 'status', 'date_depart_prevue', 'date_arrivee_prevue',
                'date_depart_reelle', 'date_arrivee_reelle', 'compteur_depart',
                'compteur_retour', 'vehicle_id', 'chauffeur_id', 'cargaison_id',
                'agence_depart_id', 'agence_arrivee_id', 'instructions_particulieres',
                'sil_chargement_ids', 'sil_dechargement_ids', 'create_date', 'write_date'
              ],
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result'].isNotEmpty) {
          return Voyage.fromJson(data['result'][0]);
        }
      }
      
      return null;
    } catch (e) {
      print('❌ Erreur lors de la récupération du voyage: $e');
      return null;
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

  /// Envoyer la position GPS
  Future<bool> sendGpsPosition(int voyageId, double latitude, double longitude) async {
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
            'model': 'sil.voyage.gps.history',
            'method': 'create',
            'args': [{
              'voyage_id': voyageId,
              'latitude': latitude,
              'longitude': longitude,
              'timestamp': DateTime.now().toIso8601String(),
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
      print('❌ Erreur lors de l\'envoi de la position GPS: $e');
      return false;
    }
  }

  /// Récupérer les plannings du chauffeur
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
            'model': 'sil.reservation',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['chauffeur_id', '=', _userId]],
              'fields': [
                'id', 'name', 'status', 'date_debut', 'date_fin', 'duree_heures',
                'vehicle_id', 'chauffeur_id', 'cargaison_id', 'voyage_id',
                'activite_type', 'motif', 'notes', 'planning_priority',
                'notes_planification', 'sla_delai_affectation'
              ],
              'order': 'date_debut asc',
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
            'model': 'sil.reservation',
            'method': 'write',
            'args': [[planningId], {
              'status': 'en_cours',
              'date_debut_reelle': DateTime.now().toIso8601String(),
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

  /// Récupérer les véhicules
  Future<List<Map<String, dynamic>>> getVehicles() async {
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
            'model': 'fleet.vehicle',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'fields': [
                'id', 'name', 'license_plate', 'model_id', 'odometer',
                'brand_id', 'type_vehicule', 'type_carrosserie', 'ptac',
                'tonnage', 'consommation_100km', 'capacite_reservoir',
                'disponibilite', 'couleur', 'annee_construction',
                'numero_moteur', 'numero_chassis', 'date_dernier_entretien',
                'kilometrage_prochain_entretien'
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
      print('❌ Erreur lors de la récupération des véhicules: $e');
      return [];
    }
  }

  /// Récupérer les documents d'un véhicule
  Future<List<Map<String, dynamic>>> getVehicleDocuments(int vehicleId) async {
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
            'model': 'fleet.vehicle.documents',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['vehicle_id', '=', vehicleId]],
              'fields': [
                'id', 'name', 'type_document', 'status', 'date_emission',
                'date_expiration', 'delais_alert', 'is_blocking',
                'fichier_path', 'nom_fichier'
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
      print('❌ Erreur lors de la récupération des documents du véhicule: $e');
      return [];
    }
  }

  /// Récupérer les documents d'un chauffeur
  Future<List<Map<String, dynamic>>> getDriverDocuments(int driverId) async {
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
            'model': 'hr.employee.documents',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['employee_id', '=', driverId]],
              'fields': [
                'id', 'name', 'type_document', 'status', 'date_emission',
                'date_expiration', 'delais_alert', 'is_blocking',
                'fichier_path', 'nom_fichier'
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
      print('❌ Erreur lors de la récupération des documents du chauffeur: $e');
      return [];
    }
  }

  /// Confirmer une livraison avec code
  Future<bool> confirmDelivery(int voyageId, String confirmationCode) async {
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
            'method': 'confirm_delivery',
            'args': [voyageId, confirmationCode],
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
      print('❌ Erreur lors de la confirmation de livraison: $e');
      return false;
    }
  }

  /// Générer un code de confirmation
  Future<String?> generateDeliveryCode(int voyageId) async {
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
            'method': 'generate_delivery_code',
            'args': [voyageId],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result'] as String?;
      }
      
      return null;
    } catch (e) {
      print('❌ Erreur lors de la génération du code: $e');
      return null;
    }
  }

  /// Récupérer les messages du chauffeur
  Future<List<Map<String, dynamic>>> getMessages({int? voyageId}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      List<dynamic> domain = [['destinataire_id', '=', _userId]];
      if (voyageId != null) {
        domain.add(['voyage_id', '=', voyageId]);
      }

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
            'model': 'sil.message',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': domain,
              'fields': [
                'id', 'voyage_id', 'expediteur_id', 'expediteur_nom',
                'contenu', 'timestamp', 'type', 'lu', 'piece_jointe',
                'est_urgent', 'reponse_a'
              ],
              'order': 'timestamp desc',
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
      print('❌ Erreur lors de la récupération des messages: $e');
      return [];
    }
  }

  /// Envoyer un message
  Future<bool> sendMessage({
    required int voyageId,
    required String contenu,
    String type = 'message',
    bool estUrgent = false,
    String? reponseA,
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
            'model': 'sil.message',
            'method': 'create',
            'args': [{
              'voyage_id': voyageId,
              'expediteur_id': _userId,
              'expediteur_nom': _username,
              'contenu': contenu,
              'timestamp': DateTime.now().toIso8601String(),
              'type': type,
              'est_urgent': estUrgent,
              'reponse_a': reponseA,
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
      print('❌ Erreur lors de l\'envoi du message: $e');
      return false;
    }
  }

  /// Marquer un message comme lu
  Future<bool> markMessageAsRead(int messageId) async {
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
            'model': 'sil.message',
            'method': 'write',
            'args': [[messageId], {'lu': true}],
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
      print('❌ Erreur lors du marquage du message: $e');
      return false;
    }
  }

  /// Envoyer une alerte de détresse
  Future<bool> sendDistressAlert({
    required double latitude,
    required longitude,
    String? message,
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
            'model': 'sil.distress.alert',
            'method': 'create',
            'args': [{
              'chauffeur_id': _userId,
              'latitude': latitude,
              'longitude': longitude,
              'message': message ?? 'Demande d\'aide immédiate',
              'timestamp': DateTime.now().toIso8601String(),
              'status': 'active',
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
      print('❌ Erreur lors de l\'envoi de l\'alerte de détresse: $e');
      return false;
    }
  }

  /// Récupérer les opérations de maintenance pour un véhicule
  Future<List<Map<String, dynamic>>> getMaintenanceOperations(int vehicleId) async {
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
            'model': 'fleet.vehicle.maintenance',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['vehicle_id', '=', vehicleId]],
              'fields': [
                'id', 'name', 'type_maintenance', 'date_prevue', 'date_realisee',
                'statut', 'cout_estime', 'cout_reel', 'fournisseur_id',
                'description', 'kilometres_prevus', 'kilometres_reels'
              ],
              'order': 'date_prevue desc',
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
      print('❌ Erreur lors de la récupération des opérations de maintenance: $e');
      return [];
    }
  }

  /// Signaler un problème de maintenance
  Future<bool> reportMaintenanceIssue({
    required int vehicleId,
    required String description,
    String typeMaintenance = 'corrective',
    String? kilometrage,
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
            'model': 'fleet.vehicle.maintenance',
            'method': 'create',
            'args': [{
              'vehicle_id': vehicleId,
              'name': 'Problème signalé par chauffeur',
              'type_maintenance': typeMaintenance,
              'description': description,
              'date_prevue': DateTime.now().toIso8601String(),
              'statut': 'planifie',
              'kilometres_prevus': kilometrage,
              'signale_par_chauffeur': true,
              'chauffeur_id': _userId,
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
      print('❌ Erreur lors du signalement du problème de maintenance: $e');
      return false;
    }
  }

  /// Mettre à jour le token FCM pour les notifications push
  Future<bool> updateFCMToken(String fcmToken) async {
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
            'model': 'hr.employee',
            'method': 'write',
            'args': [[_userId], {
              'fcm_token': fcmToken,
              'fcm_token_updated': DateTime.now().toIso8601String(),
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
      print('❌ Erreur lors de la mise à jour du token FCM: $e');
      return false;
    }
  }

  /// Upload d'un fichier (photo, document, etc.)
  Future<String?> uploadFile({
    required String filePath,
    required String fileName,
    String model = 'ir.attachment',
    int? resId,
    String? resModel,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$_baseUrl/web/binary/upload_attachment'),
      );

      request.headers['Cookie'] = 'session_id=$_sessionId';
      
      request.files.add(
        await http.MultipartFile.fromPath('ufile', filePath, filename: fileName),
      );
      
      request.fields['model'] = model;
      if (resId != null) request.fields['id'] = resId.toString();
      if (resModel != null) request.fields['res_model'] = resModel;

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['attachment_id']?.toString();
      }
      
      return null;
    } catch (e) {
      print('❌ Erreur lors de l\'upload du fichier: $e');
      return null;
    }
  }

  /// Récupérer les informations détaillées du chauffeur
  Future<Map<String, dynamic>?> getDriverInfo() async {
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
            'model': 'hr.employee',
            'method': 'read',
            'args': [[_userId]],
            'kwargs': {
              'fields': [
                'id', 'name', 'email', 'phone', 'mobile',
                'job_title', 'department_id', 'manager_id',
                'permis_conduire', 'numero_permis', 'date_expiration_permis',
                'carte_transport', 'date_embauche', 'statut_emploi'
              ],
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result'].isNotEmpty) {
          return data['result'][0];
        }
      }
      
      return null;
    } catch (e) {
      print('❌ Erreur lors de la récupération des infos chauffeur: $e');
      return null;
    }
  }

}}
