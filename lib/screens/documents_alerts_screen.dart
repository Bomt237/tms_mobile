import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/document_alert_service.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../models/voyage.dart';

class DocumentsAlertsScreen extends StatefulWidget {
  @override
  _DocumentsAlertsScreenState createState() => _DocumentsAlertsScreenState();
}

class _DocumentsAlertsScreenState extends State<DocumentsAlertsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final DocumentAlertService _alertService = DocumentAlertService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _alertService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Documents & Alertes'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: [
            Tab(icon: Icon(Icons.notifications_active), text: 'Alertes'),
            Tab(icon: Icon(Icons.directions_car), text: 'Véhicule'),
            Tab(icon: Icon(Icons.person), text: 'Personnel'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: _showAlertSettings,
          ),
          StreamBuilder<DocumentAlert>(
            stream: _alertService.alertStream,
            builder: (context, snapshot) {
              final stats = _alertService.getAlertStatistics();
              return Stack(
                children: [
                  IconButton(
                    icon: Icon(Icons.refresh),
                    onPressed: _refreshDocuments,
                  ),
                  if (stats.unreadAlerts > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${stats.unreadAlerts}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAlertsTab(),
          _buildVehicleDocumentsTab(),
          _buildPersonalDocumentsTab(),
        ],
      ),
    );
  }

  Widget _buildAlertsTab() {
    return StreamBuilder<DocumentAlert>(
      stream: _alertService.alertStream,
      builder: (context, snapshot) {
        final alerts = _alertService.activeAlerts;
        
        if (alerts.isEmpty) {
          return _buildEmptyAlertsState();
        }

        return Column(
          children: [
            // Statistiques des alertes
            _buildAlertStatistics(),
            
            // Liste des alertes
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: alerts.length,
                itemBuilder: (context, index) {
                  final alert = alerts[index];
                  return _buildAlertCard(alert);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAlertStatistics() {
    final stats = _alertService.getAlertStatistics();
    
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Total',
              stats.totalAlerts.toString(),
              Icons.notifications,
              Colors.blue,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              'Non lues',
              stats.unreadAlerts.toString(),
              Icons.mark_email_unread,
              Colors.orange,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              'Bloquantes',
              stats.blockingAlerts.toString(),
              Icons.block,
              Colors.red,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              'Critiques',
              stats.criticalAlerts.toString(),
              Icons.error,
              Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(DocumentAlert alert) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: alert.isBlocking ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: alert.isBlocking 
          ? BorderSide(color: Colors.red, width: 2)
          : BorderSide.none,
      ),
      child: InkWell(
        onTap: () => _handleAlertTap(alert),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: alert.severity.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      alert.severity.icon,
                      color: alert.severity.color,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              alert.severity.displayName,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: alert.severity.color,
                              ),
                            ),
                            if (alert.isBlocking) ...[
                              SizedBox(width: 8),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'BLOQUANT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                            if (!alert.isRead) ...[
                              SizedBox(width: 8),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                        Text(
                          alert.ownerName,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    _formatDaysRemaining(alert.daysRemaining),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: alert.daysRemaining <= 0 ? Colors.red : Colors.orange,
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 12),
              
              Text(
                alert.documentName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 8),
              
              Text(
                alert.message,
                style: TextStyle(
                  color: Colors.grey[700],
                ),
              ),
              
              SizedBox(height: 12),
              
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    'Expire le ${_formatDate(alert.expirationDate)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  Spacer(),
                  if (!alert.isRead)
                    TextButton(
                      onPressed: () => _markAsRead(alert),
                      child: Text('Marquer comme lu'),
                    ),
                  IconButton(
                    icon: Icon(Icons.close, size: 20),
                    onPressed: () => _dismissAlert(alert),
                    tooltip: 'Ignorer',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleDocumentsTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        // Obtenir le véhicule principal du chauffeur
        final currentVoyage = provider.currentVoyage;
        final vehicle = currentVoyage?.vehicle;
        
        if (vehicle == null) {
          return _buildNoVehicleState();
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildVehicleHeader(vehicle),
              SizedBox(height: 20),
              _buildDocumentsList(vehicle.documents, 'Documents du Véhicule'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPersonalDocumentsTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        // Obtenir les documents du chauffeur
        final currentVoyage = provider.currentVoyage;
        final chauffeur = currentVoyage?.chauffeur;
        
        if (chauffeur == null) {
          return _buildNoDriverState();
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDriverHeader(chauffeur),
              SizedBox(height: 20),
              _buildDocumentsList(chauffeur.documents, 'Documents Personnels'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVehicleHeader(Vehicle vehicle) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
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
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Plaque: ${vehicle.licensePlate}',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  if (vehicle.hasDocumentsProblematiques)
                    Container(
                      margin: EdgeInsets.only(top: 8),
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.warning, color: Colors.orange, size: 16),
                          SizedBox(width: 4),
                          Text(
                            'Documents à vérifier',
                            style: TextStyle(
                              color: Colors.orange,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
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

  Widget _buildDriverHeader(Chauffeur chauffeur) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.person,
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
                    chauffeur.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (chauffeur.email != null)
                    Text(
                      chauffeur.email!,
                      style: TextStyle(
                        color: Colors.grey[600],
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

  Widget _buildDocumentsList(List<Document> documents, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        if (documents.isEmpty)
          Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.description,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aucun document disponible',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          ...documents.map((doc) => _buildDocumentCard(doc)),
      ],
    );
  }

  Widget _buildDocumentCard(Document document) {
    final isExpired = document.estExpire;
    final expiresSoon = document.expireBientot;
    
    Color statusColor;
    IconData statusIcon;
    String statusText;
    
    if (isExpired) {
      statusColor = Colors.red;
      statusIcon = Icons.error;
      statusText = 'EXPIRÉ';
    } else if (expiresSoon) {
      statusColor = Colors.orange;
      statusIcon = Icons.warning;
      statusText = 'EXPIRE BIENTÔT';
    } else {
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
      statusText = 'VALIDE';
    }

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: isExpired ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isExpired 
          ? BorderSide(color: Colors.red, width: 2)
          : BorderSide.none,
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getDocumentIcon(document.typeDocument),
                  color: statusColor,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        document.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        document.typeDocument,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, color: statusColor, size: 16),
                      SizedBox(width: 4),
                      Text(
                        statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text(
                  'Expire le ${_formatDate(document.dateExpiration)}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                Spacer(),
                Text(
                  _formatDaysUntilExpiration(document.dateExpiration),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyAlertsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle,
            size: 64,
            color: Colors.green,
          ),
          SizedBox(height: 16),
          Text(
            'Aucune alerte active',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Tous vos documents sont à jour',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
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
        ],
      ),
    );
  }

  Widget _buildNoDriverState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_outline,
            size: 64,
            color: Colors.grey[400],
          ),
          SizedBox(height: 16),
          Text(
            'Informations chauffeur non disponibles',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  // Actions
  void _handleAlertTap(DocumentAlert alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Détails de l\'Alerte'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Document: ${alert.documentName}'),
            Text('Propriétaire: ${alert.ownerName}'),
            Text('Type: ${alert.type.toString().split('.').last}'),
            Text('Sévérité: ${alert.severity.displayName}'),
            Text('Date d\'expiration: ${_formatDate(alert.expirationDate)}'),
            if (alert.isBlocking)
              Container(
                margin: EdgeInsets.only(top: 8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.block, color: Colors.red, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Cette alerte bloque le démarrage des missions',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Fermer'),
          ),
          if (!alert.isRead)
            ElevatedButton(
              onPressed: () {
                _markAsRead(alert);
                Navigator.pop(context);
              },
              child: Text('Marquer comme lu'),
            ),
        ],
      ),
    );
  }

  void _markAsRead(DocumentAlert alert) {
    _alertService.markAlertAsRead(alert.id);
    setState(() {});
  }

  void _dismissAlert(DocumentAlert alert) {
    _alertService.dismissAlert(alert.id);
    setState(() {});
  }

  void _refreshDocuments() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    
    // Recharger les données depuis Odoo
    await provider.loadVoyages();
    
    // Relancer la vérification des documents
    final currentVoyage = provider.currentVoyage;
    if (currentVoyage != null) {
      _alertService.checkVehicleDocuments(currentVoyage.vehicle);
      _alertService.checkDriverDocuments(currentVoyage.chauffeur);
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Documents mis à jour')),
    );
  }

  void _showAlertSettings() {
    final currentSettings = _alertService.alertSettings;
    final controllers = <String, TextEditingController>{};
    
    for (final entry in currentSettings.entries) {
      controllers[entry.key] = TextEditingController(text: entry.value.toString());
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Paramètres des Alertes'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Délais d\'alerte (en jours)'),
              SizedBox(height: 16),
              ...controllers.entries.map((entry) {
                final label = entry.key.replaceAll('delai_', '').replaceAll('_jours', ' jours');
                return Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: entry.value,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: label,
                      border: OutlineInputBorder(),
                    ),
                  ),
                );
              }).toList(),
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
              final newSettings = <String, int>{};
              for (final entry in controllers.entries) {
                final value = int.tryParse(entry.value.text);
                if (value != null && value > 0) {
                  newSettings[entry.key] = value;
                }
              }
              
              _alertService.updateAlertSettings(newSettings);
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Paramètres mis à jour')),
              );
            },
            child: Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }

  // Utilitaires
  IconData _getDocumentIcon(String typeDocument) {
    switch (typeDocument.toLowerCase()) {
      case 'assurance':
        return Icons.security;
      case 'permis':
      case 'permis_conduire':
        return Icons.credit_card;
      case 'carte_grise':
        return Icons.description;
      case 'controle_technique':
        return Icons.build_circle;
      case 'carte_transport':
        return Icons.local_shipping;
      default:
        return Icons.description;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatDaysRemaining(int days) {
    if (days < 0) {
      return 'Expiré depuis ${days.abs()} jour(s)';
    } else if (days == 0) {
      return 'Expire aujourd\'hui';
    } else if (days == 1) {
      return 'Expire demain';
    } else {
      return 'Expire dans $days jours';
    }
  }

  String _formatDaysUntilExpiration(DateTime expirationDate) {
    final days = expirationDate.difference(DateTime.now()).inDays;
    return _formatDaysRemaining(days);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
