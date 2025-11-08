import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';

class MaintenanceScreen extends StatefulWidget {
  @override
  _MaintenanceScreenState createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMaintenanceData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Maintenance Véhicule'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: [
            Tab(icon: Icon(Icons.build), text: 'Planifiées'),
            Tab(icon: Icon(Icons.warning), text: 'À Signaler'),
            Tab(icon: Icon(Icons.history), text: 'Historique'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadMaintenanceData,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildScheduledMaintenanceTab(),
          _buildReportIssueTab(),
          _buildMaintenanceHistoryTab(),
        ],
      ),
    );
  }

  Widget _buildScheduledMaintenanceTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final currentVoyage = provider.currentVoyage;
        
        if (currentVoyage?.vehicle == null) {
          return _buildNoVehicleState();
        }

        final vehicle = currentVoyage!.vehicle;
        
        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildVehicleHeader(vehicle),
              SizedBox(height: 20),
              _buildMaintenanceAlerts(vehicle),
              SizedBox(height: 20),
              _buildUpcomingMaintenance(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReportIssueTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final currentVoyage = provider.currentVoyage;
        
        if (currentVoyage?.vehicle == null) {
          return _buildNoVehicleState();
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildQuickReportSection(),
              SizedBox(height: 20),
              _buildCommonIssuesSection(),
              SizedBox(height: 20),
              _buildDetailedReportSection(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMaintenanceHistoryTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final currentVoyage = provider.currentVoyage;
        
        if (currentVoyage?.vehicle == null) {
          return _buildNoVehicleState();
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMaintenanceStats(),
              SizedBox(height: 20),
              _buildRecentMaintenanceList(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVehicleHeader(Vehicle vehicle) {
    return Card(
      elevation: 3,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.primaryColor.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.directions_car,
                    color: AppTheme.primaryColor,
                    size: 32,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle.name,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Plaque: ${vehicle.licensePlate}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '${vehicle.typeVehiculeDisplay} • ${vehicle.typeCarrosserieDisplay}',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(vehicle.disponibilite),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    vehicle.disponibiliteDisplay,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildVehicleInfoCard(
                    icon: Icons.speed,
                    label: 'Kilométrage',
                    value: vehicle.odometer != null 
                        ? '${vehicle.odometer!.toStringAsFixed(0)} km'
                        : 'N/A',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildVehicleInfoCard(
                    icon: Icons.local_gas_station,
                    label: 'Consommation',
                    value: vehicle.consommation100km != null 
                        ? '${vehicle.consommation100km!.toStringAsFixed(1)} L/100km'
                        : 'N/A',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildVehicleInfoCard(
                    icon: Icons.scale,
                    label: 'PTAC',
                    value: vehicle.ptac != null 
                        ? '${vehicle.ptac!.toStringAsFixed(1)} T'
                        : 'N/A',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 24),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMaintenanceAlerts(Vehicle vehicle) {
    final alerts = <Widget>[];
    
    // Vérifier si une maintenance est nécessaire
    if (vehicle.necessiteEntretien) {
      alerts.add(_buildAlertCard(
        icon: Icons.build_circle,
        title: 'Maintenance Requise',
        message: 'Le véhicule a atteint le kilométrage de maintenance',
        severity: AlertSeverity.high,
        action: () => _scheduleMaintenanceDialog(),
      ));
    }

    // Vérifier les documents expirés
    if (vehicle.hasDocumentsProblematiques) {
      alerts.add(_buildAlertCard(
        icon: Icons.description,
        title: 'Documents à Vérifier',
        message: '${vehicle.documentsExpires.length} document(s) expiré(s)',
        severity: AlertSeverity.medium,
        action: () {
          if (_isNavigating) return;
          _isNavigating = true;
          Navigator.pushNamed(context, '/documents_alerts').then((_) => _isNavigating = false);
        },
      ));
    }

    if (alerts.isEmpty) {
      return Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 32),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Aucune Alerte',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      'Le véhicule est en bon état',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alertes de Maintenance',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        ...alerts,
      ],
    );
  }

  Widget _buildAlertCard({
    required IconData icon,
    required String title,
    required String message,
    required AlertSeverity severity,
    required VoidCallback action,
  }) {
    final color = severity == AlertSeverity.high ? Colors.red : Colors.orange;
    
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              SizedBox(width: 16),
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
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcomingMaintenance() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Maintenances Planifiées',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        // TODO: Afficher les maintenances depuis Odoo
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.schedule, color: Colors.blue),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Aucune maintenance planifiée'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickReportSection() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Signalement Rapide',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Signalez rapidement un problème observé sur le véhicule',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickReportButton(
                  icon: Icons.warning,
                  label: 'Urgence',
                  color: Colors.red,
                  onTap: () => _quickReport('urgence'),
                ),
                _buildQuickReportButton(
                  icon: Icons.build,
                  label: 'Mécanique',
                  color: Colors.orange,
                  onTap: () => _quickReport('mecanique'),
                ),
                _buildQuickReportButton(
                  icon: Icons.electrical_services,
                  label: 'Électrique',
                  color: Colors.blue,
                  onTap: () => _quickReport('electrique'),
                ),
                _buildQuickReportButton(
                  icon: Icons.tire_repair,
                  label: 'Pneumatiques',
                  color: Colors.green,
                  onTap: () => _quickReport('pneumatiques'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickReportButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommonIssuesSection() {
    final commonIssues = [
      {'title': 'Bruit anormal du moteur', 'icon': Icons.volume_up},
      {'title': 'Témoin lumineux allumé', 'icon': Icons.warning_amber},
      {'title': 'Problème de freinage', 'icon': Icons.car_crash},
      {'title': 'Vibrations excessives', 'icon': Icons.vibration},
      {'title': 'Fuite de liquide', 'icon': Icons.water_drop},
      {'title': 'Problème de direction', 'icon': Icons.control_camera},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Problèmes Courants',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: commonIssues.map((issue) {
                return ListTile(
                  leading: Icon(issue['icon'] as IconData, color: AppTheme.primaryColor),
                  title: Text(issue['title'] as String),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _reportCommonIssue(issue['title'] as String),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedReportSection() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Signalement Détaillé',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Décrivez en détail le problème observé',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _showDetailedReportDialog,
                icon: Icon(Icons.edit),
                label: Text('SIGNALEMENT DÉTAILLÉ'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaintenanceStats() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statistiques de Maintenance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.build,
                    label: 'Maintenances',
                    value: '12',
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.schedule,
                    label: 'Planifiées',
                    value: '3',
                    color: Colors.orange,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.euro,
                    label: 'Coût Total',
                    value: '2,450€',
                    color: Colors.green,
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
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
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

  Widget _buildRecentMaintenanceList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Historique Récent',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        // TODO: Afficher l'historique depuis Odoo
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.history, color: Colors.grey),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Aucun historique disponible'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNoVehicleState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          SizedBox(height: 16),
          Text(
            'Aucun véhicule assigné',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Veuillez démarrer un voyage pour accéder\naux informations de maintenance',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  // Actions
  void _loadMaintenanceData() async {
    // TODO: Charger les données de maintenance depuis Odoo
    print('🔄 Chargement des données de maintenance...');
  }

  void _quickReport(String type) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Signalement: ${type.toUpperCase()}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Voulez-vous signaler un problème de $type ?'),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Description rapide (optionnel)...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _sendMaintenanceReport(type, '');
            },
            child: Text('Signaler'),
          ),
        ],
      ),
    );
  }

  void _reportCommonIssue(String issue) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Signaler: $issue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Confirmez-vous ce problème sur le véhicule ?'),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Détails supplémentaires...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _sendMaintenanceReport('probleme_courant', issue);
            },
            child: Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _showDetailedReportDialog() {
    final _descriptionController = TextEditingController();
    String _selectedType = 'corrective';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Signalement Détaillé'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: InputDecoration(
                  labelText: 'Type de maintenance',
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: 'corrective', child: Text('Corrective')),
                  DropdownMenuItem(value: 'preventive', child: Text('Préventive')),
                  DropdownMenuItem(value: 'urgente', child: Text('Urgente')),
                ],
                onChanged: (value) {
                  _selectedType = value!;
                },
              ),
              SizedBox(height: 16),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description détaillée',
                  hintText: 'Décrivez le problème observé...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_descriptionController.text.isNotEmpty) {
                Navigator.pop(context);
                _sendMaintenanceReport(_selectedType, _descriptionController.text);
              }
            },
            child: Text('Envoyer'),
          ),
        ],
      ),
    );
  }

  void _scheduleMaintenanceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Planifier une Maintenance'),
        content: Text('Cette fonctionnalité permettra de planifier une maintenance préventive.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Fermer'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implémenter la planification de maintenance
            },
            child: Text('Planifier'),
          ),
        ],
      ),
    );
  }

  Future<void> _sendMaintenanceReport(String type, String description) async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final currentVoyage = provider.currentVoyage;
    
    if (currentVoyage?.vehicle == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Aucun véhicule disponible'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // TODO: Envoyer le signalement via OdooService
      bool success = await provider.reportMaintenanceIssue(
        currentVoyage!.vehicle.id,
        description,
        type,
        (currentVoyage.vehicle.odometer ?? 0).toInt(),
      );

      if (success==true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Signalement envoyé avec succès'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Erreur lors de l\'envoi'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Utilitaires
  Color _getStatusColor(DisponibiliteVehicule status) {
    switch (status) {
      case DisponibiliteVehicule.disponible:
        return Colors.green;
      case DisponibiliteVehicule.enVoyage:
        return Colors.blue;
      case DisponibiliteVehicule.maintenance:
        return Colors.orange;
      case DisponibiliteVehicule.horsService:
        return Colors.red;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

enum AlertSeverity {
  low,
  medium,
  high,
  critical,
}
