import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tms_mobile/models/voyage.dart'
    hide Chargement, Dechargement, Vehicle;
import '../models/depense.dart';
import '../models/incident.dart';
import '../database/database.dart';
import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import '../models/media_file.dart';
import '../models/reservation.dart';
import '../models/chargement.dart';
import '../models/dechargement.dart';
import '../models/vehicle_document.dart';
import '../models/vehicle.dart';
import 'sync_service.dart';

class OdooService {
  static const Duration _httpTimeout = Duration(seconds: 20);

  String _formatOdooJsonRpcError(dynamic error) {
    try {
      if (error is Map) {
        final message = error['message']?.toString();
        final data = error['data'];
        final name = (data is Map) ? data['name']?.toString() : null;
        // `debug` can be huge; keep it short for UI
        final debug = (data is Map) ? data['debug']?.toString() : null;
        final shortDebug = (debug != null && debug.isNotEmpty)
            ? debug.split('\n').take(3).join('\n')
            : null;
        final parts = <String>[
          if (name != null && name.isNotEmpty) name,
          if (message != null && message.isNotEmpty) message,
          if (shortDebug != null && shortDebug.isNotEmpty) shortDebug,
        ];
        if (parts.isNotEmpty) return parts.join(' • ');
      }
      return error.toString();
    } catch (_) {
      return error.toString();
    }
  }
  // Fonction utilitaire pour formater les dates au format Odoo (sans microsecondes)
  // Utilise le même format que createChargement et createDechargement
  static String formatOdooDate(DateTime dt) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dt);
  }

  DateTime? _parseOdooDateTime(dynamic value) {
    if (value == null || value == false) return null;
    if (value is DateTime) return value;
    if (value is String) {
      final s = value.trim();
      if (s.isEmpty) return null;
      // Odoo renvoie souvent "YYYY-MM-DD HH:MM:SS" (sans timezone)
      final isoLike = s.contains('T') ? s : s.replaceFirst(' ', 'T');
      return DateTime.tryParse(isoLike);
    }
    return null;
  }

  int? _m2oId(dynamic value) {
    if (value == null || value == false) return null;
    if (value is int) return value;
    if (value is List && value.isNotEmpty) {
      final first = value.first;
      if (first is int) return first;
    }
    return null;
  }

  List<int> _m2mIds(dynamic value) {
    if (value == null || value == false) return const [];
    if (value is List) {
      return value.whereType<int>().toList();
    }
    return const [];
  }

  ReservationsCompanion _reservationCompanionFromOdoo(Map<String, dynamic> rec) {
    final serverId = rec['id'] as int?;
    final name = (rec['name'] ?? '').toString();
    final status = (rec['status'] ?? '').toString();

    final writeDate = _parseOdooDateTime(rec['write_date']);
    final dateDebut = _parseOdooDateTime(rec['date_debut']);
    final dateFin = _parseOdooDateTime(rec['date_fin']);
    final dureeHeures = (dateDebut != null && dateFin != null)
        ? dateFin.difference(dateDebut).inMinutes / 60.0
        : null;

    final vehicleId = _m2oId(rec['vehicle_id']);
    final voyageId = _m2oId(rec['voyage_id']);
    final chauffeurId = _m2oId(rec['chauffeur_id']);
    final cargaisonId = _m2oId(rec['cargaison_id']);

    final convoyeurIds = _m2mIds(rec['convoyeur_ids']);
    final agenceDepartIds = _m2mIds(rec['agence_depart_ids']);
    final agenceArriveeIds = _m2mIds(rec['agence_arrivee_ids']);
    final contactDepartIds = _m2mIds(rec['contact_depart_ids']);
    final contactArriveeIds = _m2mIds(rec['contact_arrivee_ids']);

    return ReservationsCompanion(
      id: const Value.absent(),
      serverId: Value(serverId),
      name: Value(name),
      status: Value(status),
      writeDate: Value(writeDate),
      dateDebut: Value(dateDebut),
      dateFin: Value(dateFin),
      dureeHeures: Value(dureeHeures),
      vehicleId: Value(vehicleId),
      voyageId: Value(voyageId),
      chauffeurId: Value(chauffeurId),
      cargaisonId: Value(cargaisonId),
      convoyeurIds: Value(jsonEncode(convoyeurIds)),
      agenceDepartIds: Value(jsonEncode(agenceDepartIds)),
      agenceArriveeIds: Value(jsonEncode(agenceArriveeIds)),
      contactDepartIds: Value(jsonEncode(contactDepartIds)),
      contactArriveeIds: Value(jsonEncode(contactArriveeIds)),
      // Champs optionnels non garantis côté Odoo: laisser null
      // planningPriority / activiteType / motif / notesPlanification / notes
      active: const Value(true),
      synchronise: const Value(true),
    );
  }

  // Configuration dynamique lue depuis SharedPreferences
  String? _server; // ex: '162.19.169.28'
  int? _port; // ex: 12169
  String? _dbName; // ex: 'SIL_TMS'

  String? _sessionId;
  int? _userId;
  int? _partnerId; // conserver le partner_id de l'utilisateur
  String? _username;
  String? _fullName;

  // Protection contre les boucles infinies de reconnexion
  bool _isReconnecting = false;
  DateTime? _lastReconnectAttempt;
  static const Duration _reconnectCooldown = Duration(seconds: 5);

  // Base de données locale pour persister les sessions
  // Utiliser l'instance singleton de SyncService pour éviter les instances multiples
  AppDatabase get _database => SyncService().database;
  // Singleton pattern
  static final OdooService _instance = OdooService._internal();
  factory OdooService() => _instance;
  OdooService._internal();

  // Getters
  String? get sessionId => _sessionId;
  int? get userId => _userId;
  String? get username => _username;
  String? get fullName => _fullName;
  int? get partnerId => _partnerId;
  bool get isAuthenticated => _sessionId != null && _userId != null;
  // (Getters moved above for clarity)

  // URL de base construite à partir de la configuration
  // NOTE: defaults kept for development but real values must come from prefs
  String get baseUrl =>
      'http://${_server ?? '162.19.169.28'}:${_port ?? 12169}';
  // Standard default DB name used in this project
  String get database => _dbName ?? 'SIL_TMS';

  // Compatibilité : certains appels utilisent encore `_baseUrl`
  String get _baseUrl => baseUrl;

  /// Charger les paramètres de connexion sauvegardés
  Future<Map<String, dynamic>?> loadConnectionSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final server = prefs.getString('odoo_server');
      final port = prefs.getInt('odoo_port');
      final database = prefs.getString('odoo_database');
      final username = prefs.getString('odoo_username');
      final authMethod = prefs.getString('odoo_auth_method');
      // It's okay if some fields are missing; return what's available
      if (server != null ||
          port != null ||
          database != null ||
          username != null) {
        print(
          'Server: $server, Port: $port, Database: $database, Username: $username, Auth Method: ${authMethod ?? 'json_rpc'}',
        );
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

  /// Cache local des noms d'agences
  final Map<int, String> _agenceNameCache = {};


  /// Créer un enregistrement de chargement minimal dans Odoo
  /// Retourne l'ID créé dans Odoo, ou null en cas d'échec
  Future<int?> createChargement({
    required int voyageId,
    required String produit,
    required double quantite,
    required String unite,
    required DateTime date,
    String? lieu,
    String? notes,
    int? odometre,
    int? agenceId,
    int? familleProduitId,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    if (odometre == null) {
      print('[createChargement] ❌ Erreur : odometre_depart est requis mais non fourni');
      throw Exception('odometre_depart est requis pour créer un chargement');
    }

    try {
      print(
        '[createChargement] voyage=$voyageId produit="$produit" q=$quantite u=$unite date=$date lieu="$lieu" odo=$odometre',
      );
      /*final String notesToSend = unite.isNotEmpty ? unite : (notes ?? '');*/
      final Map<String, dynamic> vals = {
        // Requis (confirmés par fields_get)
        // 'name' est readonly et généré automatiquement, ne pas l'envoyer
        'agence_id': agenceId,
        'date_chargement': DateFormat('yyyy-MM-dd HH:mm:ss').format(date),
        'odometre_depart': odometre,
        // Relations usuelles
        'voyage_id': voyageId,
        'unite_mesure': unite, // ✅ ICI

        // Si familleProduitId est fourni, l'utiliser
        if (familleProduitId != null) 'famille_produit_id': familleProduitId,
        // Stocker le nom du produit dans instructions_particulieres
        if (familleProduitId == null && produit.isNotEmpty) 'instructions_particulieres': produit,
        // Stocker le lieu dans zone_chargement
        if (lieu != null && lieu.isNotEmpty) 'zone_chargement': lieu,

      }..removeWhere((k, v) => v == null || v == false);

      // Compléter depuis la DB locale (agence / cargaison)
      try {
        final vRow = await _database.getVoyageById(voyageId);
        if (vRow != null) {
          vals.putIfAbsent('agence_id', () => vRow.agenceDepartId);
          vals['cargaison_id'] = vRow.cargaisonId;
        }
      } catch (e) {
        print('[createChargement][DB lookup] $e');
      }

      // Filtrer les champs envoyés en ne conservant que ceux supportés par le modèle Odoo
      try {
        final modelFields = await _getModelFields('sil.chargement');
        if (modelFields.isNotEmpty) {
          final toRemove = <String>[];
          vals.forEach((k, v) {
            if (!modelFields.contains(k)) toRemove.add(k);
          });
          for (final k in toRemove) {
            vals.remove(k);
            print('[createChargement] Removed unsupported field for sil.chargement: $k');
          }
        }
      } catch (e) {
        // Ne pas échouer la création locale si fields_get échoue
        print('[createChargement] Warning while filtering fields: $e');
      }

      // Essai: multi-create puis single-create
      for (int attempt = 1; attempt <= 2; attempt++) {
        final args = attempt == 1
            ? [
                [vals],
              ]
            : [vals];
        final payload = {
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.chargement',
            'method': 'create',
            'args': args,
            'kwargs': {},
          },
          'id': 1,
        };
        final resp = await http.post(
          Uri.parse('$_baseUrl/web/dataset/call_kw'),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'session_id=$_sessionId',
          },
          body: jsonEncode(payload),
        );
        print(
          '[createChargement][$attempt] HTTP ${resp.statusCode}: ${resp.body}',
        );
          if (resp.statusCode == 200) {
          final data = jsonDecode(resp.body);
          if (data['result'] != null) {
            // Odoo retourne l'ID de l'enregistrement créé
            final createdId = data['result'] is int
                ? data['result'] as int
                : (data['result'] is List && data['result'].isNotEmpty)
                ? data['result'][0] as int
                : null;
            if (createdId != null) {
              print(
                '[createChargement] ✅ Créé avec succès, ID Odoo: $createdId',
              );
              return createdId;
            }
            return null;
          }
          if (data['error'] != null) {
            final err = data['error'];
            final msg = err['message'];
            final dbg = (err['data'] != null && err['data']['debug'] != null)
                ? err['data']['debug']
                : '';
            print('[createChargement][$attempt][ERROR] $msg');
            if (dbg.isNotEmpty) print('[createChargement][DEBUG]\n$dbg');
            // Aide au diagnostic: logger les champs disponibles du modèle
            await _logModelFields('sil.chargement');
            // Si échec au 1er essai, on retente avec autre forme des args
            continue;
          }
        }
      }
      return null;
    } catch (e) {
      print('[createChargement] ❌ $e');
      return null;
    }
  }

  /// Créer un enregistrement de déchargement minimal dans Odoo
  /// Retourne l'ID créé dans Odoo, ou null en cas d'échec
  Future<int?> createDechargement({
    required int voyageId,
    required String produit,
    required DateTime date,
    String? lieu,
    String? unite,
    String? notes,
    int? odometre,
    int? agenceId,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      print(
        '[createDechargement] voyage=$voyageId produit="$produit" date=$date odo=$odometre',
      );
      final Map<String, dynamic> vals = {
        // Requis d'après le modèle serveur
        // 'name' est readonly et généré automatiquement, ne pas l'envoyer
        'agence_id': agenceId,
        'date_dechargement': DateFormat('yyyy-MM-dd HH:mm:ss').format(date),
        'odometre_arrivee': odometre,
        // Relations usuelles
        'voyage_id': voyageId,
        'unite_mesure': unite, // ✅ ICI
        // Stocker le nom du produit dans instructions_particulieres
        if (produit.isNotEmpty) 'instructions_particulieres': produit,
        // Stocker le lieu dans zone_dechargement
        if (lieu != null && lieu.isNotEmpty) 'zone_dechargement': lieu,
        // Unité et notes optionnelles
        if (unite != null && unite.isNotEmpty) 'unite_mesure': unite,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      }..removeWhere((k, v) => v == null || v == false);

      // Compléter depuis la DB locale (agence / cargaison)
      try {
        final vRow = await _database.getVoyageById(voyageId);
        if (vRow != null) {
          // Fallback agence : arrivée sinon départ
          if (!vals.containsKey('agence_id') || vals['agence_id'] == null) {
            final int? arriveeId = vRow.agenceArriveeId;
            final int? departId = vRow.agenceDepartId;

            vals['agence_id'] = arriveeId ?? departId;
          }

          vals['cargaison_id'] = vRow.cargaisonId;
        }
      } catch (e) {
        print('[createDechargement][DB lookup] $e');
      }

      // Filtrer les champs envoyés en ne conservant que ceux supportés par le modèle Odoo
      try {
        final modelFields = await _getModelFields('sil.dechargement');
        if (modelFields.isNotEmpty) {
          final toRemove = <String>[];
          vals.forEach((k, v) {
            if (!modelFields.contains(k)) toRemove.add(k);
          });
          for (final k in toRemove) {
            vals.remove(k);
            print('[createDechargement] Removed unsupported field for sil.dechargement: $k');
          }
        }
      } catch (e) {
        print('[createDechargement] Warning while filtering fields: $e');
      }


      for (int attempt = 1; attempt <= 2; attempt++) {
        final args = attempt == 1
            ? [
                [vals],
              ]
            : [vals];
        final payload = {
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.dechargement',
            'method': 'create',
            'args': args,
            'kwargs': {},
          },
          'id': 1,
        };
        final resp = await http.post(
          Uri.parse('$_baseUrl/web/dataset/call_kw'),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'session_id=$_sessionId',
          },
          body: jsonEncode(payload),
        );
        print(
          '[createDechargement][$attempt] HTTP ${resp.statusCode}: ${resp.body}',
        );
        if (resp.statusCode == 200) {
          final data = jsonDecode(resp.body);
          if (data['result'] != null) {
            // Odoo retourne l'ID de l'enregistrement créé
            final createdId = data['result'] is int
                ? data['result'] as int
                : (data['result'] is List && data['result'].isNotEmpty)
                ? data['result'][0] as int
                : null;
            if (createdId != null) {
              print(
                '[createDechargement] ✅ Créé avec succès, ID Odoo: $createdId',
              );
              return createdId;
            }
            return null;
          }
          if (data['error'] != null) {
            final err = data['error'];
            final msg = err['message'];
            final dbg = (err['data'] != null && err['data']['debug'] != null)
                ? err['data']['debug']
                : '';
            print('[createDechargement][$attempt][ERROR] $msg');
            if (dbg.isNotEmpty) print('[createDechargement][DEBUG]\n$dbg');
            // Aide au diagnostic
            await _logModelFields('sil.dechargement');
            continue;
          }
        }
      }
      return null;
    } catch (e) {
      print('[createDechargement] ❌ $e');
      return null;
    }
  }

  /// Logger les champs disponibles d'un modèle Odoo pour diagnostiquer les erreurs de mapping
  Future<void> _logModelFields(String model) async {
    try {
      final payload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': model,
          'method': 'fields_get',
          'args': [],
          'kwargs': {
            'attributes': ['string', 'type', 'required'],
          },
        },
        'id': 99,
      };
      final resp = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode(payload),
      );
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data['result'] != null) {
          final result = Map<String, dynamic>.from(data['result']);
          final fields = result.keys.toList();
          final requiredFields = result.entries
              .where((e) => (e.value is Map) && (e.value['required'] == true))
              .map((e) => e.key)
              .toList();
          print(
            '[fields_get:$model] ${fields.length} champs: ${fields.take(30).join(', ')}${fields.length > 30 ? ' …' : ''}',
          );
          if (requiredFields.isNotEmpty) {
            print('[fields_get:$model][required] ${requiredFields.join(', ')}');
          }
        } else {
          print('[fields_get:$model] réponse sans result: ${resp.body}');
        }
      } else {
        print('[fields_get:$model] HTTP ${resp.statusCode}: ${resp.body}');
      }
    } catch (e) {
      print('[fields_get:$model][ERROR] $e');
    }
  }

  /// Retourne l'ensemble des noms de champs disponibles pour un modèle Odoo
  Future<Set<String>> _getModelFields(String model) async {
    try {
      final payload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': model,
          'method': 'fields_get',
          'args': [],
          'kwargs': {
            'attributes': ['string', 'type', 'required'],
          },
        },
        'id': 100,
      };
      final resp = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode(payload),
      );
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data['result'] != null && data['result'] is Map) {
          final result = Map<String, dynamic>.from(data['result']);
          return result.keys.toSet();
        }
      }
    } catch (e) {
      print('[fields_get:$model][ERROR] $e');
    }
    return <String>{};
  }

  /// Vérifie si l'utilisateur courant a le droit de créer un enregistrement pour le modèle donné
  Future<bool> _hasCreateAccess(String model) async {
    try {
      final payload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': model,
          'method': 'check_access_rights',
          'args': ['create'],
          'kwargs': {'raise_exception': false},
        },
        'id': 101,
      };
      final resp = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode(payload),
      );
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data['result'] != null) return data['result'] == true;
      }
    } catch (e) {
      print('[check_access:$model][ERROR] $e');
    }
    return false;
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
        print(
          '⚙️ Configuration chargée: $_server:$_port/$_dbName for user $_username',
        );
      }
    } catch (e) {
      print('❌ Erreur lors du chargement de la configuration: $e');
    }
  }

  /// Restaurer la session
  Future<void> restoreSession() async {
    try {
      print('🔄 [restoreSession] Début de la restauration de session...');
      print(
        '🔄 [restoreSession] État actuel: sessionId=${_sessionId != null ? "présent" : "absent"}, userId=${_userId != null ? "présent" : "absent"}',
      );

      // S'assurer que la configuration est chargée d'abord
      await configureFromPrefs();
      print(
        '🔄 [restoreSession] Configuration chargée: $_server:$_port/$_dbName',
      );

      // D'abord essayer depuis la base de données locale (avec timeout)
      OdooSessionData? dbSession;
      try {
        dbSession = await _database.getActiveSession().timeout(
          Duration(seconds: 3),
          onTimeout: () {
            print(
              '⚠️ [restoreSession] Timeout lors de la récupération de la session depuis la DB',
            );
            return null;
          },
        );
      } catch (e) {
        print(
          '⚠️ [restoreSession] Erreur lors de la récupération de la session depuis la DB: $e',
        );
        dbSession = null;
      }

      if (dbSession != null) {
        _sessionId = dbSession.sessionId;
        _userId = dbSession.userId;
        _username = dbSession.username;
        _fullName = dbSession.fullName;
        _server = dbSession.server;
        _port = dbSession.port;
        _dbName = dbSession.database;
        _partnerId = dbSession.partnerId;

        print('✅ [restoreSession] Session restaurée depuis la DB:');
        print('  Session ID: $_sessionId');
        print('  User ID: $_userId');
        print('  Username: $_username');
        print('  Server: $_server:$_port');
        print('  Database: $_dbName');

        // Mettre à jour le lastUsedAt
        await _database.updateSessionLastUsed(dbSession.id);
        return;
      }

      // Fallback: essayer depuis SharedPreferences (pour compatibilité)
      final prefs = await SharedPreferences.getInstance();
      _sessionId = prefs.getString('odoo_session_id');
      _userId = prefs.getInt('odoo_user_id');
      _username = prefs.getString('odoo_username');
      _fullName = prefs.getString('odoo_fullname');

      // Charger aussi la configuration depuis SharedPreferences si pas encore chargée
      if (_server == null || _port == null || _dbName == null) {
        _server = prefs.getString('odoo_server');
        _port = prefs.getInt('odoo_port');
        _dbName = prefs.getString('odoo_database');
      }

      if (_sessionId != null || _userId != null) {
        print('✅ [restoreSession] Session restaurée depuis SharedPreferences:');
        print('  Session ID: $_sessionId');
        print('  User ID: $_userId');
        print('  Username: $_username');
        print('  Server: $_server:$_port');
        print('  Database: $_dbName');

        if (_sessionId == null || _userId == null) {
          print(
            '⚠️ [restoreSession] Session ou userId manquant, effacement...',
          );
          await _clearSession();
        } else {
          // Migrer vers la DB si on a une session valide
          await _saveSessionToDb();
        }
      } else {
        print(
          '⚠️ [restoreSession] Aucune session trouvée dans la DB ni SharedPreferences',
        );
      }
    } catch (e) {
      print(
        '❌ [restoreSession] Erreur lors de la restauration de la session: $e',
      );
      print('Stack trace: ${StackTrace.current}');
    }
  }

  /// Sauvegarder la session
  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    print('💾 [saveSession] Sauvegarde de la session:');
    print('  Session ID: $_sessionId');
    print('  User ID: $_userId');
    print('  Username: $_username');
    if (_sessionId != null && _userId != null) {
      await prefs.setString('odoo_session_id', _sessionId!);
      await prefs.setInt('odoo_user_id', _userId!);
      await prefs.setString('odoo_username', _username ?? '');
      if (_fullName != null) await prefs.setString('odoo_fullname', _fullName!);

      // Sauvegarder aussi dans la base de données locale
      await _saveSessionToDb();
    } else {
      print('⚠️ [saveSession] Session ou userId manquant, effacement...');
      await _clearSession();
    }
  }

  /// Sauvegarder la session dans la base de données locale
  Future<void> _saveSessionToDb() async {
    if (_sessionId == null ||
        _userId == null ||
        _server == null ||
        _port == null ||
        _dbName == null) {
      print(
        '⚠️ [saveSessionToDb] Informations incomplètes, sauvegarde DB ignorée',
      );
      return;
    }

    try {
      final sessionCompanion = OdooSessionsCompanion(
        sessionId: Value(_sessionId!),
        userId: Value(_userId!),
        username: Value(_username ?? ''),
        fullName: Value(_fullName),
        server: Value(_server!),
        port: Value(_port!),
        database: Value(_dbName!),
        partnerId: Value(_partnerId),
        createdAt: Value(DateTime.now()),
        lastUsedAt: Value(DateTime.now()),
        isActive: const Value(true),
      );

      await _database.saveOdooSession(sessionCompanion);
      print('✅ [saveSessionToDb] Session sauvegardée dans la DB');
    } catch (e) {
      print('❌ [saveSessionToDb] Erreur: $e');
    }
  }

  /// Set connection in memory and optionally persist
  Future<void> setConnection({
    required String server,
    required int port,
    required String database,
    String? username,
    bool persist = true,
  }) async {
    _server = server;
    _port = port;
    _dbName = database;
    if (username != null) _username = username;
    if (persist) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('odoo_server', server);
      await prefs.setInt('odoo_port', port);
      await prefs.setString('odoo_database', database);
      if (username != null) await prefs.setString('odoo_username', username);
    }
  }

  /// Effacer la session
  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('odoo_session_id');
    await prefs.remove('odoo_user_id');
    // Ne pas supprimer 'odoo_username' ici: il fait partie des réglages de connexion
    // et doit survivre à l'expiration/fermeture de session. Utiliser clearAllCredentials
    // avec clearConnection=true pour effacer aussi le username si nécessaire.
    await prefs.remove('odoo_fullname');

    // Désactiver toutes les sessions dans la DB
    await _database.deactivateAllSessions();

    _sessionId = null;
    _userId = null;
    _username = null;
  }

  /// Public: clear all stored credentials (session) and optionally connection settings
  Future<void> clearAllCredentials({bool clearConnection = false}) async {
    // Clear session-related values
    await _clearSession();

    if (clearConnection) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('odoo_server');
      await prefs.remove('odoo_port');
      await prefs.remove('odoo_database');
      await prefs.remove('odoo_username');
      await prefs.remove('odoo_password');
      await prefs.remove('odoo_auth_method');
      _server = null;
      _port = null;
      _dbName = null;
      _username = null;
    }

    print('🧹 Credentials cleared (clearConnection=$clearConnection)');
  }

  /// Authentification
  Future<bool> authenticate(String username, String password) async {
    try {
      // Efface toute ancienne session avant d'authentifier
      await _clearSession();
      // Charger depuis les prefs uniquement si on n'a pas déjà une config en mémoire
      if (_server == null || _port == null || _dbName == null) {
        await configureFromPrefs();
      }
      // Si configureFromPrefs n'a pas peuplé _username (ex: première auth), utiliser le paramètre
      if (_username == null || _username!.isEmpty) {
        _username = username;
      }
      final response = await http
          .post(
        Uri.parse('$_baseUrl/web/session/authenticate'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Connection': 'close',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {'db': database, 'login': username, 'password': password},
          'id': 1,
        }),
      )
          .timeout(_httpTimeout);

      if (response.statusCode == 200) {
        print('🔐 [authenticate] Réponse authentification: ${response.body}');
        final data = jsonDecode(response.body);
        if (data is Map && data['error'] != null) {
          final msg = _formatOdooJsonRpcError(data['error']);
          throw Exception('Erreur Odoo: $msg');
        }
        if (data['result'] != null && data['result']['uid'] != null) {
          // Try to extract session_id from cookie header if present
          final cookie = response.headers['set-cookie'];
          print('🍪 [authenticate] Cookie header: $cookie');
          if (cookie != null) {
            try {
              _sessionId = cookie.split(';')[0].split('=')[1];
              print(
                '✅ [authenticate] Session ID extrait du cookie: $_sessionId',
              );
            } catch (e) {
              print(
                '⚠️ [authenticate] Erreur extraction session_id du cookie: $e',
              );
              // Essayer d'extraire différemment
              final cookieParts = cookie.split('session_id=');
              if (cookieParts.length > 1) {
                _sessionId = cookieParts[1].split(';')[0].trim();
                print(
                  '✅ [authenticate] Session ID extrait (méthode alternative): $_sessionId',
                );
              }
            }
          } else {
            print('⚠️ [authenticate] Aucun cookie dans la réponse');
            // Essayer de récupérer depuis les headers
            final allCookies =
                response.headers['set-cookie'] ?? response.headers['cookie'];
            if (allCookies != null) {
              print('🍪 [authenticate] Autres cookies: $allCookies');
            }
          }

          _userId = data['result']['uid'];
          _username = username;

          // S'assurer que la configuration est chargée avant de sauvegarder
          if (_server == null || _port == null || _dbName == null) {
            await configureFromPrefs();
            print(
              '⚙️ [authenticate] Configuration rechargée: $_server:$_port/$_dbName',
            );
          }

          // fetch and cache full name
          await _fetchAndCacheFullName();
          // récupérer et stocker le partner_id (non bloquant)
          try {
            _partnerId = await getUserPartnerId();
          } catch (e) {
            print(
              '⚠️ [authenticate] Impossible de récupérer le partner_id: $e',
            );
          }

          print('✅ [authenticate] Authentification réussie:');
          print('  Session ID: $_sessionId');
          print('  User ID: $_userId');
          print('  Username: $_username');
          print('  Server: $_server:$_port');
          print('  Database: $_dbName');

          // Sauvegarder la session
          if (_sessionId != null && _userId != null) {
            await _saveSession();
            print('✅ [authenticate] Session sauvegardée');
          } else {
            print(
              '❌ [authenticate] Impossible de sauvegarder: sessionId ou userId manquant',
            );
            print('  _sessionId: $_sessionId');
            print('  _userId: $_userId');
            print('  Cookie header: ${response.headers['set-cookie']}');
            // Si le sessionId n'a pas été extrait, la session n'est pas valide
            return false;
          }

          return _sessionId != null && _userId != null;
        }
        print(
          '❌ [authenticate] Authentification échouée: ${data['error'] ?? 'Pas de résultat'}',
        );
      }
      print(
        '❌ [authenticate] Authentification échouée: Status ${response.statusCode}',
      );
      return false;
    } catch (e) {
      print('❌ [authenticate] Erreur lors de l\'authentification: $e');
      return false;
    }
  }

  /// Récupérer et mettre en cache le nom complet de l'utilisateur courant
  Future<void> _fetchAndCacheFullName() async {
    if (_userId == null || _sessionId == null) return;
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
            'model': 'res.users',
            'method': 'read',
            'args': [
              [_userId],
              ['name'],
            ],
            'kwargs': {},
          },
          'id': 1,
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null &&
            data['result'] is List &&
            data['result'].isNotEmpty) {
          final name = data['result'][0]['name']?.toString();
          if (name != null && name.isNotEmpty) {
            _fullName = name;
            await _saveSession();
          }
        }
      }
    } catch (e) {
      // non-fatal
      print('⚠️ [fullName] Impossible de récupérer le nom complet: $e');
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

  /// Vérifier la session et reconnecter automatiquement si expirée
  Future<bool> checkSession({bool autoReconnect = true}) async {
    if (_sessionId == null) {
      // Si pas de session, essayer de restaurer depuis le stockage
      await restoreSession();
      if (_sessionId == null) {
        print('⚠️ [checkSession] Aucune session à vérifier');
        return false;
      }
    }

    // Si une reconnexion est déjà en cours, attendre qu'elle se termine
    if (_isReconnecting) {
      print('⏳ [checkSession] Reconnexion en cours, attente...');
      int attempts = 0;
      while (_isReconnecting && attempts < 30) {
        await Future.delayed(Duration(milliseconds: 100));
        attempts++;
      }
      if (_isReconnecting) {
        print('⚠️ [checkSession] Timeout attente reconnexion');
        // Si la reconnexion prend trop de temps, considérer que la session locale est valide
        return _sessionId != null && _userId != null;
      }
    }

    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/web/session/get_session_info'),
            headers: {'Cookie': 'session_id=$_sessionId'},
          )
          .timeout(Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result']['uid'] != null) {
          // refresh local user id if provided
          final uid = data['result']['uid'] as int?;
          if (uid != null && uid != _userId) {
            _userId = uid;
            await _saveSession();
          }
          print('✅ [checkSession] Session valide');
          return true;
        }
      }

      // Session invalide ou expirée
      print(
        '⚠️ [checkSession] Session invalide ou expirée (status: ${response.statusCode})',
      );

      // Tentative de reconnexion automatique si activée
      if (autoReconnect) {
        return await _reconnectIfPossible();
      }

      // Si pas de reconnexion, garder la session locale pour accès hors ligne
      return false;
    } catch (e) {
      print('⚠️ [checkSession] Erreur lors de la vérification de session: $e');

      // En cas d'erreur réseau, considérer la session locale comme valide
      // (pour permettre l'accès aux données locales)
      if (e.toString().contains('Connection') ||
          e.toString().contains('timeout')) {
        print('⚠️ [checkSession] Erreur réseau, session locale conservée');
        return _sessionId != null && _userId != null;
      }

      // Tentative de reconnexion automatique si activée
      if (autoReconnect) {
        return await _reconnectIfPossible();
      }

      // Si pas de reconnexion, garder la session locale pour accès hors ligne
      return false;
    }
  }

  /// Tenter de se reconnecter automatiquement si les credentials sont disponibles
  Future<bool> _reconnectIfPossible() async {
    // Protection contre les boucles infinies
    if (_isReconnecting) {
      print('⚠️ [reconnectIfPossible] Reconnexion déjà en cours, attente...');
      // Attendre que la reconnexion en cours se termine
      int attempts = 0;
      while (_isReconnecting && attempts < 30) {
        await Future.delayed(Duration(milliseconds: 100));
        attempts++;
      }
      if (_isReconnecting) {
        print('⚠️ [reconnectIfPossible] Timeout attente reconnexion en cours');
        // Si la reconnexion prend trop de temps, considérer que la session locale est valide
        return _sessionId != null && _userId != null;
      }
      // Vérifier si la reconnexion a réussi
      if (_sessionId != null && _userId != null) {
        print(
          '✅ [reconnectIfPossible] Reconnexion réussie par un autre processus',
        );
        return true;
      }
      return false;
    }

    // Cooldown pour éviter les tentatives trop fréquentes
    if (_lastReconnectAttempt != null) {
      final timeSinceLastAttempt = DateTime.now().difference(
        _lastReconnectAttempt!,
      );
      if (timeSinceLastAttempt < _reconnectCooldown) {
        print(
          '⚠️ [reconnectIfPossible] Trop de tentatives récentes, attente...',
        );
        // Même si on ne peut pas reconnecter maintenant, garder la session locale
        return _sessionId != null && _userId != null;
      }
    }

    try {
      _isReconnecting = true;
      _lastReconnectAttempt = DateTime.now();

      print('🔄 [reconnectIfPossible] Tentative de reconnexion automatique...');

      // Récupérer les credentials sauvegardés
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString('odoo_username');
      final password = prefs.getString('odoo_password');

      if (username == null ||
          password == null ||
          username.isEmpty ||
          password.isEmpty) {
        print('❌ [reconnectIfPossible] Pas de credentials sauvegardés');
        // Ne pas effacer la session si pas de credentials - garder pour accès local
        return _sessionId != null && _userId != null;
      }

      // S'assurer que la configuration est chargée
      await configureFromPrefs();

      // Tenter de se reconnecter
      final success = await authenticate(username, password);

      if (success) {
        print('✅ [reconnectIfPossible] Reconnexion automatique réussie');
        // Attendre un peu avant de permettre une nouvelle vérification
        await Future.delayed(Duration(milliseconds: 500));
        return true;
      } else {
        print('❌ [reconnectIfPossible] Échec de la reconnexion automatique');
        // Ne pas effacer la session si la reconnexion échoue - garder pour accès local
        return _sessionId != null && _userId != null;
      }
    } catch (e) {
      print('❌ [reconnectIfPossible] Erreur lors de la reconnexion: $e');
      // Ne pas effacer la session en cas d'erreur - garder pour accès local
      return _sessionId != null && _userId != null;
    } finally {
      _isReconnecting = false;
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
    final uri = Uri.parse('http://$server:$port/web/session/authenticate');
    try {
      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'Connection': 'close',
            },
            body: jsonEncode({
              'jsonrpc': '2.0',
              'method': 'call',
              'params': {
                'db': database.trim(),
                'login': username.trim(),
                'password': password,
              },
              'id': 1,
            }),
          )
          .timeout(_httpTimeout);

      if (response.statusCode != 200) {
        throw Exception(
          'HTTP ${response.statusCode} sur $uri',
        );
      }

      final data = jsonDecode(response.body);
      if (data is Map && data['error'] != null) {
        final msg = _formatOdooJsonRpcError(data['error']);
        throw Exception('Erreur Odoo: $msg');
      }

      return data is Map &&
          data['result'] != null &&
          data['result']['uid'] != null;
    } on TimeoutException {
      throw Exception('Timeout: impossible de joindre $uri');
    } on http.ClientException catch (e) {
      throw Exception(
        'Connexion interrompue par le serveur ($uri): ${e.message}',
      );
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
      _username = username;
      print(
        "⚙️ Configuration sauvegardée: $_server:$_port/$_dbName for user $_username",
      );
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      throw e;
    }
  }

  /// Récupérer le partner_id de l'utilisateur
  Future<int?> getUserPartnerId() async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      print("Session id $_sessionId");
      print("User id $_userId");
      // Ne pas appeler checkSession() ici pour éviter les boucles infinies
      // La session vient d'être créée par authenticate(), elle est valide
      // await checkSession();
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
            'model': 'res.users',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [
                ['id', '=', _userId],
              ],
              'fields': ['partner_id'],
            },
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result'].isNotEmpty) {
          print("partner id user data ${data['result'][0]['partner_id'][0]}");
          return data['result'][0]['partner_id'][0] as int;
        }
      }
      return null;
    } catch (e) {
      print('❌ Erreur lors de la récupération du partner_id: $e');
      return null;
    }
  }

  /// Récupérer l'email de l'utilisateur courant (res.users puis fallback res.partner)
  Future<String?> getUserEmail() async {
    if (!isAuthenticated || _userId == null) return null;
    try {
      // Lire res.users
      final respUser = await http.post(
        Uri.parse('$_baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'res.users',
            'method': 'read',
            'args': [
              [_userId],
              ['email', 'partner_id'],
            ],
            'kwargs': {},
          },
          'id': 101,
        }),
      );
      if (respUser.statusCode == 200) {
        final data = jsonDecode(respUser.body);
        if (data['result'] != null &&
            data['result'] is List &&
            data['result'].isNotEmpty) {
          final u = data['result'][0];
          final email = (u['email']?.toString() ?? '').trim();
          if (email.isNotEmpty) return email;
          final partner = u['partner_id'];
          final pid = (partner is List && partner.isNotEmpty)
              ? partner[0]
              : null;
          if (pid != null) {
            // Lire res.partner
            final respPartner = await http.post(
              Uri.parse('$_baseUrl/web/dataset/call_kw'),
              headers: {
                'Content-Type': 'application/json',
                'Cookie': 'session_id=$_sessionId',
              },
              body: jsonEncode({
                'jsonrpc': '2.0',
                'method': 'call',
                'params': {
                  'model': 'res.partner',
                  'method': 'read',
                  'args': [
                    [pid],
                    ['email'],
                  ],
                  'kwargs': {},
                },
                'id': 102,
              }),
            );
            if (respPartner.statusCode == 200) {
              final dp = jsonDecode(respPartner.body);
              if (dp['result'] != null &&
                  dp['result'] is List &&
                  dp['result'].isNotEmpty) {
                final p = dp['result'][0];
                final pem = (p['email']?.toString() ?? '').trim();
                if (pem.isNotEmpty) return pem;
              }
            }
          }
        }
      }
      return null;
    } catch (e) {
      print('⚠️ [getUserEmail] $e');
      return null;
    }
  }

  String _formatOdooDate(DateTime dt) =>
      dt.toUtc().toIso8601String().replaceFirst('T', ' ').split('.').first;

  /// Récupérer les voyages (optionnel: uniquement ceux modifiés après [since])
  Future<List<Voyage>> getVoyages({DateTime? since}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      const int maxRetries = 2;
      for (int attempt = 1; attempt <= maxRetries; attempt++) {
        print('[getVoyages] Tentative $attempt/$maxRetries');

        final response = await http
            .post(
          Uri.parse('$baseUrl/web/dataset/call_kw'),
          headers: {
            'Content-Type': 'application/json',
            'Cookie': 'session_id=$_sessionId',
          },
          body: jsonEncode({
            "jsonrpc": "2.0",
            "method": "call",
            "params": {
              "model": "sil.voyage",
              "method": "search_read",
              "args": [],
              "kwargs": {
                "domain": [],
                "fields": [
                  "id",
                  "name",
                  "status",
                  "date_depart_prevue",
                  "date_arrivee_prevue",
                  "date_depart_reelle",
                  "date_arrivee_reelle",
                  "compteur_depart",
                  "compteur_retour",
                  "instructions_particulieres",
                  "create_date",
                  "write_date",
                  "vehicle_id",
                  "chauffeur_id",
                  "cargaison_id",
                  "agence_depart_ids",
                  "agence_arrivee_ids",
                  'voyage_cargaison_ids',
                ],
                "order": "date_depart_prevue desc",
              },
            },
            "id": 2,
          }),
        )
            .timeout(const Duration(seconds: 20));

        if (response.statusCode == 200) {
          print("donnee recue pour les voyages ${response.body}");
          final data = jsonDecode(response.body);
          if (data['result'] != null) {
            final List raw = data['result'] as List;
            final List<Voyage> voyages = [];

            // Collecter tous les IDs d'agences pour un seul appel API
            final Set<int> allAgenceIds = {};

            for (final rec in raw) {
              try {
                // Créer une copie nettoyée du record
                final cleanedRecord = Map<String, dynamic>.from(rec);

                // Traiter les dates spéciales
                final dateFields = [
                  'date_depart_reelle',
                  'date_arrivee_reelle',
                ];
                for (final field in dateFields) {
                  if (cleanedRecord[field] == false ||
                      cleanedRecord[field] == null) {
                    cleanedRecord[field] = null;
                  }
                }

                // Traiter les champs ID avec format [id, name]
                if (cleanedRecord['vehicle_id'] != null &&
                    cleanedRecord['vehicle_id'] != false) {
                  final vehicleData = cleanedRecord['vehicle_id'];
                  if (vehicleData is List && vehicleData.isNotEmpty) {
                    cleanedRecord['vehicle_id'] = {
                      'id': vehicleData[0],
                      'name': vehicleData.length > 1 ? vehicleData[1] : '',
                      'licensePlate': '',
                      'typeVehicule': 'camion',
                      'typeCarrosserie': 'plateau',
                      'documents': [],
                      'createdAt': DateTime.now().toIso8601String(),
                      'updatedAt': DateTime.now().toIso8601String(),
                    };
                  } else if (vehicleData is int) {
                    cleanedRecord['vehicle_id'] = {
                      'id': vehicleData,
                      'name': '',
                      'licensePlate': '',
                      'typeVehicule': 'camion',
                      'typeCarrosserie': 'plateau',
                      'documents': [],
                      'createdAt': DateTime.now().toIso8601String(),
                      'updatedAt': DateTime.now().toIso8601String(),
                    };
                  }
                } else if (cleanedRecord['vehicle_id'] == false) {
                  cleanedRecord['vehicle_id'] = null;
                }

                if (cleanedRecord['chauffeur_id'] != null &&
                    cleanedRecord['chauffeur_id'] != false) {
                  final chauffeurData = cleanedRecord['chauffeur_id'];
                  if (chauffeurData is List && chauffeurData.isNotEmpty) {
                    cleanedRecord['chauffeur_id'] = {
                      'id': chauffeurData[0],
                      'name': chauffeurData.length > 1 ? chauffeurData[1] : '',
                      'documents': [],
                    };
                  } else if (chauffeurData is int) {
                    cleanedRecord['chauffeur_id'] = {
                      'id': chauffeurData,
                      'name': '',
                      'documents': [],
                    };
                  }
                } else if (cleanedRecord['chauffeur_id'] == false) {
                  cleanedRecord['chauffeur_id'] = null;
                }

                if (cleanedRecord['cargaison_id'] != null &&
                    cleanedRecord['cargaison_id'] != false) {
                  final cargaisonData = cleanedRecord['cargaison_id'];
                  if (cargaisonData is List && cargaisonData.isNotEmpty) {
                    cleanedRecord['cargaison_id'] = {
                      'id': cargaisonData[0],
                      'name': cargaisonData.length > 1 ? cargaisonData[1] : '',
                      'description': '',
                      'poidsTotal': 0.0,
                      'volumeTotal': 0.0,
                      'produits': [],
                    };
                  } else if (cargaisonData is int) {
                    cleanedRecord['cargaison_id'] = {
                      'id': cargaisonData,
                      'name': '',
                      'description': '',
                      'poidsTotal': 0.0,
                      'volumeTotal': 0.0,
                      'produits': [],
                    };
                  }
                } else if (cleanedRecord['cargaison_id'] == false) {
                  cleanedRecord['cargaison_id'] = null;
                }

                // Traiter les listes d'IDs pour les agences (Many2many)
                final idListFields = ['agence_depart_ids', 'agence_arrivee_ids'];
                for (final field in idListFields) {
                  if (cleanedRecord[field] == null || cleanedRecord[field] == false) {
                    cleanedRecord[field] = null;
                  } else {
                    final value = cleanedRecord[field];

                    if (value is int) {
                      // Ajouter l'ID à la collection pour récupérer le nom
                      allAgenceIds.add(value);
                      cleanedRecord[field] = [value, 'Agence $value'];
                    } else if (value is List) {
                      if (value.isNotEmpty) {
                        if (value[0] is int && value.length == 1) {
                          // Ajouter l'ID à la collection
                          final id = value[0] as int;
                          allAgenceIds.add(id);
                          cleanedRecord[field] = [id, 'Agence $id'];
                        } else if (value[0] is List) {
                          // C'est un tuple [id, name] - garder tel quel
                          final id = value[0][0] as int;
                          allAgenceIds.add(id);
                          cleanedRecord[field] = value[0];
                        } else if (value.length >= 2 && value[0] is int) {
                          // C'est [id, name, ...]
                          final id = value[0] as int;
                          allAgenceIds.add(id);
                          cleanedRecord[field] = value;
                        }
                      }
                    }
                  }
                }

                // Traiter les champs numériques
                final numericFields = ['compteur_depart', 'compteur_retour'];
                for (final field in numericFields) {
                  if (cleanedRecord[field] == null ||
                      cleanedRecord[field] == false) {
                    cleanedRecord[field] = 0.0;
                  }
                }

                // Traiter les champs texte
                final textFields = [
                  'name',
                  'status',
                  'instructions_particulieres',
                ];
                for (final field in textFields) {
                  if (cleanedRecord[field] == null ||
                      cleanedRecord[field] == false) {
                    cleanedRecord[field] = '';
                  }
                }

                voyages.add(Voyage.fromJson(cleanedRecord));
              } catch (e) {
                print('⚠️ Erreur parsing voyage ${rec['id']}: $e');
                print('Record problématique: $rec');
              }
            }

            // Étape 1: Récupérer les noms des agences en un seul appel
            print('🔍 Récupération des noms pour ${allAgenceIds.length} agences...');
            final agenceNames = await _getAgenceNames(allAgenceIds.toList());

            // Étape 2: Enrichir les voyages avec les vrais noms d'agences
            final List<Voyage> enrichedVoyages = voyages.map((voyage) {
              // Enrichir agences de départ
              final List<Agence> enrichedDepart = voyage.agencesDepart.map((agence) {
                final realName = agenceNames[agence.id];
                if (realName != null && realName != 'Agence ${agence.id}') {
                  return agence.copyWith(name: realName);
                }
                return agence;
              }).toList();

              // Enrichir agences d'arrivée
              final List<Agence> enrichedArrivee = voyage.agencesArrivee.map((agence) {
                final realName = agenceNames[agence.id];
                if (realName != null && realName != 'Agence ${agence.id}') {
                  return agence.copyWith(name: realName);
                }
                return agence;
              }).toList();

              // Retourner un nouveau voyage enrichi
              return voyage.copyWith(
                agencesDepart: enrichedDepart,
                agencesArrivee: enrichedArrivee,
              );
            }).toList();

            // Enrichir aussi avec les coordonnées GPS si disponible
            final finalVoyages = await _enrichVoyagesWithAgencyGps(enrichedVoyages);

            // Sauvegarder automatiquement en local (principe local-first)
            try {
              final db = SyncService().database;
              for (final voyage in finalVoyages) {
                await db.upsertVoyageByServerId(voyage.toCompanion());
              }
              print(
                '✅ ${finalVoyages.length} voyage(s) sauvegardé(s) localement',
              );
            } catch (e) {
              print('⚠️ Erreur lors de la sauvegarde locale des voyages: $e');
            }

            return finalVoyages;
          }
        }
        // si pas 200 ou pas de result et dernières tentatives échouent, on réessaie
        if (attempt == maxRetries) {
          print(
            '[getVoyages] Échec après $maxRetries tentatives – retour liste vide',
          );
          return [];
        }
      }
      // fallback safety
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des voyages: $e');
      // Ne pas faire échouer complètement: renvoyer une liste vide
      return [];
    }
  }

  /// Enrichir les voyages avec les coordonnées GPS des agences
  Future<List<Voyage>> _enrichVoyagesWithAgencyGps(List<Voyage> voyages) async {
    final Set<int> agenceIds = {};

    // Récupérer tous les IDs d'agences
    for (final voyage in voyages) {
      // Agences de départ
      for (final agence in voyage.agencesDepart) {
        if (agence.latitude == null || agence.longitude == null) {
          agenceIds.add(agence.id);
        }
      }
      // Agences d'arrivée
      for (final agence in voyage.agencesArrivee) {
        if (agence.latitude == null || agence.longitude == null) {
          agenceIds.add(agence.id);
        }
      }
    }

    if (agenceIds.isEmpty) return voyages; // Retourner les voyages tels quels

    try {
      // Utiliser le même pattern que dans getAgenceNames
      final response = await http
          .post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "res.branch", // Modèle des agences dans Odoo
            "method": "search_read",
            "args": [],
            "kwargs": {
              "domain": [
                ["id", "in", agenceIds.toList()],
                /*["is_agency", "=", true],*/
              ],
              "fields": ["id", "name", "agence_latitude", "agence_longitude"],
            },
          },
          "id": Random().nextInt(1000),
        }),
      )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null && data['result'] is List) {
          final Map<int, Map<String, dynamic>> agenceMap = {};
          for (final agenceData in data['result'] as List) {
            final id = agenceData['id'] as int;
            agenceMap[id] = agenceData;
          }

          // Créer une nouvelle liste de voyages enrichis
          final List<Voyage> enrichedVoyages = [];

          for (final voyage in voyages) {
            // Enrichir agences de départ
            final List<Agence> enrichedDepart = [];
            for (final agence in voyage.agencesDepart) {
              final agenceData = agenceMap[agence.id];
              if (agenceData != null) {
                // Utiliser les champs Odoo: agence_latitude et agence_longitude
                enrichedDepart.add(agence.copyWith(
                  latitude: (agenceData['agence_latitude'] as num?)?.toDouble(),
                  longitude: (agenceData['agence_longitude'] as num?)?.toDouble(),
                  name: agenceData['name'] as String? ?? agence.name,
                ));
              } else {
                enrichedDepart.add(agence);
              }
            }

            // Enrichir agences d'arrivée
            final List<Agence> enrichedArrivee = [];
            for (final agence in voyage.agencesArrivee) {
              final agenceData = agenceMap[agence.id];
              if (agenceData != null) {
                enrichedArrivee.add(agence.copyWith(
                  latitude: (agenceData['agence_latitude'] as num?)?.toDouble(),
                  longitude: (agenceData['agence_longitude'] as num?)?.toDouble(),
                  name: agenceData['name'] as String? ?? agence.name,
                ));
              } else {
                enrichedArrivee.add(agence);
              }
            }

            // Créer un nouveau voyage enrichi
            final enrichedVoyage = voyage.copyWith(
              agencesDepart: enrichedDepart,
              agencesArrivee: enrichedArrivee,
            );

            enrichedVoyages.add(enrichedVoyage);
          }

          return enrichedVoyages; // Retourner la liste enrichie
        }
      }
      return voyages; // En cas d'erreur, retourner les voyages originaux
    } catch (e) {
      print('❌ Erreur enrichissement GPS agences: $e');
      return voyages; // En cas d'erreur, retourner les voyages originaux
    }
  }


  /// Enrichir un voyage avec les noms des agences (version améliorée)
  Future<Voyage> enrichirVoyageAvecNomsAgences(Voyage voyage) async {
    if (!isAuthenticated) return voyage;

    try {
      final Set<int> agenceIds = {};

      // Collecter tous les IDs d'agences du voyage
      for (final agence in voyage.agencesDepart) {
        agenceIds.add(agence.id);
      }
      for (final agence in voyage.agencesArrivee) {
        agenceIds.add(agence.id);
      }

      if (agenceIds.isEmpty) return voyage;

      // Récupérer les noms des agences
      final agenceNames = await _getAgenceNames(agenceIds.toList());

      if (agenceNames.isEmpty) return voyage;

      // Enrichir agences de départ
      final List<Agence> enrichedDepart = voyage.agencesDepart.map((agence) {
        final realName = agenceNames[agence.id];
        if (realName != null && realName != 'Agence ${agence.id}') {
          return agence.copyWith(name: realName);
        }
        return agence;
      }).toList();

      // Enrichir agences d'arrivée
      final List<Agence> enrichedArrivee = voyage.agencesArrivee.map((agence) {
        final realName = agenceNames[agence.id];
        if (realName != null && realName != 'Agence ${agence.id}') {
          return agence.copyWith(name: realName);
        }
        return agence;
      }).toList();

      // Créer un nouveau voyage enrichi
      return voyage.copyWith(
        agencesDepart: enrichedDepart,
        agencesArrivee: enrichedArrivee,
      );
    } catch (e) {
      print('❌ Erreur lors de l\'enrichissement des noms d\'agences: $e');
      return voyage; // Retourner le voyage original en cas d'erreur
    }
  }

  /// Récupérer les agences avec leurs coordonnées GPS depuis Odoo
  Future<List<Map<String, dynamic>>> _getAgencesGps(List<int> agenceIds) async {
    if (!isAuthenticated || agenceIds.isEmpty) {
      return [];
    }

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "res.branch", // Le modèle hérité par sil.agence
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [
                    ["id", "in", agenceIds],
                  ],
                  "fields": [
                    "id",
                    "name",
                    "agence_latitude",
                    "agence_longitude",
                  ],
                },
              },
              "id": 3,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List<dynamic> raw = data['result'] as List;
          return raw.map((r) => r as Map<String, dynamic>).toList();
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des agences GPS: $e');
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
                'id',
                'name',
                'status',
                'date_depart_prevue',
                'date_arrivee_prevue',
                'date_depart_reelle',
                'date_arrivee_reelle',
                'compteur_depart',
                'compteur_retour',
                'vehicle_id',
                'chauffeur_id',
                'cargaison_id',
                'agence_depart_id',
                'agence_arrivee_id',
                'instructions_particulieres',
                'sil_chargement_ids',
                'sil_dechargement_ids',
                'create_date', 'write_date',
                'voyage_cargaison_ids'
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
      debugPrint('❌ Erreur lors de la récupération du voyage: $e');
      return null;
    }
  }



  /// Récupérer les détails de la cargaison

  Future<Cargaison?> getCargaisonParVoyageId(int voyageId) async {
    print('🔍 [getCargaisonParVoyageId] Pour voyage ID: $voyageId');

    if (!isAuthenticated) {
      print('❌ Non authentifié');
      return null;
    }

    try {
      // Chercher les lignes de cargaison pour ce voyage
      final response = await http.post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "sil.voyage.cargaison",
            "method": "search_read",
            "args": [],
            "kwargs": {
              "domain": [["voyage_id", "=", voyageId]],
              "fields": [
                "id",
                "display_name",
                "famille_produit_ids",
                "quantite",
                "unite",
              ],
            },
          },
          "id": Random().nextInt(1000),
        }),
      ).timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        print('❌ HTTP ${response.statusCode}');
        return null;
      }

      final data = jsonDecode(response.body);

      if (data['error'] != null) {
        print('❌ Erreur Odoo: ${data['error']['message']}');
        return null;
      }

      if (data['result'] == null || (data['result'] as List).isEmpty) {
        print('ℹ️ Aucune ligne de cargaison trouvée');
        return Cargaison(
          id: voyageId,
          name: 'Cargaison du voyage',
          description: 'Pas de cargaison définie',
          poidsTotal: 0.0,
          volumeTotal: 0.0,
          produits: [],
        );
      }

      final lignes = data['result'] as List;
      print('✅ ${lignes.length} ligne(s) de cargaison trouvée(s)');

      // Traiter toutes les lignes
      Set<int> tousFamilleIds = {};

      for (var ligne in lignes) {
        if (ligne['famille_produit_ids'] != null && ligne['famille_produit_ids'] is List) {
          tousFamilleIds.addAll((ligne['famille_produit_ids'] as List).whereType<int>());
        }
      }

      print('📊 Total familles: ${tousFamilleIds.length}');

      // 3. Récupérer les familles avec leurs types
      final Map<int, Map<String, dynamic>> famillesMap = await _getFamillesAvecTypes(tousFamilleIds.toList());

      // 4. Traiter chaque ligne pour créer les produits
      List<ProduitCargaison> tousProduits = [];
      double poidsTotal = 0.0;

      for (var ligne in lignes) {
        final ligneId = ligne['id'];
        print('📦 Traitement ligne $ligneId');

        // Quantité et unité
        double quantite = (ligne['quantite'] is num) ? (ligne['quantite'] as num).toDouble() : 0.0;
        String unite = ligne['unite']?.toString() ?? 'tonne';

        // IDs des familles pour cette ligne
        List<int> idsFamilles = [];
        if (ligne['famille_produit_ids'] != null && ligne['famille_produit_ids'] is List) {
          idsFamilles = (ligne['famille_produit_ids'] as List).whereType<int>().toList();
        }

        print('   Quantité: $quantite $unite, Familles: $idsFamilles');

        if (idsFamilles.isNotEmpty) {
          // Distribuer la quantité entre les familles
          double quantiteParFamille = quantite / idsFamilles.length;

          for (var familleId in idsFamilles) {
            final familleInfo = famillesMap[familleId];
            String nomFamille = familleInfo?['name'] ?? 'Famille $familleId';
            String codeFamille = familleInfo?['code'] ?? '';
            String nomType = familleInfo?['type_name'] ?? '';

            // Construire le nom complet selon le format demandé
            String nomComplet = nomType.isNotEmpty
                ? '$nomType → $nomFamille'
                : nomFamille;

            // Ajouter le code si disponible
            if (codeFamille.isNotEmpty) {
              nomComplet = '$nomComplet ($codeFamille)';
            }

            tousProduits.add(ProduitCargaison(
              id: familleId,
              name: nomComplet,
              quantitePrevue: quantiteParFamille,
              unite: unite,
              poidsUnitaire: 0.0,
            ));

            print('   ✅ $nomComplet - ${quantiteParFamille.toStringAsFixed(3)} $unite');
          }
        } else {
          // Fallback : produit générique
          tousProduits.add(ProduitCargaison(
            id: ligneId,
            name: 'Ligne de cargaison $ligneId',
            quantitePrevue: quantite,
            unite: unite,
            poidsUnitaire: 0.0,
          ));
        }

        // Calculer le poids total en kg
        if (unite == 'tonne') {
          poidsTotal += quantite * 1000;
        } else if (unite == 'kg') {
          poidsTotal += quantite;
        } else {
          poidsTotal += quantite;
        }
      }

      // 5. Créer l'objet Cargaison
      String nomCargaison = 'Cargaison du voyage';
      if (lignes.isNotEmpty) {
        final premiereLigne = lignes[0];
        final rawName = premiereLigne['display_name']?.toString() ?? '';

        // Essayer d'extraire un nom plus propre
        if (rawName.contains(',')) {
          final parts = rawName.split(',');
          if (parts.length > 1) {
            nomCargaison = 'Cargaison ${parts[1].trim()}';
          }
        }
      }

      print('📊 Résultat final: ${poidsTotal.toStringAsFixed(1)} kg, ${tousProduits.length} produits');


      print('📊 Résultat: $poidsTotal kg, ${tousProduits.length} produits');

      return Cargaison(
        id: voyageId,
        name: nomCargaison,
        description: '${lignes.length} ligne(s) • ${poidsTotal.toStringAsFixed(1)} kg',
        poidsTotal: poidsTotal,
        volumeTotal: 0.0,
        produits: tousProduits,
      );

    } catch (e, stackTrace) {
      print('❌ [getCargaisonParVoyageId] Exception: $e');
      print('StackTrace: $stackTrace');
      return null;
    }
  }

  /// Test simple pour voir si on peut lire sil.famille.produit
  Future<void> testFamilleProduit() async {
    try {
      print('🔍 Test direct de sil.famille.produit pour IDs: [70, 2409, 96]');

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
            'model': 'sil.famille.produit',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['id', 'in', [70, 2409, 96]]],
              'fields': ['id', 'name', 'code'],
              'limit': 10,
            },
          },
          'id': 9999,
        }),
      );

      print('📡 Status: ${response.statusCode}');
      print('📡 Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          print('✅ Résultats:');
          for (var item in data['result'] as List) {
            print('   - ID ${item['id']}: "${item['name']}" (${item['code']})');
          }
        }
      }
    } catch (e) {
      print('❌ Erreur test: $e');
    }
  }

  /// Récupérer les familles avec leurs types
  Future<Map<int, Map<String, dynamic>>> _getFamillesAvecTypes(List<int> familleIds) async {
    if (familleIds.isEmpty) return {};

    print('🔍 Récupération noms pour familles: $familleIds');

    try {
      // Essayer plusieurs formats de requête
      final List<Map<String, dynamic>> requetes = [
        // Format 1: search_read avec domain
        {
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.famille.produit',
            'method': 'search_read',
            'args': [],
            'kwargs': {
              'domain': [['id', 'in', familleIds]],
              'fields': ['id', 'name', 'code', 'type_produit_id'],
            },
          },
          'id': Random().nextInt(1000),
        },
        // Format 2: read direct
        {
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.famille.produit',
            'method': 'read',
            'args': [familleIds, ['id', 'name', 'code']],
          },
          'id': Random().nextInt(1000),
        },
      ];

      for (var requete in requetes) {
        try {
          final params = requete['params'] as Map<String, dynamic>?;
          final method = params?['method'] as String?;
          print('🔄 Essai requête: ${method ?? 'inconnu'}');

          final response = await http.post(
            Uri.parse('$_baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode(requete),
          ).timeout(const Duration(seconds: 10));

          if (response.statusCode == 200) {
            final data = jsonDecode(response.body) as Map<String, dynamic>?;

            if (data?['error'] != null) {
              print('❌ Erreur: ${data!['error']}');
              continue;
            }

            if (data?['result'] != null && data!['result'] is List) {
              final List<dynamic> resultats = data['result'] as List;
              print('✅ ${resultats.length} résultat(s) obtenu(s)');

              final Map<int, Map<String, dynamic>> familles = {};

              for (var item in resultats) {
                try {
                  final itemMap = item as Map<String, dynamic>;
                  final id = itemMap['id'] as int? ?? 0;
                  final name = itemMap['name']?.toString() ?? 'Produit $id';
                  final code = itemMap['code']?.toString() ?? '';

                  // Essayer de récupérer le type
                  String typeName = '';
                  if (itemMap['type_produit_id'] != null) {
                    if (itemMap['type_produit_id'] is List) {
                      final typeList = itemMap['type_produit_id'] as List;
                      if (typeList.length > 1) {
                        typeName = typeList[1].toString();
                      }
                    }
                  }

                  if (id > 0) {
                    familles[id] = {
                      'name': name,
                      'code': code,
                      'type_name': typeName,
                    };

                    print('   📝 $id: "$name" (type: "$typeName")');
                  }

                } catch (e) {
                  print('⚠️ Erreur parsing item: $e');
                }
              }

              return familles;
            }
          }
        } catch (e) {
          print('⚠️ Erreur requête: $e');
        }
      }

      print('⚠️ Toutes les requêtes ont échoué');
      return {};

    } catch (e) {
      print('❌ Exception: $e');
      return {};
    }
  }

  /// Récupérer les noms des types par ID
  Future<Map<int, String>> _getNomsTypes(List<int> typeIds) async {
    if (typeIds.isEmpty) return {};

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
            'model': 'sil.type.famille_produit',
            'method': 'read',
            'args': [
              typeIds,
              ['id', 'name'],
            ],
          },
          'id': Random().nextInt(1000),
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['error'] == null && data['result'] != null) {
          final Map<int, String> result = {};
          for (var item in data['result'] as List) {
            final id = item['id'] as int;
            final name = item['name']?.toString() ?? 'Type $id';
            result[id] = name;
          }
          print('✅ ${result.length} type(s) récupéré(s)');
          return result;
        }
      }
      return {};
    } catch (e) {
      print('❌ [_getNomsTypes] Erreur: $e');
      return {};
    }
  }

  /// Enrichir un voyage avec les noms des agences
  Future<Voyage?> _enrichVoyageAgencyNames(Voyage voyage) async {
    final Set<int> agenceIds = {};

    // Collecter tous les IDs d'agences du voyage
    for (final agence in voyage.agencesDepart) {
      agenceIds.add(agence.id);
    }
    for (final agence in voyage.agencesArrivee) {
      agenceIds.add(agence.id);
    }

    if (agenceIds.isEmpty) {
      print('🔄 [_enrichVoyageAgencyNames] Aucune agence à enrichir');
      return voyage;
    }

    try {
      print('🔍 [_enrichVoyageAgencyNames] Récupération des noms pour ${agenceIds.length} agences');

      // Récupérer les noms des agences
      final agenceNames = await _getAgenceNames(agenceIds.toList());

      if (agenceNames.isEmpty) {
        print('⚠️ [_enrichVoyageAgencyNames] Aucun nom d\'agence récupéré pour les IDs: $agenceIds');
        return voyage;
      }

      // Log des noms récupérés
      print('📋 [_enrichVoyageAgencyNames] Noms d\'agences récupérés:');
      agenceNames.forEach((id, name) {
        print('   - ID $id: "$name"');
      });

      // Enrichir agences de départ
      final List<Agence> enrichedDepart = voyage.agencesDepart.map((agence) {
        final realName = agenceNames[agence.id];
        if (realName != null && realName != 'Agence ${agence.id}') {
          print('🏢 [_enrichVoyageAgencyNames] Départ: ID ${agence.id} -> "$realName" (ancien: "${agence.name}")');
          return agence.copyWith(name: realName);
        }
        return agence;
      }).toList();

      // Enrichir agences d'arrivée
      final List<Agence> enrichedArrivee = voyage.agencesArrivee.map((agence) {
        final realName = agenceNames[agence.id];
        if (realName != null && realName != 'Agence ${agence.id}') {
          print('🏢 [_enrichVoyageAgencyNames] Arrivée: ID ${agence.id} -> "$realName" (ancien: "${agence.name}")');
          return agence.copyWith(name: realName);
        }
        return agence;
      }).toList();

      // Créer un nouveau voyage enrichi
      final enrichedVoyage = voyage.copyWith(
        agencesDepart: enrichedDepart,
        agencesArrivee: enrichedArrivee,
      );

      print('✅ [_enrichVoyageAgencyNames] Voyage enrichi avec ${enrichedDepart.length + enrichedArrivee.length} agence(s)');
      return enrichedVoyage;

    } catch (e) {
      print('❌ [_enrichVoyageAgencyNames] Erreur enrichissement noms agences: $e');
      return voyage; // En cas d'erreur, retourner le voyage original
    }
  }

  Future<Cargaison?> getCargaisonDetails(int voyageId) async {
    print('⚠️ DEPRECATED: Utilisez getCargaisonParVoyageId avec l\'ID du voyage');
    return null;
  }

// Méthode pour lire les détails des familles
  Future<List<ProduitCargaison>> _readFamillesDetails(
      List<int> ids,
      String unite,
      double quantiteLigne,
      ) async {
    if (ids.isEmpty) {
      return [];
    }

    try {
      print('🔍 [_readFamillesDetails] Récupération ${ids.length} famille(s): $ids');

      // Essayer différentes combinaisons de champs
      final possibleFieldSets = [
        ['id', 'name', 'display_name'],
        ['id', 'code', 'display_name'],
        ['id', 'description', 'display_name'],
        ['id', 'display_name'], // Juste le minimum
      ];

      for (var fields in possibleFieldSets) {
        print('🔄 Essai avec champs: $fields');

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
                'model': 'sil.famille.produit',
                'method': 'read',
                'args': [
                  ids,
                  fields,
                ],
              },
              'id': Random().nextInt(1000),
            }),
          ).timeout(const Duration(seconds: 10));

          if (response.statusCode == 200) {
            final data = jsonDecode(response.body);

            if (data['error'] != null) {
              print('❌ Erreur avec champs $fields: ${data['error']['message']}');
              continue; // Essayer le prochain set de champs
            }

            if (data['result'] != null && data['result'] is List) {
              final List<dynamic> familles = data['result'];
              print('✅ ${familles.length} famille(s) récupérée(s) avec champs $fields');

              List<ProduitCargaison> produits = [];

              for (var famille in familles) {
                try {
                  // Extraire le nom du produit
                  String nomProduit = 'Produit ${famille['id']}';

                  if (famille['name'] != null) {
                    nomProduit = famille['name'].toString();
                  } else if (famille['code'] != null) {
                    nomProduit = famille['code'].toString();
                  } else if (famille['display_name'] != null) {
                    nomProduit = famille['display_name'].toString();
                    // Nettoyer si contient le modèle
                    if (nomProduit.contains('sil.famille.produit')) {
                      final parts = nomProduit.split(',');
                      nomProduit = parts.length > 1 ? parts[1].trim() : parts[0].trim();
                    }
                  }

                  // Distribuer la quantité de la ligne
                  double quantiteParFamille = quantiteLigne / familles.length;

                  produits.add(ProduitCargaison(
                    id: famille['id'] ?? 0,
                    name: nomProduit,
                    quantitePrevue: quantiteParFamille,
                    unite: unite,
                    poidsUnitaire: 0.0, // Par défaut
                  ));

                  print('   📝 ${famille['id']}: "$nomProduit" - $quantiteParFamille $unite');

                } catch (e) {
                  print('⚠️ Erreur parsing famille ${famille['id']}: $e');
                }
              }
              return produits;
            }
          }
        } catch (e) {
          print('⚠️ Exception avec champs $fields: $e');
        }
      }

      print('❌ Tous les sets de champs ont échoué');
      return [];

    } catch (e, stackTrace) {
      print('❌ [_readFamillesDetails] Exception: $e');
      print('StackTrace: $stackTrace');
      return [];
    }
  }

  /// Méthode fallback avec la méthode read()
  Future<List<ProduitCargaison>> _readFamillesDetailsFallback(List<int> ids, String unite) async {
    print('🔄 [_readFamillesDetailsFallback] Essai avec méthode read()');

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
            'model': 'sil.famille.produit',
            'method': 'read',
            'args': [
              ids,
              ['id', 'name', 'code', 'quantite', 'poids_unitaire'],
            ],
            'kwargs': {},
          },
          'id': Random().nextInt(1000),
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['error'] != null) {
          print('❌ [_readFamillesDetailsFallback] Erreur Odoo: ${data['error']}');
          return [];
        }

        if (data['result'] != null && data['result'] is List) {
          List<ProduitCargaison> produits = [];
          for (var item in data['result'] as List) {
            try {
              String nomProduit = item['name']?.toString() ??
                  item['code']?.toString() ??
                  'Produit ${item['id']}';

              double quantite = (item['quantite'] is num) ?
              (item['quantite'] as num).toDouble() : 0.0;

              double? poidsUnitaire = 0.0;
              if (item['poids_unitaire'] is num) {
                poidsUnitaire = (item['poids_unitaire'] as num).toDouble();
              }

              produits.add(ProduitCargaison(
                id: item['id'] ?? 0,
                name: nomProduit,
                quantitePrevue: quantite,
                unite: unite,
                poidsUnitaire: poidsUnitaire,
              ));
            } catch (e) {
              print('⚠️ Erreur parsing produit fallback: $e');
            }
          }
          return produits;
        }
      }
      return [];
    } catch (e) {
      print('❌ [_readFamillesDetailsFallback] Exception: $e');
      return [];
    }
  }

  /// Tester la récupération des noms d'agences
  Future<void> testAgenceNames(List<int> agenceIds) async {
    print('🧪 [testAgenceNames] Test pour IDs: $agenceIds');

    if (!isAuthenticated) {
      print('❌ Non authentifié');
      return;
    }

    try {
      final agenceNames = await _getAgenceNames(agenceIds);

      if (agenceNames.isEmpty) {
        print('❌ Aucun nom récupéré');

        // Tester une requête directe pour debug
        if (agenceIds.isNotEmpty) {
          final testResponse = await http.post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "res.branch",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [["id", "=", agenceIds.first]],
                  "fields": ["id", "name", "display_name", "code"],
                  "limit": 1,
                },
              },
              "id": Random().nextInt(1000),
            }),
          );

          if (testResponse.statusCode == 200) {
            final testData = jsonDecode(testResponse.body);
            print('🔍 Test réponse brute: ${testResponse.body}');
            if (testData['result'] != null && testData['result'] is List) {
              final results = testData['result'] as List;
              print('📊 Résultats: $results');
            }
          } else {
            print('❌ Test HTTP ${testResponse.statusCode}');
          }
        }
      } else {
        print('✅ Noms récupérés:');
        agenceNames.forEach((id, name) {
          print('   - $id: "$name"');
        });
      }
    } catch (e) {
      print('❌ Erreur test: $e');
    }
  }

  /// Récupérer un voyage précis par ID (version améliorée avec gestion complète des agences)
  /// Récupérer un voyage précis par ID (version améliorée avec gestion complète des agences)
  Future<Voyage?> getVoyageById(int voyageId) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      final response = await http
          .post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "sil.voyage",
            "method": "search_read",
            "args": [],
            "kwargs": {
              "domain": [
                ["id", "=", voyageId],
              ],
              "fields": [
                "id",
                "name",
                "status",
                "date_depart_prevue",
                "date_arrivee_prevue",
                "date_depart_reelle",
                "date_arrivee_reelle",
                "compteur_depart",
                "compteur_retour",
                "instructions_particulieres",
                "create_date",
                "write_date",
                "vehicle_id",
                "chauffeur_id",
                "cargaison_id",
                "agence_depart_ids",
                "agence_arrivee_ids",
              ],
              "limit": 1,
            },
          },
          "id": 21,
        }),
      )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null &&
            data['result'] is List &&
            data['result'].isNotEmpty) {
          final rec = Map<String, dynamic>.from(data['result'][0]);

          print('🔄 [getVoyageById] Traitement du voyage ID: $voyageId');
          print('📊 Données brutes: ${rec.keys.toList()}');

          // Nettoyages minimaux (mêmes règles que getVoyages)
          final dateFields = ['date_depart_reelle', 'date_arrivee_reelle'];
          for (final field in dateFields) {
            if (rec[field] == false || rec[field] == null) rec[field] = null;
          }

          final numericFields = ['compteur_depart', 'compteur_retour'];
          for (final field in numericFields) {
            if (rec[field] == null || rec[field] == false) rec[field] = 0.0;
          }

          // Transformer vehicle_id, chauffeur_id, cargaison_id en objets Map
          if (rec['vehicle_id'] != null && rec['vehicle_id'] != false) {
            final vehicleData = rec['vehicle_id'];
            if (vehicleData is List && vehicleData.isNotEmpty) {
              rec['vehicle_id'] = {
                'id': vehicleData[0],
                'name': vehicleData.length > 1 ? vehicleData[1] : '',
                'licensePlate': '',
                'typeVehicule': 'camion',
                'typeCarrosserie': 'plateau',
                'documents': [],
                'createdAt': DateTime.now().toIso8601String(),
                'updatedAt': DateTime.now().toIso8601String(),
              };
            } else if (vehicleData is int) {
              rec['vehicle_id'] = {
                'id': vehicleData,
                'name': '',
                'licensePlate': '',
                'typeVehicule': 'camion',
                'typeCarrosserie': 'plateau',
                'documents': [],
                'createdAt': DateTime.now().toIso8601String(),
                'updatedAt': DateTime.now().toIso8601String(),
              };
            }
          } else if (rec['vehicle_id'] == false) {
            rec['vehicle_id'] = null;
          }

          if (rec['chauffeur_id'] != null && rec['chauffeur_id'] != false) {
            final chauffeurData = rec['chauffeur_id'];
            if (chauffeurData is List && chauffeurData.isNotEmpty) {
              rec['chauffeur_id'] = {
                'id': chauffeurData[0],
                'name': chauffeurData.length > 1 ? chauffeurData[1] : '',
                'documents': [],
              };
            } else if (chauffeurData is int) {
              rec['chauffeur_id'] = {
                'id': chauffeurData,
                'name': '',
                'documents': [],
              };
            }
          } else if (rec['chauffeur_id'] == false) {
            rec['chauffeur_id'] = null;
          }

          if (rec['cargaison_id'] != null && rec['cargaison_id'] != false) {
            final cargaisonData = rec['cargaison_id'];
            if (cargaisonData is List && cargaisonData.isNotEmpty) {
              rec['cargaison_id'] = {
                'id': cargaisonData[0],
                'name': cargaisonData.length > 1 ? cargaisonData[1] : '',
                'description': '',
                'poidsTotal': 0.0,
                'volumeTotal': 0.0,
                'produits': [],
              };
            } else if (cargaisonData is int) {
              rec['cargaison_id'] = {
                'id': cargaisonData,
                'name': '',
                'description': '',
                'poidsTotal': 0.0,
                'volumeTotal': 0.0,
                'produits': [],
              };
            }
          } else if (rec['cargaison_id'] == false) {
            rec['cargaison_id'] = null;
          }

          // ============ GESTION AMÉLIORÉE DES AGENCES ============

          // Pour les agences, nous allons les traiter d'une manière plus simple
          // et laisser Voyage.fromJson() les parser avec sa logique interne

          // Collecter les IDs d'agences pour enrichissement ultérieur
          final Set<int> agenceIds = {};

          // Pour agence_depart_ids
          if (rec['agence_depart_ids'] != null && rec['agence_depart_ids'] != false) {
            final value = rec['agence_depart_ids'];
            if (value is List) {
              if (value.isNotEmpty && value[0] is List) {
                // Format: [[id1, name1], [id2, name2], ...]
                for (final tuple in value) {
                  if (tuple is List && tuple.isNotEmpty) {
                    final id = tuple[0] as int;
                    agenceIds.add(id);
                  }
                }
              } else if (value.isNotEmpty && value[0] is int) {
                // Format: [id1, id2, id3]
                for (final id in value.cast<int>()) {
                  agenceIds.add(id);
                }
              }
            } else if (value is int) {
              agenceIds.add(value);
            }
          }

          // Pour agence_arrivee_ids
          if (rec['agence_arrivee_ids'] != null && rec['agence_arrivee_ids'] != false) {
            final value = rec['agence_arrivee_ids'];
            if (value is List) {
              if (value.isNotEmpty && value[0] is List) {
                for (final tuple in value) {
                  if (tuple is List && tuple.isNotEmpty) {
                    final id = tuple[0] as int;
                    agenceIds.add(id);
                  }
                }
              } else if (value.isNotEmpty && value[0] is int) {
                for (final id in value.cast<int>()) {
                  agenceIds.add(id);
                }
              }
            } else if (value is int) {
              agenceIds.add(value);
            }
          }

          print('📋 IDs d\'agences collectés: $agenceIds');

          // Ajouter des valeurs par défaut pour les champs requis
          rec['chargements'] ??= [];
          rec['dechargements'] ??= [];
          rec['positionsGps'] ??= [];
          rec['messages'] ??= [];
          rec['isEnRetour'] ??= false;
          rec['livraisonConfirmee'] ??= false;
          rec['notificationEnvoyee'] ??= false;

          // Normaliser les clés pour compatibilité
          rec['dateDepartPrevue'] = rec['date_depart_prevue'];
          rec['dateArriveePrevue'] = rec['date_arrivee_prevue'];
          rec['dateDepartReelle'] = rec['date_depart_reelle'];
          rec['dateArriveeReelle'] = rec['date_arrivee_reelle'];
          rec['createdAt'] = rec['create_date'];
          rec['updatedAt'] = rec['write_date'];
          rec['instructionsParticulieres'] = rec['instructions_particulieres'] ?? '';

          print('📦 Création du voyage avec données nettoyées...');

          try {
            // Créer le voyage AVEC les données brutes des agences
            // Voyage.fromJson() contient déjà sa logique de parsing
            final voyage = Voyage.fromJson(rec);

            print('✅ Voyage créé avec succès: ${voyage.name}');
            print('   - ${voyage.agencesDepart.length} agence(s) de départ');
            print('   - ${voyage.agencesArrivee.length} agence(s) d\'arrivée');

            // === AJOUT IMPORTANT : ENRICHIR LES NOMS D'AGENCES ===
            print('🔄 Enrichissement des noms d\'agences...');
            final enrichedVoyage = await _enrichVoyageAgencyNames(voyage);

            if (enrichedVoyage != null) {
              // Afficher les détails des agences pour vérification
              print('🔍 Vérification des agences enrichies:');
              for (final agence in enrichedVoyage.agencesDepart) {
                print('   🏢 Départ: "${agence.name}" (ID: ${agence.id})');
              }
              for (final agence in enrichedVoyage.agencesArrivee) {
                print('   🏢 Arrivée: "${agence.name}" (ID: ${agence.id})');
              }
            }

            return enrichedVoyage; // ← RETOURNER LE VOYAGE ENRICHI

          } catch (e, stackTrace) {
            print('❌ Erreur lors de la création du voyage: $e');
            print('StackTrace: $stackTrace');
            print('Données problématiques: $rec');
            return null;
          }
        }
      }
      return null;
    } catch (e) {
      print('❌ getVoyageById: $e');
      return null;
    }
  }

  /// Récupérer les noms des agences depuis Odoo (avec cache local)
  Future<Map<int, String>> _getAgenceNames(List<int> agenceIds) async {
    if (agenceIds.isEmpty) return {};

    // 🔍 Séparer ce qui est déjà en cache
    final Map<int, String> result = {};
    final List<int> idsToFetch = [];

    for (final id in agenceIds) {
      if (_agenceNameCache.containsKey(id)) {
        result[id] = _agenceNameCache[id]!;
      } else {
        idsToFetch.add(id);
      }
    }

    print(
      '🔍 [_getAgenceNames] Cache: ${result.length} trouvés, '
          '${idsToFetch.length} à récupérer (${idsToFetch})',
    );

    // 🚀 Si tout est déjà en cache, on sort
    if (idsToFetch.isEmpty) {
      print('✅ [_getAgenceNames] Tout provient du cache');
      return result;
    }

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "res.branch",
            "method": "name_get",
            "args": [idsToFetch],
            "kwargs": {
              "context": {"active_test": false},
            },
          },
          "id": Random().nextInt(1000),
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        print('❌ [_getAgenceNames] HTTP ${response.statusCode}: ${response.body}');
        return result; // on retourne au moins ce qu’on a
      }

      final data = jsonDecode(response.body);
      final resultData = data['result'];

      if (resultData == null || resultData is! List) {
        print('⚠️ [_getAgenceNames] name_get vide ou invalide');
        return result;
      }

      for (final item in resultData) {
        if (item is List && item.length >= 2) {
          final int id = item[0] as int;
          final String name = item[1] as String;

          // 🧠 Mise en cache
          _agenceNameCache[id] = name;
          result[id] = name;

          print('✅ [_getAgenceNames] ID $id -> "$name" (cache mis à jour)');
        }
      }

      print(
        '✅ [_getAgenceNames] Total retourné: ${result.length} '
            '(cache: ${_agenceNameCache.length})',
      );

      return result;
    } catch (e) {
      print('❌ [_getAgenceNames] Erreur: $e');
      return result;
    }
  }



  /// Récupérer les réservations (plannings) pour le chauffeur actuel.
  /// Si [since] est fourni, ne récupère que celles mises à jour après cette date.
  Future<List<Reservation>> getReservations({DateTime? since}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) return [];

    try {
      // Récupérer le partner_id pour filtrer par chauffeur_id
      final partnerId = await getUserPartnerId();
      if (partnerId == null) {
        print(
          '⚠️ Impossible de récupérer le partner_id, récupération de toutes les réservations',
        );
      }

      // Construire le domaine de filtrage
      final domain = <dynamic>[];
      if (partnerId != null) {
        // Filtrer par chauffeur_id (qui correspond au partner_id dans Odoo)
        domain.add(['chauffeur_id', '=', partnerId]);
      }

      // Si since est fourni, ajouter un filtre sur write_date
      if (since != null) {
        domain.add(['write_date', '>=', _formatOdooDate(since)]);
      }

      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.reservation",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": [
                    "id",
                    "name",
                    "status",
                    "write_date",
                    "date_debut",
                    "date_fin",
                    "vehicle_id",
                    "voyage_id",
                    "chauffeur_id",
                    "convoyeur_ids",
                    "cargaison_id",
                    "agence_depart_ids",
                    "agence_arrivee_ids",
                    "contact_arrivee_ids",
                    "contact_depart_ids",
                  ],
                  "order": "date_debut desc",
                },
              },
              "id": 3,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          final reservations = raw.map((e) => Reservation.fromJson(e)).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final e in raw) {
              if (e is Map<String, dynamic>) {
                final comp = _reservationCompanionFromOdoo(e);
                await db.upsertReservationByServerId(comp);
              }
            }
            print(
              '✅ ${reservations.length} réservation(s) sauvegardée(s) localement',
            );
          } catch (e) {
            print(
              '⚠️ Erreur lors de la sauvegarde locale des réservations: $e',
            );
          }

          return reservations;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des réservations: $e');
      return [];
    }
  }

  /// Récupérer les chargements pour une liste de voyages (optionnel: depuis write_date)
  Future<List<Chargement>> getChargements(
    List<int> voyageIds, {
    DateTime? since,
  }) async {
    if (!isAuthenticated || voyageIds.isEmpty) return [];

    try {
      // Construire le domaine de filtrage par voyage_id
      final List<dynamic> domain = [
        ['voyage_id', 'in', voyageIds]
      ];
      if (since != null) {
        domain.add(['write_date', '>=', _formatOdooDate(since)]);
      }

      print('🔍 [getChargements] Récupération pour voyages: $voyageIds');
      print('🔍 [getChargements] Domaine: $domain');

      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.chargement",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": [
                    "id",
                    "name",
                    "voyage_id",
                    "agence_id",
                    "date_chargement",
                    /*"responsable_magasin",
                    "poids_total",*/
                    "unite_mesure",
                    /*"volume_total",*/
                    "odometre_depart",
                    "instructions_particulieres",
                    "zone_chargement",
                    "notes",
                  ],
                  "order": "date_chargement desc",
                },
              },
              "id": 5,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('🔍 [getChargements] Réponse Odoo: ${data['result']?.length ?? 0} chargement(s)');
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          // Filtrer pour ne garder que ceux liés aux voyages demandés (sécurité supplémentaire)
          final filteredRaw = raw.where((e) {
            final voyageId = (e['voyage_id'] is List && (e['voyage_id'] as List).isNotEmpty)
                ? (e['voyage_id'] as List)[0] as int?
                : null;
            return voyageId != null && voyageIds.contains(voyageId);
          }).toList();
          print('🔍 [getChargements] Après filtrage: ${filteredRaw.length} chargement(s)');
          final chargements = filteredRaw.map((e) => Chargement.fromJson(e)).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final chargement in chargements) {
              await db.upsertChargementByServerId(chargement.toCompanion());
            }
            print(
              '✅ ${chargements.length} chargement(s) sauvegardé(s) localement',
            );
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des chargements: $e');
          }

          return chargements;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des chargements: $e');
      return [];
    }
  }

  /// Récupérer les déchargements pour une liste de voyages (optionnel: depuis write_date)
  Future<List<Dechargement>> getDechargements(
    List<int> voyageIds, {
    DateTime? since,
  }) async {
    if (!isAuthenticated || voyageIds.isEmpty) return [];

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.dechargement",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [],
                  "fields": [
                    "id",
                    "name",
                    "voyage_id",
                    "agence_id",
                    "date_dechargement",
                    "odometre_arrivee",
                    "instructions_particulieres",
                    "unite_mesure",
                    "zone_dechargement",
                    "notes",
                  ],
                  "order": "date_dechargement desc",
                },
              },
              "id": 6,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          // Nettoyer les données avant le parsing (Odoo peut retourner false pour les champs vides)
          final cleanedRaw = raw.map((e) {
            final cleaned = Map<String, dynamic>.from(e);
            // Convertir false/null en chaîne vide pour les champs texte
            final textFields = [
              'instructions_particulieres',
              'zone_dechargement',
              'notes',
              'unite_mesure',
            ];
            for (final field in textFields) {
              if (cleaned[field] == null || cleaned[field] == false) {
                cleaned[field] = '';
              }
            }
            return cleaned;
          }).toList();
          final dechargements = cleanedRaw
              .map((e) => Dechargement.fromJson(e))
              .toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final dechargement in dechargements) {
              await db.upsertDechargementByServerId(dechargement.toCompanion());
            }
            print(
              '✅ ${dechargements.length} déchargement(s) sauvegardé(s) localement',
            );
          } catch (e) {
            print(
              '⚠️ Erreur lors de la sauvegarde locale des déchargements: $e',
            );
          }

          return dechargements;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des déchargements: $e');
      return [];
    }
  }

  // ======== FEEDBACK CLIENT (sil.feedback.client) ========

  Future<List<Map<String, dynamic>>> getFeedbacks({int? voyageId}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      final domain = <dynamic>[];
      if (voyageId != null) {
        domain.add(['voyage_id', '=', voyageId]);
      }
      final resp = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.feedback.client",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": [
                    "id",
                    "voyage_id",
                    "contact_id",
                    "nom",
                    "telephone",
                    "lieu",
                    "observation",
                    "date_livraison",
                    "satisfaction",
                    "write_date",
                    "create_date",
                  ],
                  "order": "date_livraison desc,id desc",
                },
              },
              "id": 41,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data['result'] != null) {
          final feedbacks = List<Map<String, dynamic>>.from(data['result']);

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final fb in feedbacks) {
              // Parser les données du feedback
              final voyageId =
                  (fb['voyage_id'] is List &&
                      (fb['voyage_id'] as List).isNotEmpty)
                  ? (fb['voyage_id'] as List)[0] as int?
                  : fb['voyage_id'] as int?;
              final contactId =
                  (fb['contact_id'] is List &&
                      (fb['contact_id'] as List).isNotEmpty)
                  ? (fb['contact_id'] as List)[0] as int?
                  : fb['contact_id'] as int?;
              final dateLivraisonStr = fb['date_livraison'];
              final dateLivraison =
                  (dateLivraisonStr != null && dateLivraisonStr is String)
                  ? DateTime.tryParse(dateLivraisonStr)
                  : null;
              final writeDateStr = fb['write_date'];
              final writeDate = (writeDateStr != null && writeDateStr is String)
                  ? DateTime.tryParse(writeDateStr)
                  : null;

              final companion = FeedbacksCompanion(
                serverId: Value(fb['id'] as int?),
                voyageId: Value(voyageId ?? 0),
                contactId: Value(contactId),
                nom: Value(fb['nom'] as String?),
                telephone: Value(fb['telephone'] as String?),
                lieu: Value(fb['lieu'] as String?),
                observation: Value(fb['observation'] as String?),
                dateLivraison: Value(dateLivraison),
                satisfaction: Value(fb['satisfaction'] as String?),
                writeDate: Value(writeDate),
                synchronise: const Value(true),
                active: const Value(true),
              );

              await db.upsertFeedbackByServerId(companion);
            }
            print('✅ ${feedbacks.length} feedback(s) sauvegardé(s) localement');
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des feedbacks: $e');
          }

          return feedbacks;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur getFeedbacks: $e');
      return [];
    }
  }

  Future<int?> createFeedback({
    required int voyageId,
    int? contactId,
    String? nom,
    String? telephone,
    String? lieu,
    String? observation,
    DateTime? dateLivraison,
    String? satisfaction,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      final vals = <String, dynamic>{
        'voyage_id': voyageId,
        if (contactId != null && contactId > 0) 'contact_id': contactId,
        if (nom != null && nom.isNotEmpty) 'nom': nom,
        if (telephone != null && telephone.isNotEmpty) 'telephone': telephone,
        if (lieu != null && lieu.isNotEmpty) 'lieu': lieu,
        if (observation != null && observation.isNotEmpty)
          'observation': observation,
        if (dateLivraison != null)
          'date_livraison': DateFormat(
            'yyyy-MM-dd HH:mm:ss',
          ).format(dateLivraison),
        if (satisfaction != null && satisfaction.isNotEmpty)
          'satisfaction': satisfaction,
      };

      final resp = await http.post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "sil.feedback.client",
            "method": "create",
            "args": [vals],
            "kwargs": {},
          },
          "id": 42,
        }),
      );

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data['result'] != null) return data['result'] as int?;
        if (data['error'] != null) {
          print('[createFeedback][ERROR] ${jsonEncode(data['error'])}');
        }
      }
      return null;
    } catch (e) {
      print('❌ Erreur createFeedback: $e');
      return null;
    }
  }

  Future<bool> updateFeedback(int id, Map<String, dynamic> vals) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      final resp = await http.post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "sil.feedback.client",
            "method": "write",
            "args": [
              [id],
              vals,
            ],
            "kwargs": {},
          },
          "id": 43,
        }),
      );
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        return data['result'] == true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur updateFeedback: $e');
      return false;
    }
  }

  Future<bool> deleteFeedback(int id) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    try {
      final resp = await http.post(
        Uri.parse('$baseUrl/web/dataset/call_kw'),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'session_id=$_sessionId',
        },
        body: jsonEncode({
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": "sil.feedback.client",
            "method": "unlink",
            "args": [
              [id],
            ],
            "kwargs": {},
          },
          "id": 44,
        }),
      );
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        return data['result'] == true;
      }
      return false;
    } catch (e) {
      print('❌ Erreur deleteFeedback: $e');
      return false;
    }
  }

  /// Récupérer les documents pour les véhicules, voyages, et chauffeur
  Future<List<VehicleDocument>> getDocuments({
    List<int>? voyageIds,
    List<int>? vehicleIds,
  }) async {
    if (!isAuthenticated) return [];

    final partnerId = await getUserPartnerId();
    if (partnerId == null) return [];

    // Construire un domaine dynamique
    final domain = [
      '|',
      '|',
      ['res_id', 'in', voyageIds ?? []],
      ['res_id', 'in', vehicleIds ?? []],
      '&',
      ['res_model', '=', 'res.partner'],
      ['res_id', '=', partnerId],
    ];

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model":
                    "ir.attachment", // Le modèle des documents/pièces jointes
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": [
                    "id",
                    "name",
                    "res_model",
                    "res_id",
                    "mimetype",
                    "create_date",
                  ],
                },
              },
              "id": 6,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          // Note: ir.attachment a une structure différente, il faudra peut-être l'adapter
          // Pour l'instant, on utilise un modèle simplifié VehicleDocument
          final documents = raw.map((e) {
            final cleaned = _cleanSilDocJson(
              Map<String, dynamic>.from(e as Map),
            );
            return VehicleDocument.fromJson(cleaned);
          }).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final document in documents) {
              await db.upsertDocumentByServerId(document.toCompanion());
            }
            print('✅ ${documents.length} document(s) sauvegardé(s) localement');
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des documents: $e');
          }

          return documents;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des documents: $e');
      return [];
    }
  }

  /// Récupérer les documents (sil.document) liés à un véhicule donné
  Future<List<VehicleDocument>> getVehicleSilDocuments(int vehicleId) async {
    if (!isAuthenticated) return [];
    try {
      print('[getVehicleSilDocuments] vehicleId=$vehicleId');
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.document",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [
                    ["vehicle_id", "=", vehicleId],
                  ],
                  "fields": [
                    "id",
                    "name",
                    "type_document",
                    "status",
                    "date_emission",
                    "date_expiration",
                    "vehicle_id",
                    "nom_fichier",
                  ],
                  "order": "date_expiration desc, name asc",
                },
              },
              "id": 77,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List list = data['result'] as List;
          print('[getVehicleSilDocuments] result count=${list.length}');
          return list.map((e) {
            final cleaned = _cleanSilDocJson(
              Map<String, dynamic>.from(e as Map),
            );
            return VehicleDocument.fromJson(cleaned);
          }).toList();
        }
      } else {
        print('[getVehicleSilDocuments] HTTP ${response.statusCode}');
      }
      return [];
    } catch (e) {
      print('❌ Erreur getVehicleSilDocuments: $e');
      return [];
    }
  }

  /// Normalise le JSON de sil.document pour éviter les `false` Odoo qui cassent le parsing
  Map<String, dynamic> _cleanSilDocJson(Map<String, dynamic> src) {
    final m = Map<String, dynamic>.from(src);
    // name (String requis)
    final name = m['name'];
    m['name'] = (name == null || name == false) ? '' : name.toString();
    // type_document (String?)
    final td = m['type_document'];
    m['type_document'] = (td == null || td == false) ? null : td.toString();
    // status (String?)
    final st = m['status'];
    m['status'] = (st == null || st == false) ? null : st.toString();
    // dates (String?) => si false -> null
    final de = m['date_emission'];
    m['date_emission'] = (de == null || de == false) ? null : de.toString();
    final dx = m['date_expiration'];
    m['date_expiration'] = (dx == null || dx == false) ? null : dx.toString();
    // vehicle_id: laisser tel quel (List ou false), le fromJson gère la List
    return m;
  }

  /// Récupérer les pièces jointes (ir.attachment) liées à un véhicule
  Future<List<Map<String, dynamic>>> getVehicleAttachments(
    int vehicleId,
  ) async {
    if (!isAuthenticated) return [];
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "ir.attachment",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [
                    ["res_model", "=", "fleet.vehicle"],
                    ["res_id", "=", vehicleId],
                  ],
                  "fields": ["id", "name", "mimetype", "create_date"],
                  "order": "create_date desc, name asc",
                },
              },
              "id": 78,
            }),
          )
          .timeout(const Duration(seconds: 20));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List list = data['result'] as List;
          print('[getVehicleAttachments] result count=${list.length}');
          return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
        }
      } else {
        print('[getVehicleAttachments] HTTP ${response.statusCode}');
      }
      return [];
    } catch (e) {
      print('❌ Erreur getVehicleAttachments: $e');
      return [];
    }
  }

  /// Fallback: récupérer les documents via la relation One2many sur fleet.vehicle
  Future<List<VehicleDocument>> getVehicleSilDocumentsFromVehicle(
    int vehicleId,
  ) async {
    if (!isAuthenticated) return [];
    try {
      print('[getVehicleSilDocumentsFromVehicle] vehicleId=$vehicleId');
      final respIds = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "fleet.vehicle",
                "method": "read",
                "args": [
                  [vehicleId],
                  ["sil_document_ids"],
                ],
                "kwargs": {},
              },
              "id": 79,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (respIds.statusCode != 200) {
        print(
          '[getVehicleSilDocumentsFromVehicle] HTTP ${respIds.statusCode} on read',
        );
        return [];
      }
      final idsData = jsonDecode(respIds.body);
      if (idsData['result'] == null ||
          idsData['result'] is! List ||
          (idsData['result'] as List).isEmpty) {
        return [];
      }
      final List first = idsData['result'] as List;
      final List docIds = (first.first['sil_document_ids'] as List?) ?? [];
      print('[getVehicleSilDocumentsFromVehicle] ids=${docIds.length}');
      if (docIds.isEmpty) return [];

      final respDocs = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.document",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [
                    ["id", "in", docIds],
                  ],
                  "fields": [
                    "id",
                    "name",
                    "type_document",
                    "status",
                    "date_emission",
                    "date_expiration",
                    "vehicle_id",
                    "nom_fichier",
                  ],
                  "order": "date_expiration desc, name asc",
                },
              },
              "id": 80,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (respDocs.statusCode == 200) {
        final docsData = jsonDecode(respDocs.body);
        if (docsData['result'] != null) {
          final List list = docsData['result'] as List;
          print(
            '[getVehicleSilDocumentsFromVehicle] result count=${list.length}',
          );
          return list
              .map(
                (e) => VehicleDocument.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ),
              )
              .toList();
        }
      } else {
        print(
          '[getVehicleSilDocumentsFromVehicle] HTTP ${respDocs.statusCode} on docs',
        );
      }
      return [];
    } catch (e) {
      print('❌ Erreur getVehicleSilDocumentsFromVehicle: $e');
      return [];
    }
  }

  /// Créer une dépense
  Future<bool> createDepense(Depense depense) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [createDepense] userId est null, impossible de créer la dépense',
      );
      throw Exception('userId non défini');
    }
    try {
      print("[createDepense] Session id $_sessionId");
      print("[createDepense] User id $_userId");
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
            'args': [
              {
                'voyage_id': depense.voyageId,
                'vehicle_id': depense.vehicleId,
                'type_depense': depense.typeDepense.name,
                'date_depense': depense.dateDepense.toIso8601String(),
                'montant_ht': depense.montantHt,
                'description': depense.description,
                if (depense.litreCarburant != null)
                  'quantite': depense.litreCarburant,
                if (depense.litreCarburant != null) 'unite': 'litre',
                if (depense.odometreCarburant != null)
                  'odometre': depense.odometreCarburant?.toDouble(),
                'observations': depense.observations,
              },
            ],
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
      print('[createDepense] ❌ Erreur lors de la création de la dépense: $e');
      return false;
    }
  }

  /// Appeler une action sur un incident (traiter, résoudre, fermer)
  Future<bool> callIncidentAction(int incidentId, String actionName) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [callIncidentAction] userId est null, impossible d\'appeler l\'action',
      );
      throw Exception('userId non défini');
    }
    try {
      print(
        "[callIncidentAction] Action: $actionName, Incident ID: $incidentId",
      );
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
            'method': actionName,
            'args': [
              [incidentId],
            ],
            'kwargs': {},
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['error'] != null) {
          print('[callIncidentAction] ❌ Erreur: ${data['error']}');
          return false;
        }
        return data['result'] != null;
      }
      print(
        '[callIncidentAction] ❌ HTTP ${response.statusCode}: ${response.body}',
      );
      return false;
    } catch (e) {
      print('[callIncidentAction] ❌ Erreur lors de l\'appel de l\'action: $e');
      return false;
    }
  }

  /// Traiter un incident (signale → en_cours)
  Future<bool> traiterIncident(int incidentId) async {
    return await callIncidentAction(incidentId, 'action_traiter');
  }

  /// Résoudre un incident (en_cours → resolu)
  Future<bool> resoudreIncident(int incidentId) async {
    return await callIncidentAction(incidentId, 'action_resoudre');
  }

  /// Fermer un incident (resolu → ferme)
  Future<bool> fermerIncident(int incidentId) async {
    return await callIncidentAction(incidentId, 'action_fermer');
  }

  /// Créer un incident + uploader médias
  Future<bool> createIncident(
      Incident incident, {
        List<MediaFile>? photos,
        List<MediaFile>? videos,
      }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) throw Exception('userId non défini');

    try {
      // =========================================================
      // 1️⃣ VALIDATION DES DONNÉES
      // =========================================================
      // Un incident doit être lié soit à un voyage soit à un véhicule
      if (incident.voyageId == null && incident.vehicleId == null) {
        debugPrint('❌ Incident doit être lié à un voyage ou un véhicule');
        return false;
      }

      // =========================================================
      // 2️⃣ PAYLOAD INCIDENT
      // =========================================================
      final Map<String, dynamic> vals = {
        // Voyage et Véhicule - au moins un des deux est requis
        if (incident.voyageId != null) 'voyage_id': incident.voyageId,
        if (incident.vehicleId != null) 'vehicle_id': incident.vehicleId,
        
        // Champs obligatoires
        'type_incident': incident.typeIncident.name,
        'gravite': incident.gravite.name,
        'date_incident': formatOdooDate(incident.dateIncident),
        'description': incident.description,
      };

      // Ajouter les champs optionnels s'ils sont remplis
      if (incident.hasLocation &&
          incident.latitude != 0.0 &&
          incident.longitude != 0.0) {
        vals['latitude'] = incident.latitude;
        vals['longitude'] = incident.longitude;
        vals['coordonnees_gps'] =
        '${incident.latitude},${incident.longitude}';
      }

      if (incident.lieuIncident?.isNotEmpty == true) {
        vals['lieu_incident'] = incident.lieuIncident;
      }

      if (incident.observations?.isNotEmpty == true) {
        vals['observations'] = incident.observations;
      }

      // =========================================================
      // 3️⃣ CREATE INCIDENT
      // =========================================================
      debugPrint('📡 Envoi incident à Odoo avec payload: $vals');
      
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
            'args': [vals],
            'kwargs': {},  // 👈 FIX: Add empty kwargs
          },
          'id': 1,
        }),
      ).timeout(_httpTimeout);

      if (response.statusCode != 200) {
        debugPrint('❌ HTTP Error: ${response.statusCode}');
        debugPrint('Response: ${response.body}');
        return false;
      }

      final data = jsonDecode(response.body);

      // Vérifier les erreurs Odoo JSON-RPC
      if (data['error'] != null) {
        final err = data['error'];
        // Log complet pour diagnostic (inclut traceback serveur si présent)
        try {
          debugPrint('❌ Erreur create incident (raw): ${jsonEncode(err)}');
        } catch (_) {
          debugPrint('❌ Erreur create incident (raw non-serializable): $err');
        }
        if (err is Map && err['data'] != null && err['data']['debug'] != null) {
          try {
            final debugTrace = err['data']['debug'] as String;
            debugPrint('[createIncident][ODOO DEBUG TRACE]');
            for (final line in debugTrace.split('\n')) {
              debugPrint(line);
            }
          } catch (_) {
            // ignore
          }
        }
        final errorMsg = _formatOdooJsonRpcError(err);
        debugPrint('❌ Erreur create incident: $errorMsg');
        return false;
      }

      // Vérifier que result est présent et valide
      if (data['result'] == null) {
        debugPrint('❌ Erreur: Odoo n\'a pas retourné d\'ID incident');
        return false;
      }

      final int incidentId = data['result'];
      debugPrint('✅ Incident créé ID = $incidentId');

      // =========================================================
      // 4️⃣ UPLOAD PHOTOS/VIDÉOS EN TANT QUE PIÈCES JOINTES
      // =========================================================
      // Les photos/vidéos sont uploadées comme ir.attachment
      // Ils sont automatiquement récupérés par les champs photo_ids et video_ids
      // (via les domaines qui filtrent sur mimetype='image' ou 'video')
      if (photos != null && photos.isNotEmpty) {
        debugPrint('📤 [INCIDENT] Upload ${photos.length} photo(s) vers Odoo...');
        for (final photo in photos) {
          try {
            await _uploadAttachment(
              resId: incidentId,
              file: photo,
              mimetype: photo.mimetype.isNotEmpty ? photo.mimetype : 'image/jpeg',
            );
          } catch (e) {
            debugPrint('⚠️ Erreur upload photo: $e');
          }
        }
      }

      if (videos != null && videos.isNotEmpty) {
        debugPrint('📤 [INCIDENT] Upload ${videos.length} vidéo(s) vers Odoo...');
        for (final video in videos) {
          try {
            await _uploadAttachment(
              resId: incidentId,
              file: video,
              mimetype: video.mimetype.isNotEmpty ? video.mimetype : 'video/mp4',
            );
          } catch (e) {
            debugPrint('⚠️ Erreur upload vidéo: $e');
          }
        }
      }

      return true;
    } catch (e, s) {
      debugPrint('❌ [INCIDENT] Erreur createIncident: $e');
      debugPrint(s.toString());
      return false;
    }
  }

  Future<void> _uploadAttachment({
    required int resId,
    required MediaFile file,
    required String mimetype,
  }) async {
    /// 📎 Upload une pièce jointe (photo/vidéo) à un incident Odoo
    /// Chaque fichier crée une entrée ir.attachment liée à l'incident
    /// Cela remplit automatiquement les champs photo_ids et video_ids via les domaines
    final payload = {
      'name': file.fileName,
      'datas': base64Encode(file.bytes),
      'res_model': 'sil.incident',
      'res_id': resId,
      'mimetype': mimetype,
    };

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
          'model': 'ir.attachment',
          'method': 'create',
          'args': [payload],
          'kwargs': {},  // 👈 FIX: Add empty kwargs
        },
        'id': 2,
      }),
    );

    print('📎 Upload attachment response: ${response.body}');
  }

  /// Démarrer un voyage
  Future<bool> startVoyage(int voyageId, int compteurDepart) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [startVoyage] userId est null, impossible de démarrer le voyage',
      );
      throw Exception('userId non défini');
    }
    try {
      print("[startVoyage] Session id $_sessionId");
      print("[startVoyage] User id $_userId");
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
            'args': [
              [voyageId],
              {
                'status': 'en_cours',
                'date_depart_reelle': DateTime.now().toIso8601String(),
                'compteur_depart': compteurDepart,
              },
            ],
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
      print('[startVoyage] ❌ Erreur lors du démarrage du voyage: $e');
      return false;
    }
  }

  /// Terminer un voyage
  Future<bool> finishVoyage(int voyageId, int compteurRetour) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [finishVoyage] userId est null, impossible de terminer le voyage',
      );
      throw Exception('userId non défini');
    }
    try {
      print("[finishVoyage] Session id $_sessionId");
      print("[finishVoyage] User id $_userId");
      print(
        "[finishVoyage] Voyage ID: $voyageId, Odomètre retour: $compteurRetour",
      );

      // 1) appeler l'action serveur assurant la transition correcte (si elle existe)
      // Note: action_terminer pourrait ne pas exister, on essaie d'abord avec write directement
      final dateArrivee = DateFormat(
        'yyyy-MM-dd HH:mm:ss',
      ).format(DateTime.now());
      final writeVals = <String, dynamic>{
        'status': 'termine',
        'date_arrivee_reelle': dateArrivee,
        'compteur_retour': compteurRetour,
      };

      final writePayload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': 'sil.voyage',
          'method': 'write',
          'args': [
            [voyageId],
            writeVals,
          ],
          'kwargs': {},
        },
        'id': 5,
      };
      print('[finishVoyage] Appel write...');
      print('[finishVoyage] Payload: ${jsonEncode(writePayload)}');
      print('[finishVoyage] URL: $_baseUrl/web/dataset/call_kw');

      http.Response respWrite;
      try {
        print('[finishVoyage] ⏳ Envoi de la requête HTTP...');
        respWrite = await http
            .post(
              Uri.parse('$_baseUrl/web/dataset/call_kw'),
              headers: {
                'Content-Type': 'application/json',
                'Cookie': 'session_id=$_sessionId',
              },
              body: jsonEncode(writePayload),
            )
            .timeout(const Duration(seconds: 30));
        print('[finishVoyage] ✅ Réponse HTTP reçue');
      } catch (e, stackTrace) {
        print('[finishVoyage] ❌ Erreur lors de l\'appel HTTP: $e');
        print('[finishVoyage] Type d\'erreur: ${e.runtimeType}');
        print('[finishVoyage] StackTrace: $stackTrace');
        if (e is TimeoutException) {
          print('[finishVoyage] ⏱️ Timeout après 30 secondes');
        } else if (e.toString().contains('ClientException') ||
            e.toString().contains('Connection closed')) {
          print('[finishVoyage] 🔌 Connection fermée pendant la réception');
        }
        return false;
      }

      print('[finishVoyage] HTTP Status: ${respWrite.statusCode}');
      print('[finishVoyage] Response headers: ${respWrite.headers}');
      print('[finishVoyage] Response body length: ${respWrite.body.length}');

      if (respWrite.statusCode == 200) {
        try {
          final writeData = jsonDecode(respWrite.body);
          print('[finishVoyage] Response data: ${jsonEncode(writeData)}');
          if (writeData['error'] != null) {
            final error = writeData['error'];
            print('[finishVoyage] ❌ Erreur Odoo détectée');
            print('[finishVoyage] Code: ${error['code']}');
            print('[finishVoyage] Message: ${error['message']}');

            // Extraire le message d'erreur détaillé si disponible
            if (error['data'] != null) {
              final data = error['data'];
              print('[finishVoyage] Type d\'erreur: ${data['name']}');
              if (data['message'] != null) {
                print(
                  '[finishVoyage] 📝 Message d\'erreur Odoo: ${data['message']}',
                );
              }
              if (data['debug'] != null) {
                final debug = data['debug'] as String;
                final lines = debug.split('\n');
                if (lines.isNotEmpty) {
                  final lastLine = lines.last.trim();
                  if (lastLine.isNotEmpty && !lastLine.startsWith('File')) {
                    print(
                      '[finishVoyage] 📝 Dernière ligne traceback: $lastLine',
                    );
                  }
                }
                print('[finishVoyage] 🔍 Debug (premières lignes):');
                for (int i = 0; i < lines.length && i < 20; i++) {
                  print('[finishVoyage]   ${lines[i]}');
                }
              }
            }
            return false;
          }
          final result = writeData['result'] == true;
          print('[finishVoyage] ✅ write réussi, result: $result');
          return result;
        } catch (e) {
          print('[finishVoyage] ⚠️ Erreur parsing response: $e');
          print('[finishVoyage] Raw body: ${respWrite.body}');
          return false;
        }
      } else {
        print('[finishVoyage] ❌ Status code non-200: ${respWrite.statusCode}');
        print('[finishVoyage] Response body: ${respWrite.body}');
        return false;
      }
    } catch (e, stackTrace) {
      print('[finishVoyage] ❌ Erreur lors de la finalisation du voyage: $e');
      print('[finishVoyage] StackTrace: $stackTrace');
      return false;
    }
  }

  /// Marquer l'arrivée d'un voyage (status: arrivee) puis mettre à jour l'odomètre
  Future<bool> arriveeVoyage(int voyageId, int odometreArrivee) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [arriveeVoyage] userId est null, impossible de marquer l\'arrivée',
      );
      throw Exception('userId non défini');
    }
    try {
      print("[arriveeVoyage] Session id $_sessionId");
      print("[arriveeVoyage] User id $_userId");
      print("[arriveeVoyage] Voyage ID: $voyageId, Odomètre: $odometreArrivee");

      // 1) appeler l'action serveur assurant la transition correcte
      final actionPayload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': 'sil.voyage',
          'method': 'action_arrivee',
          'args': [
            [voyageId],
          ],
          'kwargs': {},
        },
        'id': 1,
      };
      print('[arriveeVoyage][1] Appel action_arrivee...');
      print('[arriveeVoyage][1] Payload: ${jsonEncode(actionPayload)}');
      print('[arriveeVoyage][1] URL: $_baseUrl/web/dataset/call_kw');

      http.Response? respAction;
      bool httpError = false;
      try {
        print('[arriveeVoyage][1] ⏳ Envoi de la requête HTTP...');
        respAction = await http
            .post(
              Uri.parse('$_baseUrl/web/dataset/call_kw'),
              headers: {
                'Content-Type': 'application/json',
                'Cookie': 'session_id=$_sessionId',
              },
              body: jsonEncode(actionPayload),
            )
            .timeout(const Duration(seconds: 30));
        print('[arriveeVoyage][1] ✅ Réponse HTTP reçue');
      } catch (e, stackTrace) {
        print('[arriveeVoyage][1] ❌ Erreur lors de l\'appel HTTP: $e');
        print('[arriveeVoyage][1] Type d\'erreur: ${e.runtimeType}');
        print('[arriveeVoyage][1] StackTrace: $stackTrace');
        httpError = true;
        if (e is TimeoutException) {
          print('[arriveeVoyage][1] ⏱️ Timeout après 30 secondes');
          print(
            '[arriveeVoyage][1] ⚠️ On continue avec le write malgré le timeout',
          );
        } else if (e.toString().contains('ClientException') ||
            e.toString().contains('Connection closed')) {
          print('[arriveeVoyage][1] 🔌 Connection fermée pendant la réception');
          print(
            '[arriveeVoyage][1] ⚠️ On continue avec le write malgré la fermeture de connexion',
          );
        } else {
          // Pour les autres erreurs, on relance l'exception
          rethrow;
        }
      }

      // Si erreur HTTP, on passe directement au write
      if (httpError) {
        print(
          '[arriveeVoyage][1] ⚠️ Erreur HTTP, on passe directement au write',
        );
        // On saute le traitement de la réponse et on continue avec le write
        // actionArriveeSuccess restera false
      } else {
        print('[arriveeVoyage][1] HTTP Status: ${respAction!.statusCode}');
        print('[arriveeVoyage][1] Response headers: ${respAction.headers}');
        print(
          '[arriveeVoyage][1] Response body length: ${respAction.body.length}',
        );

        if (respAction.statusCode != 200) {
          print(
            '[arriveeVoyage][1] ❌ Status code non-200: ${respAction.statusCode}',
          );
          print('[arriveeVoyage][1] Response body: ${respAction.body}');
          // On continue quand même avec le write
          print(
            '[arriveeVoyage][1] ⚠️ On continue avec le write malgré le status code non-200',
          );
        }
      }

      bool actionArriveeSuccess = false;
      if (!httpError && respAction != null) {
        try {
          final actionData = jsonDecode(respAction.body);
          print('[arriveeVoyage][1] Response data: ${jsonEncode(actionData)}');
          if (actionData['error'] != null) {
            final error = actionData['error'];
            print('[arriveeVoyage][1] ❌ Erreur Odoo détectée');
            print('[arriveeVoyage][1] Code: ${error['code']}');
            print('[arriveeVoyage][1] Message: ${error['message']}');

            // Extraire le message d'erreur détaillé si disponible
            String? errorMessage;
            if (error['data'] != null) {
              final data = error['data'];
              print('[arriveeVoyage][1] Type d\'erreur: ${data['name']}');
              if (data['message'] != null) {
                errorMessage = data['message'] as String;
                print(
                  '[arriveeVoyage][1] 📝 Message d\'erreur Odoo: $errorMessage',
                );
              }
              if (data['debug'] != null) {
                final debug = data['debug'] as String;
                // Extraire la dernière ligne du traceback qui contient souvent le message
                final lines = debug.split('\n');
                if (lines.isNotEmpty) {
                  final lastLine = lines.last.trim();
                  if (lastLine.isNotEmpty && !lastLine.startsWith('File')) {
                    print(
                      '[arriveeVoyage][1] 📝 Dernière ligne traceback: $lastLine',
                    );
                  }
                }
                // Afficher les 20 premières lignes du debug pour voir le contexte
                print('[arriveeVoyage][1] 🔍 Debug (premières lignes):');
                for (int i = 0; i < lines.length && i < 20; i++) {
                  print('[arriveeVoyage][1]   ${lines[i]}');
                }
              }
            }

            // Détecter les erreurs non-critiques (email manquant, colonne manquante, etc.)
            bool isNonCriticalError = false;
            if (errorMessage != null) {
              // Erreur d'email manquant
              if (errorMessage.contains('adresse e-mail') &&
                  errorMessage.contains('expéditeur')) {
                print(
                  '[arriveeVoyage][1] ⚠️ Erreur email non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
              // Erreur de colonne manquante dans la base de données
              else if (errorMessage.contains('does not exist') ||
                  errorMessage.contains('UndefinedColumn') ||
                  (errorMessage.contains('column') &&
                      errorMessage.contains('does not exist'))) {
                print(
                  '[arriveeVoyage][1] ⚠️ Erreur de colonne manquante non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
            }
            // Vérifier aussi le type d'erreur (psycopg2.errors.UndefinedColumn)
            if (!isNonCriticalError && error['data'] != null) {
              final data = error['data'];
              final errorName = data['name'] as String?;
              if (errorName != null &&
                  (errorName.contains('UndefinedColumn') ||
                      errorName.contains('psycopg2'))) {
                print(
                  '[arriveeVoyage][1] ⚠️ Erreur de base de données non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
            }

            if (isNonCriticalError) {
              actionArriveeSuccess =
                  false; // On marque comme échec mais on continue
            } else {
              // Pour les autres erreurs, on arrête
              print(
                '[arriveeVoyage][1] ❌ Erreur critique, arrêt de la procédure',
              );
              return false;
            }
          } else {
            actionArriveeSuccess = true;
            print('[arriveeVoyage][1] ✅ action_arrivee réussie');
          }
        } catch (e) {
          print('[arriveeVoyage][1] ⚠️ Erreur parsing response: $e');
          print('[arriveeVoyage][1] Raw body: ${respAction.body}');
          // En cas d'erreur de parsing, on continue quand même avec le write
          actionArriveeSuccess = false;
        }
      }

      // 2) mettre à jour les champs informatifs (odomètre/date si besoin)
      // On continue même si action_arrivee a échoué (erreur email non-critique)
      if (!actionArriveeSuccess) {
        print(
          '[arriveeVoyage] ⚠️ action_arrivee a échoué, mais on continue avec le write pour mettre à jour le statut',
        );
      }
      final dateArrivee = DateFormat(
        'yyyy-MM-dd HH:mm:ss',
      ).format(DateTime.now());
      final writeVals = <String, dynamic>{
        'date_arrivee_reelle': dateArrivee,
        'compteur_retour': odometreArrivee,
      };

      // Si action_arrivee a échoué, on essaie de mettre à jour le statut directement
      if (!actionArriveeSuccess) {
        writeVals['status'] = 'arrivee';
        print(
          '[arriveeVoyage][2] ⚠️ Ajout du statut "arrivee" dans le write car action_arrivee a échoué',
        );
      }

      final writePayload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': 'sil.voyage',
          'method': 'write',
          'args': [
            [voyageId],
            writeVals,
          ],
          'kwargs': {},
        },
        'id': 2,
      };
      print('[arriveeVoyage][2] Appel write...');
      print('[arriveeVoyage][2] Payload: ${jsonEncode(writePayload)}');
      print('[arriveeVoyage][2] URL: $_baseUrl/web/dataset/call_kw');

      http.Response? respWrite;
      try {
        print('[arriveeVoyage][2] ⏳ Envoi de la requête HTTP...');
        respWrite = await http
            .post(
              Uri.parse('$_baseUrl/web/dataset/call_kw'),
              headers: {
                'Content-Type': 'application/json',
                'Cookie': 'session_id=$_sessionId',
              },
              body: jsonEncode(writePayload),
            )
            .timeout(const Duration(seconds: 30));
        print('[arriveeVoyage][2] ✅ Réponse HTTP reçue');
      } catch (e, stackTrace) {
        print('[arriveeVoyage][2] ❌ Erreur lors de l\'appel HTTP: $e');
        print('[arriveeVoyage][2] Type d\'erreur: ${e.runtimeType}');
        print('[arriveeVoyage][2] StackTrace: $stackTrace');
        if (e is TimeoutException) {
          print('[arriveeVoyage][2] ⏱️ Timeout après 30 secondes');
        } else if (e.toString().contains('ClientException') ||
            e.toString().contains('Connection closed')) {
          print('[arriveeVoyage][2] 🔌 Connection fermée pendant la réception');
        }
        rethrow;
      }

      print('[arriveeVoyage][2] HTTP Status: ${respWrite.statusCode}');
      print('[arriveeVoyage][2] Response headers: ${respWrite.headers}');
      print(
        '[arriveeVoyage][2] Response body length: ${respWrite.body.length}',
      );

      if (respWrite.statusCode == 200) {
        try {
          final writeData = jsonDecode(respWrite.body);
          print('[arriveeVoyage][2] Response data: ${jsonEncode(writeData)}');
          if (writeData['error'] != null) {
            final error = writeData['error'];
            print('[arriveeVoyage][2] ❌ Erreur Odoo détectée');
            print('[arriveeVoyage][2] Code: ${error['code']}');
            print('[arriveeVoyage][2] Message: ${error['message']}');

            // Extraire le message d'erreur détaillé si disponible
            if (error['data'] != null) {
              final data = error['data'];
              print('[arriveeVoyage][2] Type d\'erreur: ${data['name']}');
              if (data['message'] != null) {
                print(
                  '[arriveeVoyage][2] 📝 Message d\'erreur Odoo: ${data['message']}',
                );
              }
              if (data['debug'] != null) {
                final debug = data['debug'] as String;
                final lines = debug.split('\n');
                if (lines.isNotEmpty) {
                  final lastLine = lines.last.trim();
                  if (lastLine.isNotEmpty && !lastLine.startsWith('File')) {
                    print(
                      '[arriveeVoyage][2] 📝 Dernière ligne traceback: $lastLine',
                    );
                  }
                }
                print('[arriveeVoyage][2] 🔍 Debug (premières lignes):');
                for (int i = 0; i < lines.length && i < 20; i++) {
                  print('[arriveeVoyage][2]   ${lines[i]}');
                }
              }
            }
            return false;
          }
          final result = writeData['result'] == true;
          print('[arriveeVoyage][2] ✅ write réussi, result: $result');
          return result;
        } catch (e) {
          print('[arriveeVoyage][2] ⚠️ Erreur parsing response: $e');
          print('[arriveeVoyage][2] Raw body: ${respWrite.body}');
          return false;
        }
      } else {
        print(
          '[arriveeVoyage][2] ❌ Status code non-200: ${respWrite.statusCode}',
        );
        print('[arriveeVoyage][2] Response body: ${respWrite.body}');
        return false;
      }
    } catch (e, stackTrace) {
      print('[arriveeVoyage] ❌ Erreur lors du passage à l\'arrivée: $e');
      print('[arriveeVoyage] StackTrace: $stackTrace');
      if (e is TimeoutException) {
        print('[arriveeVoyage] ⏱️ TimeoutException: ${e.message}');
      } else if (e.toString().contains('ClientException') ||
          e.toString().contains('Connection closed')) {
        print('[arriveeVoyage] 🔌 ClientException/Connection closed détecté');
        print('[arriveeVoyage] Type d\'erreur: ${e.runtimeType}');
      }
      return false;
    }
  }

  /// Passer un voyage en retour
  Future<bool> retourVoyage(int voyageId) async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [retourVoyage] userId est null, impossible de marquer le retour',
      );
      throw Exception('userId non défini');
    }
    try {
      print("[retourVoyage] Session id $_sessionId");
      print("[retourVoyage] User id $_userId");
      print("[retourVoyage] Voyage ID: $voyageId");

      // 1) appeler l'action serveur assurant la transition correcte
      final actionPayload = {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': 'sil.voyage',
          'method': 'action_retour',
          'args': [
            [voyageId],
          ],
          'kwargs': {},
        },
        'id': 3,
      };
      print('[retourVoyage][1] Appel action_retour...');
      print('[retourVoyage][1] Payload: ${jsonEncode(actionPayload)}');
      print('[retourVoyage][1] URL: $_baseUrl/web/dataset/call_kw');

      http.Response? respAction;
      bool httpError = false;
      try {
        print('[retourVoyage][1] ⏳ Envoi de la requête HTTP...');
        respAction = await http
            .post(
              Uri.parse('$_baseUrl/web/dataset/call_kw'),
              headers: {
                'Content-Type': 'application/json',
                'Cookie': 'session_id=$_sessionId',
              },
              body: jsonEncode(actionPayload),
            )
            .timeout(const Duration(seconds: 30));
        print('[retourVoyage][1] ✅ Réponse HTTP reçue');
      } catch (e, stackTrace) {
        print('[retourVoyage][1] ❌ Erreur lors de l\'appel HTTP: $e');
        print('[retourVoyage][1] Type d\'erreur: ${e.runtimeType}');
        print('[retourVoyage][1] StackTrace: $stackTrace');
        httpError = true;
        if (e is TimeoutException) {
          print('[retourVoyage][1] ⏱️ Timeout après 30 secondes');
          print(
            '[retourVoyage][1] ⚠️ On continue avec le write malgré le timeout',
          );
        } else if (e.toString().contains('ClientException') ||
            e.toString().contains('Connection closed')) {
          print('[retourVoyage][1] 🔌 Connection fermée pendant la réception');
          print(
            '[retourVoyage][1] ⚠️ On continue avec le write malgré la fermeture de connexion',
          );
        } else {
          rethrow;
        }
      }

      // Si erreur HTTP, on passe directement au write
      if (httpError) {
        print(
          '[retourVoyage][1] ⚠️ Erreur HTTP, on passe directement au write',
        );
      } else {
        print('[retourVoyage][1] HTTP Status: ${respAction!.statusCode}');
        print('[retourVoyage][1] Response headers: ${respAction.headers}');
        print(
          '[retourVoyage][1] Response body length: ${respAction.body.length}',
        );

        if (respAction.statusCode != 200) {
          print(
            '[retourVoyage][1] ❌ Status code non-200: ${respAction.statusCode}',
          );
          print('[retourVoyage][1] Response body: ${respAction.body}');
          print(
            '[retourVoyage][1] ⚠️ On continue avec le write malgré le status code non-200',
          );
        }
      }

      bool actionRetourSuccess = false;
      if (!httpError && respAction != null) {
        try {
          final actionData = jsonDecode(respAction.body);
          print('[retourVoyage][1] Response data: ${jsonEncode(actionData)}');
          if (actionData['error'] != null) {
            final error = actionData['error'];
            print('[retourVoyage][1] ❌ Erreur Odoo détectée');
            print('[retourVoyage][1] Code: ${error['code']}');
            print('[retourVoyage][1] Message: ${error['message']}');

            String? errorMessage;
            if (error['data'] != null) {
              final data = error['data'];
              print('[retourVoyage][1] Type d\'erreur: ${data['name']}');
              if (data['message'] != null) {
                errorMessage = data['message'] as String;
                print(
                  '[retourVoyage][1] 📝 Message d\'erreur Odoo: $errorMessage',
                );
              }
            }

            // Détecter les erreurs non-critiques (email manquant, colonne manquante, etc.)
            bool isNonCriticalError = false;
            if (errorMessage != null) {
              // Erreur d'email manquant
              if (errorMessage.contains('adresse e-mail') &&
                  errorMessage.contains('expéditeur')) {
                print(
                  '[retourVoyage][1] ⚠️ Erreur email non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
              // Erreur de colonne manquante dans la base de données
              else if (errorMessage.contains('does not exist') ||
                  errorMessage.contains('UndefinedColumn') ||
                  (errorMessage.contains('column') &&
                      errorMessage.contains('does not exist'))) {
                print(
                  '[retourVoyage][1] ⚠️ Erreur de colonne manquante non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
            }
            // Vérifier aussi le type d'erreur (psycopg2.errors.UndefinedColumn)
            if (!isNonCriticalError && error['data'] != null) {
              final data = error['data'];
              final errorName = data['name'] as String?;
              if (errorName != null &&
                  (errorName.contains('UndefinedColumn') ||
                      errorName.contains('psycopg2'))) {
                print(
                  '[retourVoyage][1] ⚠️ Erreur de base de données non-critique, on continue avec le write',
                );
                isNonCriticalError = true;
              }
            }

            if (isNonCriticalError) {
              actionRetourSuccess = false;
            } else {
              print(
                '[retourVoyage][1] ❌ Erreur critique, arrêt de la procédure',
              );
              return false;
            }
          } else {
            actionRetourSuccess = true;
            print('[retourVoyage][1] ✅ action_retour réussie');
          }
        } catch (e) {
          print('[retourVoyage][1] ⚠️ Erreur parsing response: $e');
          print('[retourVoyage][1] Raw body: ${respAction.body}');
          actionRetourSuccess = false;
        }
      }

      // 2) mettre à jour le statut si action_retour a échoué
      if (!actionRetourSuccess) {
        print(
          '[retourVoyage] ⚠️ action_retour a échoué, mais on continue avec le write pour mettre à jour le statut',
        );
        final writeVals = <String, dynamic>{'status': 'retour'};

        final writePayload = {
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'model': 'sil.voyage',
            'method': 'write',
            'args': [
              [voyageId],
              writeVals,
            ],
            'kwargs': {},
          },
          'id': 4,
        };
        print('[retourVoyage][2] Appel write...');
        print('[retourVoyage][2] Payload: ${jsonEncode(writePayload)}');
        print('[retourVoyage][2] URL: $_baseUrl/web/dataset/call_kw');

        http.Response respWrite;
        try {
          print('[retourVoyage][2] ⏳ Envoi de la requête HTTP...');
          respWrite = await http
              .post(
                Uri.parse('$_baseUrl/web/dataset/call_kw'),
                headers: {
                  'Content-Type': 'application/json',
                  'Cookie': 'session_id=$_sessionId',
                },
                body: jsonEncode(writePayload),
              )
              .timeout(const Duration(seconds: 30));
          print('[retourVoyage][2] ✅ Réponse HTTP reçue');
        } catch (e, stackTrace) {
          print('[retourVoyage][2] ❌ Erreur lors de l\'appel HTTP: $e');
          print('[retourVoyage][2] Type d\'erreur: ${e.runtimeType}');
          print('[retourVoyage][2] StackTrace: $stackTrace');
          return false;
        }

        print('[retourVoyage][2] HTTP Status: ${respWrite.statusCode}');
        if (respWrite.statusCode == 200) {
          try {
            final writeData = jsonDecode(respWrite.body);
            print('[retourVoyage][2] Response data: ${jsonEncode(writeData)}');
            if (writeData['error'] != null) {
              print('[retourVoyage][2] ❌ Erreur Odoo: ${writeData['error']}');
              return false;
            }
            final result = writeData['result'] == true;
            print('[retourVoyage][2] ✅ write réussi, result: $result');
            return result;
          } catch (e) {
            print('[retourVoyage][2] ⚠️ Erreur parsing response: $e');
            return false;
          }
        } else {
          print(
            '[retourVoyage][2] ❌ Status code non-200: ${respWrite.statusCode}',
          );
          return false;
        }
      }

      return actionRetourSuccess;
    } catch (e, stackTrace) {
      print('[retourVoyage] ❌ Erreur lors du passage au retour: $e');
      print('[retourVoyage] StackTrace: $stackTrace');
      return false;
    }
  }

  /// Récupérer les plannings
  Future<List<Map<String, dynamic>>> getPlannings() async {
    if (!isAuthenticated) throw Exception('Non authentifié');
    if (_userId == null) {
      print(
        '❌ [getPlannings] userId est null, impossible de récupérer les plannings',
      );
      throw Exception('userId non défini');
    }
    try {
      // Récupérer d'abord le partner_id
      final partnerId = await getUserPartnerId();
      if (partnerId == null) {
        print('⚠️ Impossible de récupérer le partner_id de l\'utilisateur');
        return [];
      }
      print("[getPlannings] Session id $_sessionId");
      print("[getPlannings] User id $_userId");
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
              'domain': [
                ['chauffeur_id', '=', partnerId],
              ],
              'fields': [
                'id',
                'name',
                'date_debut',
                'date_fin',
                'status',
                'vehicle_id',
                'chauffeur_id',
                'description',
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
      print(
        '[getPlannings] ❌ Erreur lors de la récupération des plannings: $e',
      );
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
            'args': [
              [planningId],
              {
                'status': 'en_cours',
                'date_debut': DateTime.now().toIso8601String(),
              },
            ],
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
            'args': [
              {
                'vehicle_id': vehicleId,
                'description': description,
                'service_type_id': typeMaintenance,
                'odometer': kilometrage,
                'date': DateTime.now().toIso8601String(),
                'state': 'draft',
              },
            ],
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

  /// Récupérer les détails de plusieurs véhicules
  Future<List<Vehicle>> getVehicles(List<int> vehicleIds) async {
    if (!isAuthenticated || vehicleIds.isEmpty) return [];

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "fleet.vehicle",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": [],
                  "fields": [
                    "id",
                    "name",
                    "license_plate",
                    "model_id",
                    "driver_id",
                    "odometer",
                    "manager_id",
                    "type_vehicule",
                    "type_carrosserie",
                    "disponibilite",
                    "create_date",
                    "write_date",
                  ],
                  "order": "name asc",
                },
              },
              "id": 7,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List raw = data['result'] as List;
          final vehicles = raw.map((e) => Vehicle.fromJson(e)).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final vehicle in vehicles) {
              await db.upsertVehicleByServerId(vehicle.toCompanion());
            }
            print('✅ ${vehicles.length} véhicule(s) sauvegardé(s) localement');
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des véhicules: $e');
          }

          return vehicles;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des véhicules: $e');
      return [];
    }
  }

  /// Récupérer les incidents depuis Odoo (sil.incident)
  Future<List<Incident>> getIncidents({DateTime? since, List<int>? voyageIds}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final List<dynamic> domain = [];
      if (voyageIds != null && voyageIds.isNotEmpty) {
        domain.add(['voyage_id', 'in', voyageIds]);
      }
      if (since != null) {
        domain.add(['write_date', '>=', _formatOdooDate(since)]);
      }

      print('🔍 [getIncidents] Récupération ${voyageIds != null ? 'pour voyages: $voyageIds' : 'de tous les incidents'}');
      print('🔍 [getIncidents] Domaine: $domain');

      // Demander seulement les champs existants côté serveur pour éviter
      // les erreurs ValueError quand un champ a été supprimé/caché.
      final desiredFields = [
        'id',
        'voyage_id',
        'vehicle_id',
        'chauffeur_id',
        'type_incident',
        'gravite',
        'date_incident',
        'latitude',
        'longitude',
        'description',
        'status',
        'write_date',
        'create_date',
      ];

      final available = await _getModelFields('sil.incident');
      final fieldsToRequest = desiredFields.where((f) => available.contains(f)).toList();

      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.incident",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": fieldsToRequest,
                  "order": "date_incident desc",
                },
              },
              "id": 10,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('🔍 [getIncidents] Réponse Odoo: ${data['result']?.length ?? 0} incident(s)');
        if (data['result'] != null) {
          final List<dynamic> records = data['result'];
          final incidents = records.map((r) {
            final voyageId =
                (r['voyage_id'] is List && (r['voyage_id'] as List).isNotEmpty)
                ? (r['voyage_id'] as List)[0] as int?
                : null;
            final vehicleId =
                (r['vehicle_id'] is List &&
                    (r['vehicle_id'] as List).isNotEmpty)
                ? (r['vehicle_id'] as List)[0] as int?
                : null;
            final dateIncidentStr = r['date_incident'];
            final dateIncident =
                (dateIncidentStr != null && dateIncidentStr is String)
                ? DateTime.tryParse(dateIncidentStr) ?? DateTime.now()
                : DateTime.now();
            final createDateStr = r['create_date'];
            final createDate =
                (createDateStr != null && createDateStr is String)
                ? DateTime.tryParse(createDateStr) ?? DateTime.now()
                : DateTime.now();
            final writeDateStr = r['write_date'];
            final writeDate = (writeDateStr != null && writeDateStr is String)
                ? DateTime.tryParse(writeDateStr) ?? DateTime.now()
                : DateTime.now();

            // Convertir le type d'incident depuis le backend
            final typeStr = r['type_incident'] as String? ?? 'autre';
            final typeIncident = TypesIncident.values.firstWhere(
              (e) => e.name == typeStr,
              orElse: () => TypesIncident.autre,
            );

            // Convertir la gravité depuis le backend
            final graviteStr = r['gravite'] as String? ?? 'modere';
            final gravite = GraviteIncident.values.firstWhere(
              (e) => e.name == graviteStr,
              orElse: () => GraviteIncident.modere,
            );

            // Statut par défaut 'signale' (aligné avec le backend)
            final statusStr = r['status'] as String? ?? 'signale';

            return Incident(
              id: r['id'],
              voyageId: voyageId,
              vehicleId: vehicleId,
              typeIncident: typeIncident,
              gravite: gravite,
              dateIncident: dateIncident,
              latitude: (r['latitude'] as num?)?.toDouble() ?? 0.0,
              longitude: (r['longitude'] as num?)?.toDouble() ?? 0.0,
              description: r['description'] ?? '',
              status: statusStr,
              createdAt: createDate,
              updatedAt: writeDate,
            );
          }).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final incident in incidents) {
              await db.upsertIncidentByServerId(incident.toCompanion());
            }
            print('✅ ${incidents.length} incident(s) sauvegardé(s) localement');
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des incidents: $e');
          }

          return incidents;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur getIncidents: $e');
      return [];
    }
  }


  /// Récupérer les dépenses depuis Odoo (sil.depense)
  Future<List<Depense>> getDepenses({DateTime? since, List<int>? voyageIds}) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      final List<dynamic> domain = [];
      if (voyageIds != null && voyageIds.isNotEmpty) {
        domain.add(['voyage_id', 'in', voyageIds]);
      }
      if (since != null) {
        domain.add(['write_date', '>=', _formatOdooDate(since)]);
      }

      print('🔍 [getDepenses] Récupération ${voyageIds != null ? 'pour voyages: $voyageIds' : 'de toutes les dépenses'}');
      print('🔍 [getDepenses] Domaine: $domain');

      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "sil.depense",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": domain,
                  "fields": [
                    "id",
                    "voyage_id",
                    "vehicle_id",
                    "type_depense",
                    "date_depense",
                    "montant_ht",
                    "description",
                    "status",
                    /*"litre_carburant",*/
                    /*"odometre_carburant",*/
                    "write_date",
                    "create_date",
                  ],
                  "order": "date_depense desc",
                },
              },
              "id": 11,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List<dynamic> records = data['result'];
          final depenses = records.map((r) {
            final voyageId =
                (r['voyage_id'] is List && (r['voyage_id'] as List).isNotEmpty)
                ? (r['voyage_id'] as List)[0] as int?
                : null;
            final vehicleId =
                (r['vehicle_id'] is List &&
                    (r['vehicle_id'] as List).isNotEmpty)
                ? (r['vehicle_id'] as List)[0] as int?
                : null;
            final dateDepenseStr = r['date_depense'];
            final dateDepense =
                (dateDepenseStr != null && dateDepenseStr is String)
                ? DateTime.tryParse(dateDepenseStr) ?? DateTime.now()
                : DateTime.now();
            final createDateStr = r['create_date'];
            final createDate =
                (createDateStr != null && createDateStr is String)
                ? DateTime.tryParse(createDateStr) ?? DateTime.now()
                : DateTime.now();
            final writeDateStr = r['write_date'];
            final writeDate = (writeDateStr != null && writeDateStr is String)
                ? DateTime.tryParse(writeDateStr) ?? DateTime.now()
                : DateTime.now();

            // Convertir la chaîne type_depense en enum
            final typeDepenseStr = r['type_depense'] as String? ?? 'autre';
            final typeDepense = TypesDepense.values.firstWhere(
              (e) => e.name == typeDepenseStr,
              orElse: () => TypesDepense.autre,
            );

            return Depense(
              id: r['id'],
              voyageId: voyageId,
              vehicleId: vehicleId,
              typeDepense: typeDepense,
              dateDepense: dateDepense,
              montantHt: (r['montant_ht'] as num?)?.toDouble() ?? 0.0,
              description: r['description'] ?? '',
              litreCarburant: (r['litre_carburant'] as num?)?.toDouble(),
              odometreCarburant: r['odometre_carburant'],
              status: r['status'] ?? 'a_valider',
              createdAt: createDate,
              updatedAt: writeDate,
            );
          }).toList();

          // Sauvegarder automatiquement en local (principe local-first)
          try {
            final db = SyncService().database;
            for (final depense in depenses) {
              await db.upsertDepenseByServerId(depense.toCompanion());
            }
            print('✅ ${depenses.length} dépense(s) sauvegardée(s) localement');
          } catch (e) {
            print('⚠️ Erreur lors de la sauvegarde locale des dépenses: $e');
          }

          return depenses;
        }
      }
      return [];
    } catch (e) {
      print('❌ Erreur getDepenses: $e');
      return [];
    }
  }

  /// Récupérer les messages (mail.message) depuis Odoo.
  ///
  /// Paramètres optionnels:
  /// - [since]: ne récupérer que les messages créés/modifiés après cette date
  /// - [partnerId]: filtrer par partner_id (expéditeur ou destinataire)
  /// - [modelName]: filtrer par modèle (ex: 'sil.voyage', 'res.partner')
  /// - [resId]: filtrer par res_id (ID de l'enregistrement lié)
  /// - [domain]: domaine Odoo personnalisé pour filtrage avancé
  ///
  /// Retourne une liste de maps contenant les champs: id, author_id, body, date,
  /// model, res_id, subtype_id, message_type, record_name, etc.
  Future<List<Map<String, dynamic>>> getMessages({
    DateTime? since,
    int? partnerId,
    String? modelName,
    int? resId,
    List<dynamic>? domain,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      // Construire le domaine de recherche
      final List<dynamic> searchDomain = domain ?? [];

      if (since != null) {
        searchDomain.add(['date', '>=', _formatOdooDate(since)]);
      }
      if (partnerId != null) {
        searchDomain.add(['author_id', '=', partnerId]);
      }
      if (modelName != null) {
        searchDomain.add(['model', '=', modelName]);
      }
      if (resId != null) {
        searchDomain.add(['res_id', '=', resId]);
      }

      print('[getMessages] Domaine: $searchDomain');

      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode({
              "jsonrpc": "2.0",
              "method": "call",
              "params": {
                "model": "mail.message",
                "method": "search_read",
                "args": [],
                "kwargs": {
                  "domain": searchDomain,
                  "fields": [
                    "id",
                    "author_id",
                    "body",
                    "date",
                    "model",
                    "res_id",
                    "subtype_id",
                    "message_type",
                    "record_name",
                    "email_from",
                    "partner_ids",
                    "attachment_ids",
                  ],
                  "order": "date desc",
                },
              },
              "id": 8,
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['result'] != null) {
          final List<Map<String, dynamic>> msgs =
              List<Map<String, dynamic>>.from(data['result']);
          print('[getMessages] ${msgs.length} message(s) récupéré(s)');
          return msgs;
        }
      }
      print('[getMessages] HTTP ${response.statusCode}: ${response.body}');
      return [];
    } catch (e) {
      print('❌ Erreur lors de la récupération des messages: $e');
      return [];
    }
  }

  /// Poster un message (mail.message) dans Odoo.
  ///
  /// Utilise la méthode `message_post` sur le modèle/enregistrement cible.
  ///
  /// Paramètres:
  /// - [model]: le modèle Odoo cible (ex: 'sil.voyage', 'res.partner')
  /// - [resId]: l'ID de l'enregistrement cible
  /// - [body]: le contenu HTML ou texte du message
  /// - [messageType]: type de message ('comment', 'notification', 'email')
  /// - [subtypeXmlid]: sous-type du message (ex: 'mail.mt_comment', 'mail.mt_note')
  /// - [partnerIds]: liste des partner_ids à notifier
  /// - [attachmentIds]: liste des attachment_ids à joindre
  ///
  /// Retourne l'ID du message créé ou null en cas d'échec.
  Future<int?> postMessage({
    required String model,
    required int resId,
    required String body,
    String messageType = 'comment',
    String? subtypeXmlid,
    List<int>? partnerIds,
    List<int>? attachmentIds,
  }) async {
    if (!isAuthenticated) throw Exception('Non authentifié');

    try {
      // Odoo attend un appel sur un recordset: args = [[resId]], kwargs sans res_id
      final effectiveSubtype = subtypeXmlid ?? 'mail.mt_comment';
      final htmlBody = body.trim().startsWith('<')
          ? body
          : '<p>${body.replaceAll('\n', '<br/>')}</p>';

      // Préparer author/email
      final authorPartnerId = await getUserPartnerId();
      String? emailFrom = await getUserEmail();
      bool _looksValidEmail(String? s) {
        if (s == null) return false;
        final v = s.trim();
        if (v.isEmpty) return false;
        final lower = v.toLowerCase();
        if (lower == 'false' ||
            lower == 'none' ||
            lower == 'null' ||
            lower == '0') {
          return false;
        }
        return v.contains('@');
      }

      if (!_looksValidEmail(emailFrom)) {
        // Fallback minimal si Odoo exige un email_from
        final un = _username ?? 'mobile';
        emailFrom = _looksValidEmail(un) ? un : 'mobile@tms.local';
        print('[postMessage] fallback email_from=$emailFrom');
      }

      // Retry logic + follower fallback
      const int maxRetries = 2;
      int attempt = 0;
      while (attempt <= maxRetries) {
        attempt++;
        final payload = {
          "jsonrpc": "2.0",
          "method": "call",
          "params": {
            "model": model,
            "method": "message_post",
            "args": [
              [resId],
            ],
            "kwargs": {
              "body": htmlBody,
              "message_type": messageType,
              "subtype_xmlid": effectiveSubtype,
              if (authorPartnerId != null) "author_id": authorPartnerId,
              if (_looksValidEmail(emailFrom)) "email_from": emailFrom,
              if (partnerIds != null && partnerIds.isNotEmpty)
                "partner_ids": partnerIds,
              if (attachmentIds != null && attachmentIds.isNotEmpty)
                "attachment_ids": attachmentIds,
            },
          },
          "id": 9,
        };

        print(
          '[postMessage] try#$attempt model=$model resId=$resId len=${body.length} payload=${jsonEncode(payload)}',
        );

        http.Response response;
        try {
          response = await http
              .post(
                Uri.parse('$baseUrl/web/dataset/call_kw'),
                headers: {
                  'Content-Type': 'application/json',
                  'Cookie': 'session_id=$_sessionId',
                },
                body: jsonEncode(payload),
              )
              .timeout(const Duration(seconds: 30));
        } catch (e) {
          print('[postMessage][NETWORK] tentative $attempt: $e');
          if (attempt <= maxRetries) {
            await Future.delayed(Duration(milliseconds: 400 * attempt));
            continue;
          }
          return null;
        }

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['result'] != null) {
            print('[postMessage] OK: ${response.body}');
            return data['result'] as int?;
          }
          if (data['error'] != null) {
            final err = data['error'];
            final code = err['code'];
            final name = err['data']?['name'] ?? err['message'];
            final msg = (err['message'] ?? '').toString();
            final debug = (err['data']?['debug'] ?? '').toString();
            final help = (err['data']?['message'] ?? '').toString();
            print('[postMessage][ERROR] code=$code name=$name');
            print('[postMessage][ERROR] message=$msg');
            if (help.isNotEmpty) {
              print('[postMessage][ERROR] data.message=$help');
            }
            if (debug.isNotEmpty) {
              print('[postMessage][TRACE FULL]\n$debug');
            } else {
              print('[postMessage][RAW ERROR] ${jsonEncode(err)}');
            }

            final lower = ('$name $msg $help').toLowerCase();
            if (lower.contains('follower') ||
                lower.contains('abonn') ||
                lower.contains('suivre')) {
              try {
                final pid = await getUserPartnerId();
                if (pid != null) {
                  final subscribed = await subscribeToRecord(
                    model: model,
                    resId: resId,
                    partnerIds: [pid],
                  );
                  print('[postMessage][SUBSCRIBE] $subscribed');
                  if (subscribed && attempt <= maxRetries) {
                    await Future.delayed(const Duration(milliseconds: 300));
                    continue; // retry after subscribing
                  }
                }
              } catch (e) {
                print('[postMessage][SUBSCRIBE][ERROR] $e');
              }
            }
          }
        } else {
          print('[postMessage] HTTP ${response.statusCode}: ${response.body}');
        }

        if (attempt <= maxRetries) {
          await Future.delayed(Duration(milliseconds: 400 * attempt));
        }
      }

      return null;
    } catch (e) {
      print('❌ Erreur lors de l\'envoi du message: $e');
      return null;
    }
  }

  /// S'abonner à un enregistrement (suivre) pour permettre message_post si requis
  Future<bool> subscribeToRecord({
    required String model,
    required int resId,
    required List<int> partnerIds,
  }) async {
    try {
      final payload = {
        "jsonrpc": "2.0",
        "method": "call",
        "params": {
          "model": model,
          "method": "message_subscribe",
          "args": [
            [resId],
          ],
          "kwargs": {"partner_ids": partnerIds},
        },
        "id": 12,
      };
      print('[subscribeToRecord] $payload');
      final response = await http
          .post(
            Uri.parse('$baseUrl/web/dataset/call_kw'),
            headers: {
              'Content-Type': 'application/json',
              'Cookie': 'session_id=$_sessionId',
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 20));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final ok = data['result'] != null;
        print('[subscribeToRecord] result=$ok body=${response.body}');
        return ok;
      }
      print(
        '[subscribeToRecord] HTTP ${response.statusCode}: ${response.body}',
      );
      return false;
    } catch (e) {
      print('[subscribeToRecord][ERROR] $e');
      return false;
    }
  }
}
