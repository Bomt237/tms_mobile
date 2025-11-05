import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../services/location_service.dart';
import '../utils/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController();
  final _portController = TextEditingController();
  final _databaseController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  
  // Paramètres GPS
  int _delaiCaptureMinutes = 5;
  double _precisionMinimale = 10.0;
  double _distanceMinimale = 50.0;
  
  String _selectedAuthMethod = 'json_rpc';
  bool _isLoading = false;
  bool _isConnected = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentSettings();
  }

  @override
  void dispose() {
    _serverController.dispose();
    _portController.dispose();
    _databaseController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentSettings() async {
    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      final settings = await provider.loadConnectionSettings();
      
      if (settings != null) {
        setState(() {
          _serverController.text = settings['server'] ?? '';
          _portController.text = (settings['port'] ?? '').toString();
          _databaseController.text = settings['database'] ?? '';
          _usernameController.text = settings['username'] ?? '';
          _selectedAuthMethod = settings['auth_method'] ?? 'json_rpc';
        });
      } else {
        // Valeurs par défaut
        _serverController.text = '162.19.169.28';
        _portController.text = '12169';
        _databaseController.text = 'SIL_TMS';
        _usernameController.text = 'demo';
      }

      // Charger les paramètres GPS
      final locationService = LocationService();
      _delaiCaptureMinutes = locationService.delaiCaptureMinutes;
      _precisionMinimale = locationService.precisionMinimale;
      _distanceMinimale = locationService.distanceMinimale;
    } catch (e) {
      print('Erreur lors du chargement des paramètres: $e');
    }
  }

  Future<void> _testConnection() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      final success = await provider.testConnection(
        _serverController.text,
        int.parse(_portController.text),
        _databaseController.text,
        _usernameController.text,
        _passwordController.text,
        _selectedAuthMethod,
      );

      setState(() {
        _isConnected = success;
        _isLoading = false;
      });

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Connexion réussie au serveur Odoo'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Échec de la connexion au serveur'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _saveSettings() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      await provider.saveConnectionSettings(
        _serverController.text,
        int.parse(_portController.text),
        _databaseController.text,
        _usernameController.text,
        _passwordController.text,
        _selectedAuthMethod,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Paramètres sauvegardés avec succès'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la sauvegarde: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paramètres de Connexion'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // En-tête
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.settings,
                        size: 48,
                        color: AppTheme.primaryColor,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Configuration du Serveur Odoo',
                        style: AppTheme.headingStyle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Configurez la connexion à votre serveur Odoo pour synchroniser les données',
                        style: AppTheme.bodyStyle,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 24),

              // Informations du serveur
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informations du Serveur',
                        style: AppTheme.subheadingStyle,
                      ),
                      SizedBox(height: 16),
                      
                      // URL du serveur
                      TextFormField(
                        controller: _serverController,
                        decoration: InputDecoration(
                          labelText: 'URL du Serveur',
                          hintText: 'ex: 162.19.169.28',
                          prefixIcon: Icon(Icons.dns),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir l\'URL du serveur';
                          }
                          return null;
                        },
                      ),
                      
                      SizedBox(height: 16),
                      
                      // Port
                      TextFormField(
                        controller: _portController,
                        decoration: InputDecoration(
                          labelText: 'Port',
                          hintText: 'ex: 12169',
                          prefixIcon: Icon(Icons.router),
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir le port';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Le port doit être un nombre';
                          }
                          return null;
                        },
                      ),
                      
                      SizedBox(height: 16),
                      
                      // Base de données
                      TextFormField(
                        controller: _databaseController,
                        decoration: InputDecoration(
                          labelText: 'Base de Données',
                          hintText: 'ex: SIL_TMS',
                          prefixIcon: Icon(Icons.storage),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir le nom de la base de données';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 24),

              // Authentification
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Méthode d\'Authentification',
                        style: AppTheme.subheadingStyle,
                      ),
                      SizedBox(height: 16),
                      
                      // Choix de la méthode d'authentification
                      DropdownButtonFormField<String>(
                        value: _selectedAuthMethod,
                        decoration: InputDecoration(
                          labelText: 'Méthode',
                          prefixIcon: Icon(Icons.security),
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'json_rpc',
                            child: Text('JSON-RPC Standard (Login/Mot de passe)'),
                          ),
                          DropdownMenuItem(
                            value: 'jwt',
                            child: Text('JWT (Jetons sécurisés)'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedAuthMethod = value!;
                          });
                        },
                      ),
                      
                      SizedBox(height: 16),
                      
                      // Nom d'utilisateur
                      TextFormField(
                        controller: _usernameController,
                        decoration: InputDecoration(
                          labelText: 'Nom d\'utilisateur',
                          hintText: 'ex: demo',
                          prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir le nom d\'utilisateur';
                          }
                          return null;
                        },
                      ),
                      
                      SizedBox(height: 16),
                      
                      // Mot de passe
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: 'Mot de passe',
                          hintText: 'ex: demo',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir le mot de passe';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 24),
            
            // Section Paramètres GPS
            _buildGpsSettingsSection(),
            
            SizedBox(height: 24),
            
            // Boutons d'action
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _testConnection,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: _isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text('Tester la Connexion'),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveSettings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Sauvegarder'),
                  ),
                ),
              ],
            ),
              
              SizedBox(height: 16),

              // Statut de connexion
              if (_isConnected)
                Card(
                  color: Colors.green.shade50,
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'Connecté au serveur Odoo',
                            style: TextStyle(
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              
              SizedBox(height: 24),

              // Informations supplémentaires
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informations',
                        style: AppTheme.subheadingStyle,
                      ),
                      SizedBox(height: 16),
                      Text(
                        '• Ces paramètres sont sauvegardés localement sur votre appareil\n'
                        '• La connexion est testée automatiquement au lancement de l\'application\n'
                        '• En cas de problème de connexion, l\'application fonctionne en mode hors ligne\n'
                        '• Les données sont synchronisées dès que la connexion est rétablie',
                        style: AppTheme.bodyStyle,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Section des paramètres GPS
  Widget _buildGpsSettingsSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.gps_fixed, color: Colors.blue, size: 24),
                SizedBox(width: 12),
                Text(
                  'Paramètres GPS',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Délai de capture GPS
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Délai de capture GPS:',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                SizedBox(width: 16),
                DropdownButton<int>(
                  value: _delaiCaptureMinutes,
                  items: [1, 2, 5, 10, 15, 30].map((minutes) {
                    return DropdownMenuItem(
                      value: minutes,
                      child: Text('$minutes min'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _delaiCaptureMinutes = value!;
                    });
                  },
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Précision minimale
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Précision minimale:',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                SizedBox(width: 16),
                DropdownButton<double>(
                  value: _precisionMinimale,
                  items: [5.0, 10.0, 20.0, 50.0, 100.0].map((precision) {
                    return DropdownMenuItem(
                      value: precision,
                      child: Text('${precision.toInt()} m'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _precisionMinimale = value!;
                    });
                  },
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Distance minimale
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Distance minimale:',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                SizedBox(width: 16),
                DropdownButton<double>(
                  value: _distanceMinimale,
                  items: [10.0, 25.0, 50.0, 100.0, 200.0].map((distance) {
                    return DropdownMenuItem(
                      value: distance,
                      child: Text('${distance.toInt()} m'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _distanceMinimale = value!;
                    });
                  },
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Bouton pour appliquer les paramètres GPS
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _applyGpsSettings,
                icon: Icon(Icons.settings),
                label: Text('Appliquer les paramètres GPS'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _applyGpsSettings() async {
    try {
      final locationService = LocationService();
      await locationService.setGpsSettings(
        _delaiCaptureMinutes,
        _precisionMinimale,
        _distanceMinimale,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Paramètres GPS appliqués avec succès'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'application des paramètres GPS: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
