import 'unit/odoo_service_test.dart' as odoo_service_test;
import 'unit/voyage_model_test.dart' as voyage_model_test;
import 'unit/app_provider_test.dart' as app_provider_test;
import 'widgets/login_screen_test.dart' as login_screen_test;
import 'integration/app_flow_test.dart' as app_flow_test;

void main() {
  print('🧪 Démarrage de tous les tests TMS...\n');
  
  // Tests unitaires
  print('📋 Tests Unitaires:');
  print('  - Service Odoo...');
  odoo_service_test.main();
  
  print('  - Modèle Voyage...');
  voyage_model_test.main();
  
  print('  - Provider Principal...');
  app_provider_test.main();
  
  // Tests des widgets
  print('\n🎨 Tests des Widgets:');
  print('  - Écran de Connexion...');
  login_screen_test.main();
  
  // Tests d'intégration
  print('\n🔗 Tests d\'Intégration:');
  print('  - Flux de l\'Application...');
  app_flow_test.main();
  
  print('\n✅ Tous les tests sont terminés!');
}
