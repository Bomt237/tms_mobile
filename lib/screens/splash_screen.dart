import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  bool _hasNavigated = false; // Flag to prevent multiple navigations
  bool _initializationStarted = false; // Flag pour éviter les appels multiples
  
  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.forward();
    
    // Démarrer l'attente de l'initialisation après un court délai
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted && !_hasNavigated && !_initializationStarted) {
        _initializationStarted = true;
        _waitForInitialization();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Déclencher l'attente si pas encore fait
    if (!_initializationStarted && !_hasNavigated) {
      _initializationStarted = true;
      _waitForInitialization();
    }
  }

  Future<void> _waitForInitialization() async {
    if (_hasNavigated) return;
    
    print('⏳ [SplashScreen] Attente de l\'initialisation...');
    
    try {
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      
      // Attendre que le chargement soit terminé (avec timeout de sécurité)
      int attempts = 0;
      const maxAttempts = 60; // 6 secondes max (60 * 100ms)
      
      while (appProvider.isLoading && attempts < maxAttempts) {
        await Future.delayed(Duration(milliseconds: 100));
        attempts++;
        if (!mounted) return;
      }
      
      // Si toujours en chargement après le timeout, forcer la navigation
      if (appProvider.isLoading) {
        print('⚠️ [SplashScreen] Timeout: chargement trop long (${maxAttempts * 100}ms), navigation forcée');
      } else {
        print('✅ [SplashScreen] Chargement terminé après ${attempts * 100}ms');
      }
      
      // Attendre un peu plus pour s'assurer que la session est bien restaurée
      await Future.delayed(Duration(milliseconds: 300));
      
      if (!mounted || _hasNavigated) return;
      
      // Vérifier une dernière fois l'état d'authentification
      final isAuthenticated = appProvider.isAuthenticated;
      print('🚀 [SplashScreen] Navigation: isAuthenticated=$isAuthenticated, isLoading=${appProvider.isLoading}');
      
      // Utiliser addPostFrameCallback pour s'assurer que la navigation se fait après le frame actuel
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _hasNavigated) return;
        _hasNavigated = true;
        print('🎯 [SplashScreen] Navigation vers: ${isAuthenticated ? "HomeScreen" : "LoginScreen"}');
        _navigateToNextScreen(isAuthenticated);
      });
      
      // Solution de secours: forcer la navigation après 500ms si elle ne s'est pas faite
      Future.delayed(Duration(milliseconds: 500), () {
        if (!mounted || _hasNavigated) return;
        _hasNavigated = true;
        print('⚠️ [SplashScreen] Navigation de secours déclenchée');
        _navigateToNextScreen(isAuthenticated);
      });
    } catch (e) {
      print('❌ [SplashScreen] Erreur lors de l\'attente: $e');
      // En cas d'erreur, naviguer vers LoginScreen par sécurité
      if (!mounted || _hasNavigated) return;
      _hasNavigated = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _navigateToNextScreen(false);
        }
      });
    }
  }

  void _navigateToNextScreen(bool isAuthenticated) {
    // Double sécurité: ne pas naviguer si le widget a été démonté
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => isAuthenticated ? HomeScreen() : LoginScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Écouter les changements d'état pour déclencher la navigation
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        // Si le chargement est terminé et qu'on n'a pas encore navigué, déclencher la navigation
        // Cette logique sert de solution de secours si _waitForInitialization ne déclenche pas la navigation
        if (!appProvider.isLoading && !_hasNavigated && _initializationStarted) {
          // Le chargement est terminé, vérifier si on doit naviguer
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!_hasNavigated && mounted) {
              final isAuthenticated = appProvider.isAuthenticated;
              _hasNavigated = true;
              print('🎯 [SplashScreen] Navigation depuis build (secours): ${isAuthenticated ? "HomeScreen" : "LoginScreen"}');
              _navigateToNextScreen(isAuthenticated);
            }
          });
          
          // Double sécurité: forcer la navigation après 1 seconde si elle ne s'est pas faite
          Future.delayed(Duration(seconds: 1), () {
            if (!_hasNavigated && mounted) {
              final isAuthenticated = appProvider.isAuthenticated;
              _hasNavigated = true;
              print('⚠️ [SplashScreen] Navigation forcée depuis build après timeout');
              _navigateToNextScreen(isAuthenticated);
            }
          });
        }
        
        return Scaffold(
          backgroundColor: Theme.of(context).primaryColor,
          body: Center(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo de l'application
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 5),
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
                                  size: 80,
                                  color: Theme.of(context).primaryColor,
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 30),

                        // Titre de l'application
                        Text(
                          'TMS SOREPCO',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 2,
                          ),
                        ),
                        SizedBox(height: 10),

                        // Sous-titre
                        Text(
                          'Gestion de Transport',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 50),

                        // Indicateur de chargement conditionnel
                        if (appProvider.isLoading)
                          Column(
                            children: [
                              CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                                strokeWidth: 3,
                              ),
                              SizedBox(height: 20),
                              Text(
                                'Chargement de l\'application...',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          )
                        else
                          Text(
                            'Prêt !', // Message optionnel quand le chargement est terminé
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
