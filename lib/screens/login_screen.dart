import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController(text: '162.19.169.28');
  final _portController = TextEditingController(text: '12169');
  final _databaseController = TextEditingController(text: 'SIL_TMS');
  final _usernameController = TextEditingController(text: 'demo');
  final _passwordController = TextEditingController();

  String _authMethod = 'json_rpc';
  bool _saveCredentials = false;
  bool _isLoading = false;
  bool _showAdvanced = false;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _loadSavedSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryColor,
              AppTheme.primaryColor.withOpacity(0.8),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeader(),
                      SizedBox(height: 32),
                      _buildLoginForm(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) {
                return Icon(
                  Icons.local_shipping,
                  size: 64,
                  color: AppTheme.primaryColor,
                );
              },
            ),
          ),
        ),
        SizedBox(height: 16),
        Text(
          'TMS SOREPCO',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        Text(
          'Application Mobile Logistique',
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Connexion rapide ou avancée
          Row(
            children: [
              Expanded(
                child: Text(
                  'Paramètres de connexion',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showAdvanced = !_showAdvanced;
                  });
                },
                icon: Icon(
                  _showAdvanced ? Icons.expand_less : Icons.expand_more,
                ),
                label: Text(_showAdvanced ? 'Masquer' : 'Avancé'),
              ),
            ],
          ),

          SizedBox(height: 16),

          // Paramètres de base
          if (_showAdvanced) ...[
            _buildTextFormField(
              controller: _serverController,
              label: 'Serveur',
              icon: Icons.dns,
              validator: (value) =>
                  value?.isEmpty == true ? 'Serveur requis' : null,
            ),
            SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _buildTextFormField(
                    controller: _portController,
                    label: 'Port',
                    icon: Icons.settings_ethernet,
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value?.isEmpty == true ? 'Port requis' : null,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: _buildTextFormField(
                    controller: _databaseController,
                    label: 'Base de données',
                    icon: Icons.storage,
                    validator: (value) => value?.isEmpty == true
                        ? 'Base de données requise'
                        : null,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            // Méthode d'authentification
            DropdownButtonFormField<String>(
              value: _authMethod,
              decoration: InputDecoration(
                labelText: 'Méthode d\'authentification',
                prefixIcon: Icon(Icons.security),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: [
                DropdownMenuItem(value: 'json_rpc', child: Text('JSON-RPC')),
                DropdownMenuItem(value: 'jwt', child: Text('JWT Token')),
              ],
              onChanged: (value) {
                setState(() {
                  _authMethod = value!;
                });
              },
            ),

            SizedBox(height: 16),
          ],

          // Login et mot de passe
          _buildTextFormField(
            controller: _usernameController,
            label: 'Nom d\'utilisateur',
            icon: Icons.person,
            validator: (value) =>
                value?.isEmpty == true ? 'Nom d\'utilisateur requis' : null,
          ),

          SizedBox(height: 16),

          _buildTextFormField(
            controller: _passwordController,
            label: 'Mot de passe',
            icon: Icons.lock,
            obscureText: true,
            validator: (value) =>
                value?.isEmpty == true ? 'Mot de passe requis' : null,
          ),

          SizedBox(height: 16),

          // Options
          Row(
            children: [
              Checkbox(
                value: _saveCredentials,
                onChanged: (value) {
                  setState(() {
                    _saveCredentials = value ?? false;
                  });
                },
              ),
              Expanded(child: Text('Sauvegarder les paramètres de connexion')),
            ],
          ),

          SizedBox(height: 24),

          // Boutons d'action
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _isLoading ? null : _testConnection,
                  icon: Icon(Icons.wifi_find),
                  label: Text('Tester'),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _login,
                  icon: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : Icon(Icons.login),
                  label: Text(_isLoading ? 'Connexion...' : 'Se connecter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16),

          // Informations sur la version et l'état
          Consumer<AppProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  if (provider.errorMessage != null)
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              provider.errorMessage!,
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),

                  SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        provider.isOnline ? Icons.wifi : Icons.wifi_off,
                        size: 16,
                        color: provider.isOnline ? Colors.green : Colors.grey,
                      ),
                      SizedBox(width: 4),
                      Text(
                        provider.isOnline ? 'En ligne' : 'Hors ligne',
                        style: TextStyle(
                          color: provider.isOnline ? Colors.green : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Version 1.0.0 • MAVOU CONSULTING',
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  Future<void> _loadSavedSettings() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final settings = await provider.loadConnectionSettings();

    if (settings != null) {
      setState(() {
        _serverController.text = settings['server'] ?? '';
        _portController.text = settings['port']?.toString() ?? '';
        _databaseController.text = settings['database'] ?? '';
        _usernameController.text = settings['username'] ?? '';
        _authMethod = settings['auth_method'] ?? 'json_rpc';
        _saveCredentials = true;
      });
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
        _authMethod,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Connexion réussie !'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        final error = provider.errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              (error != null && error.isNotEmpty)
                  ? error
                  : '❌ Échec de la connexion',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Erreur: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final provider = Provider.of<AppProvider>(context, listen: false);

      // Appliquer les paramètres saisis même si l'utilisateur ne souhaite pas les sauvegarder
      await provider.setConnectionInMemory(
        server: _serverController.text,
        port: int.parse(_portController.text),
        database: _databaseController.text,
        username: _usernameController.text,
      );

      // Sauvegarder les paramètres si demandé
      if (_saveCredentials) {
        await provider.saveConnectionSettings(
          _serverController.text,
          int.parse(_portController.text),
          _databaseController.text,
          _usernameController.text,
          _passwordController.text,
          _authMethod,
        );
      }

      // Tenter la connexion
      final success = await provider.login(
        //    _serverController.text,
        //   int.parse(_portController.text),
        // _databaseController.text,
        _usernameController.text,
        _passwordController.text,
        //    _authMethod,
      );

      if (success) {
        // Naviguer vers l'écran principal
        if (_isNavigating) return;
        _isNavigating = true;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        final error = provider.errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              (error != null && error.isNotEmpty)
                  ? error
                  : '❌ Échec de la connexion',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Erreur: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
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
}
