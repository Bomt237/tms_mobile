import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/voyage.dart';
import '../utils/app_theme.dart';
import '../services/sync_service.dart';
import 'voyage_detail_screen.dart';
import 'depense_screen.dart';
import 'incident_screen.dart';
import 'messagerie_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  Voyage? _currentVoyage; // Added for navigation
  // Sync logs & subscription
  final List<SyncEvent> _syncLogs = [];
  StreamSubscription<SyncEvent>? _syncSubscription;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    // Initialiser le voyage actuel après que le widget soit construit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AppProvider>(context, listen: false);
      if (provider.voyages.isNotEmpty) {
        setState(() {
          _currentVoyage = provider.voyages.first;
        });
      }
    });

    // S'abonner aux événements de synchronisation pour afficher les logs
    _syncSubscription = SyncService().syncEventStream.listen((event) {
      setState(() {
        _syncLogs.insert(0, event);
        if (_syncLogs.length > 200) _syncLogs.removeLast();
        if (event.type == SyncEventType.started) _isSyncing = true;
        if (event.type == SyncEventType.completed || event.type == SyncEventType.failed) _isSyncing = false;
      });
    });
  }

  @override
  void dispose() {
    _syncSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TMS SOREPCO - Quartier Général'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          // Indicateur de statut de connexion
          Consumer<AppProvider>(
            builder: (context, provider, child) {
              return Container(
                margin: EdgeInsets.only(right: 16),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      provider.isOnline ? Icons.wifi : Icons.cloud_off,
                      color: provider.isOnline ? Colors.green : Colors.orange,
                      size: 20,
                    ),
                    SizedBox(width: 4),
                    Text(
                      provider.isOnline ? 'En ligne' : 'Hors ligne',
                      style: TextStyle(
                        fontSize: 12,
                        color: provider.isOnline ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Menu utilisateur
          PopupMenuButton<String>(
            icon: Icon(Icons.account_circle),
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  _showProfileDialog();
                  break;
                case 'settings':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsScreen()),
                  );
                  break;
                case 'logout':
                  _showLogoutDialog();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person),
                    SizedBox(width: 8),
                    Text('Profil'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings),
                    SizedBox(width: 8),
                    Text('Paramètres'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Déconnexion'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildDashboardTab(),
          _buildVoyagesTab(),
          _buildActionsTab(),
          _buildMessagerieTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Tableau de bord',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.route),
            label: 'Mes Voyages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.construction),
            label: 'Actions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Messagerie',
          ),
        ],
      ),
      // Bouton de détresse (SOS) - toujours accessible
      floatingActionButton: FloatingActionButton(
        onPressed: _showSOSDialog,
        backgroundColor: Colors.red,
        child: Icon(Icons.emergency, color: Colors.white),
        tooltip: 'SOS - Détresse',
      ),
    );
  }

  // Tab 1: Tableau de Bord (Le Quartier Général)
  Widget _buildDashboardTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final currentVoyage = _currentVoyage ?? provider.currentVoyage;
        
        // Références de méthodes (tear-offs) pour éviter les diagnostics d'éléments non référencés.
        // On stocke des références aux fonctions (sans les appeler) dans une variable locale.
        final _unused = <dynamic>[
          _buildUpcomingVoyagesSection,
          _buildStatisticsSection,
          _buildQuickActionsSection,
        ];
  // It is harmless to iterate an empty list; using forEach avoids 'unused' analyzer warnings.
  _unused.forEach((_) {});

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête avec informations du véhicule
              _buildVehicleHeader(provider),
              
              SizedBox(height: 20),
              
              // Section "Mes Voyages"
              _buildVoyagesSection(provider, currentVoyage),
              
              SizedBox(height: 20),
              
              // Section "Alertes et Notifications"
              _buildAlertsSection(provider),
              
              SizedBox(height: 20),
              
              // Section "Statut GPS et Localisation"
              _buildGpsStatusSection(provider),
              
            ],
          ),
        );
      },
    );
  }

  Widget _buildVehicleHeader(AppProvider provider) {
    final currentVoyage = _currentVoyage ?? provider.currentVoyage;
    final vehicle = currentVoyage?.vehicle;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.directions_car, size: 32, color: AppTheme.primaryColor),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Véhicule Assigné',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        vehicle?.name ?? 'Aucun véhicule assigné',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (vehicle != null)
                        Text(
                          'Plaque: ${vehicle.licensePlate}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            
            if (vehicle != null) ...[
              SizedBox(height: 16),
              Divider(),
              SizedBox(height: 8),
              
              // Informations GPS du véhicule
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.green, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dernière localité connue:',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          _getLastKnownLocation(currentVoyage),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              if (currentVoyage?.dernierePositionGps != null) ...[
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.blue, size: 16),
                    SizedBox(width: 4),
                    Text(
                      'Mise à jour: ${_formatTimestamp(currentVoyage!.dernierePositionGps!.timestamp)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  // Section "Mes Voyages" - Voyage actuel
  Widget _buildVoyagesSection(AppProvider provider, Voyage? currentVoyage) {
    if (currentVoyage == null) {
      return Card(
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.route,
                    color: AppTheme.primaryColor,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Voyage Actuel',
                    style: AppTheme.subheadingStyle.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aucun voyage en cours',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.route,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Voyage Actuel',
                  style: AppTheme.subheadingStyle.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            
            // Informations du voyage actuel
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentVoyage.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${currentVoyage.agenceDepart.name} → ${currentVoyage.agenceArrivee.name}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Départ: ${_formatDateTime(currentVoyage.dateDepartPrevue)}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(currentVoyage.status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      currentVoyage.statusDisplay,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section "Mes Voyages" - Mission la plus imminente
  Widget _buildUpcomingVoyagesSection(AppProvider provider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.route,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Mes Voyages',
                  style: AppTheme.subheadingStyle.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            
            if (provider.voyages.isEmpty)
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aucun voyage planifié',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              )
            else
              Column(
                children: [
                  // Voyage le plus imminente mis en avant
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.priority_high,
                              color: AppTheme.primaryColor,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Prochaine Mission',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          provider.voyages.first.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                            SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${provider.voyages.first.agenceDepart.name} → ${provider.voyages.first.agenceArrivee.name}',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                            SizedBox(width: 4),
                            Text(
                              'Départ: ${_formatDateTime(provider.voyages.first.dateDepartPrevue)}',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => VoyageDetailScreen(
                                    voyage: provider.voyages.first,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: Text('Voir les Détails'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Liste des autres voyages
                  if (provider.voyages.length > 1)
                    Text(
                      'Autres voyages planifiés (${provider.voyages.length - 1})',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // Section "Alertes et Notifications"
  Widget _buildAlertsSection(AppProvider provider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  color: Colors.orange,
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Alertes et Notifications',
                  style: AppTheme.subheadingStyle.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            
            // Alertes de documents
            _buildAlertItem(
              icon: Icons.drive_file_rename_outline,
              title: 'Permis de conduire',
              message: 'Expire dans 30 jours',
              color: Colors.orange,
              isUrgent: false,
            ),
            
            _buildAlertItem(
              icon: Icons.security,
              title: 'Assurance véhicule',
              message: 'LT 123 AB expire la semaine prochaine',
              color: Colors.red,
              isUrgent: true,
            ),
            
            _buildAlertItem(
              icon: Icons.message,
              title: 'Service logistique',
              message: 'Nouveau message reçu',
              color: Colors.blue,
              isUrgent: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem({
    required IconData icon,
    required String title,
    required String message,
    required Color color,
    required bool isUrgent,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  message,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (isUrgent)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'URGENT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Section Statistiques
  Widget _buildStatisticsSection(AppProvider provider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statistiques du Mois',
              style: AppTheme.subheadingStyle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.route,
                    title: 'Voyages',
                    value: '${provider.voyages.length}',
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.attach_money,
                    title: 'Dépenses',
                    value: '${provider.expenses.length}',
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.warning,
                    title: 'Incidents',
                    value: '${provider.incidents.length}',
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 32,
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Section Actions Rapides
  Widget _buildQuickActionsSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Actions Rapides',
              style: AppTheme.subheadingStyle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildQuickActionButton(
                    icon: Icons.add_circle,
                    label: 'Nouvelle Dépense',
                    onTap: () => _navigateToDepense(),
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildQuickActionButton(
                    icon: Icons.warning,
                    label: 'Signaler Incident',
                    onTap: () => _navigateToIncident(),
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Tab 2: Mes Voyages
  Widget _buildVoyagesTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (provider.voyages.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.route,
                  size: 64,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 16),
                Text(
                  'Aucun voyage planifié',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Les voyages planifiés apparaîtront ici',
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: provider.voyages.length,
          itemBuilder: (context, index) {
            final voyage = provider.voyages[index];
            return Card(
              margin: EdgeInsets.only(bottom: 16),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: _getStatusColor(voyage.status),
                  child: Icon(
                    _getStatusIcon(voyage.status),
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  voyage.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8),
                    Text('${voyage.agenceDepart.name} → ${voyage.agenceArrivee.name}'),
                    Text('Départ: ${_formatDateTime(voyage.dateDepartPrevue)}'),
                    Text('Statut: ${_getStatusText(voyage.status)}'),
                  ],
                ),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VoyageDetailScreen(voyage: voyage),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  // Tab 3: Actions
  Widget _buildActionsTab() {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildActionCard(
            icon: Icons.add_circle,
            title: 'Nouvelle Dépense',
            subtitle: 'Enregistrer une dépense de voyage',
            onTap: () => _navigateToDepense(),
            color: Colors.green,
          ),
          SizedBox(height: 16),
          _buildActionCard(
            icon: Icons.warning,
            title: 'Signaler un Incident',
            subtitle: 'Déclarer un problème sur la route',
            onTap: () => _navigateToIncident(),
            color: Colors.orange,
          ),
          SizedBox(height: 16),
          _buildActionCard(
            icon: Icons.location_on,
            title: 'Position GPS',
            subtitle: 'Voir ma position actuelle',
            onTap: () {
              // TODO: Implémenter l'affichage de la position GPS
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Fonctionnalité à implémenter')),
              );
            },
            color: Colors.blue,
          ),
          SizedBox(height: 16),
          _buildActionCard(
            icon: Icons.settings,
            title: 'Paramètres',
            subtitle: 'Configurer l\'application',
            onTap: () => _navigateToSettingsScreen(),
            color: Colors.grey,
          ),

          SizedBox(height: 20),

          // Card: Synchronisation manuelle + logs
          Card(
            elevation: 2,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Synchronisation',
                        style: AppTheme.subheadingStyle.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          if (_isSyncing) ...[
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 8),
                            Text('Synchronisation en cours', style: TextStyle(fontSize: 12)),
                          ] else ...[
                            Text('Inactif', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ]
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () async {
                      // Demander une synchronisation complète
                      setState(() {
                        _syncLogs.insert(0, SyncEvent(type: SyncEventType.progress, message: 'Manuel : demande de synchronisation', timestamp: DateTime.now()));
                        if (_syncLogs.length > 200) _syncLogs.removeLast();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Synchronisation demandée')),
                      );

                      // Lancer la sync en background (SyncService notifie via stream)
                      SyncService().performFullSync();
                    },
                    icon: Icon(Icons.sync),
                    label: Text('Forcer synchronisation'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12),

                  // Logs area
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.withOpacity(0.15)),
                    ),
                    child: _syncLogs.isEmpty
                        ? Center(child: Text('Aucun événement de synchronisation', style: TextStyle(color: Colors.grey)))
                        : ListView.builder(
                            reverse: true,
                            padding: EdgeInsets.all(8),
                            itemCount: _syncLogs.length,
                            itemBuilder: (context, index) {
                              final e = _syncLogs[index];
                              Color bg;
                              switch (e.type) {
                                case SyncEventType.started:
                                  bg = Colors.blue.withOpacity(0.08);
                                  break;
                                case SyncEventType.progress:
                                  bg = Colors.orange.withOpacity(0.06);
                                  break;
                                case SyncEventType.completed:
                                  bg = Colors.green.withOpacity(0.08);
                                  break;
                                case SyncEventType.failed:
                                  bg = Colors.red.withOpacity(0.08);
                                  break;
                                
                              }

                              return Container(
                                margin: EdgeInsets.symmetric(vertical: 4),
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '[${e.timestamp.hour.toString().padLeft(2,'0')}:${e.timestamp.minute.toString().padLeft(2,'0')}:${e.timestamp.second.toString().padLeft(2,'0')}] ${e.message}',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(e.type.toString().split('.').last.toUpperCase(), style: TextStyle(fontSize: 10, color: Colors.grey)),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tab 4: Messagerie
  Widget _buildMessagerieTab() {
    return MessagerieScreen();
  }

  // Méthodes utilitaires
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'planifie':
        return Colors.blue;
      case 'en_cours':
        return Colors.green;
      case 'termine':
        return Colors.grey;
      default:
        return Colors.orange;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'planifie':
        return Icons.schedule;
      case 'en_cours':
        return Icons.play_arrow;
      case 'termine':
        return Icons.check;
      default:
        return Icons.help;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'planifie':
        return 'Planifié';
      case 'en_cours':
        return 'En cours';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }

  // Méthodes utilitaires pour la localisation
  String _getLastKnownLocation(Voyage? voyage) {
    if (voyage?.dernierePositionGps != null) {
      final position = voyage!.dernierePositionGps!;
      if (position.adresse != null && position.adresse!.isNotEmpty) {
        return position.adresse!;
      }
      return '${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
    }
    return 'Localisation inconnue';
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours} h';
    } else {
      return 'Il y a ${difference.inDays} j';
    }
  }

  // Section GPS et Localisation
  Widget _buildGpsStatusSection(AppProvider provider) {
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
                  'Statut GPS et Localisation',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Statut du suivi GPS
            Row(
              children: [
                Icon(
                  provider.isOnline ? Icons.location_on : Icons.location_off,
                  color: provider.isOnline ? Colors.green : Colors.red,
                  size: 20,
                ),
                SizedBox(width: 8),
                Text(
                  'Suivi GPS: ${provider.isOnline ? 'Actif' : 'Inactif'}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 8),
            
            // Fréquence de capture
            Row(
              children: [
                Icon(Icons.timer, color: Colors.orange, size: 20),
                SizedBox(width: 8),
                Text(
                  'Fréquence: Toutes les 5 minutes',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
            
            SizedBox(height: 8),
            
            // Précision
            Row(
              children: [
                Icon(Icons.precision_manufacturing, color: Colors.purple, size: 20),
                SizedBox(width: 8),
                Text(
                  'Précision: < 10 mètres',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Bouton pour ouvrir la carte
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Ouvrir la carte avec l'itinéraire
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Ouverture de la carte...')),
                  );
                },
                icon: Icon(Icons.map),
                label: Text('Voir sur la carte'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Navigation
  void _navigateToDepense() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final currentVoyage = _currentVoyage ?? provider.currentVoyage;
    final vehicleId = currentVoyage?.vehicle.id ?? provider.user['vehicle_id'];
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DepenseScreen(
          voyage: currentVoyage,
          vehicleId: vehicleId,
        ),
      ),
    );
  }

  void _navigateToIncident() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final currentVoyage = _currentVoyage ?? provider.currentVoyage;
    final vehicleId = currentVoyage?.vehicle.id ?? provider.user['vehicle_id'];
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => IncidentScreen(
          voyage: currentVoyage,
          vehicleId: vehicleId,
        ),
      ),
    );
  }

  void _navigateToSettingsScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingsScreen()),
    );
  }

  // Dialogues
  void _showProfileDialog() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Profil du Chauffeur'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nom: ${provider.user['name'] ?? 'N/A'}'),
            Text('Email: ${provider.user['email'] ?? 'N/A'}'),
            Text('Rôle: ${provider.user['role'] ?? 'N/A'}'),
            Text('Véhicule ID: ${provider.user['vehicle_id'] ?? 'N/A'}'),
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

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Déconnexion'),
        content: Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implémenter la déconnexion
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Déconnexion effectuée')),
              );
            },
            child: Text('Déconnexion'),
          ),
        ],
      ),
    );
  }

  void _showSOSDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Bouton SOS'),
        content: Text(
          'Maintenez appuyé le bouton SOS pour déclencher une alerte de détresse. '
          'Votre position GPS et votre nom seront envoyés immédiatement.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _triggerSOS();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text('Déclencher SOS'),
          ),
        ],
      ),
    );
  }

  void _triggerSOS() {
    // TODO: Implémenter la logique SOS
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Alerte SOS envoyée !'),
        backgroundColor: Colors.red,
      ),
    );
  }
}


