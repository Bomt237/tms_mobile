import 'package:flutter/material.dart';
import 'planning_calendar_screen.dart';

// Redirection vers le nouveau calendrier moderne
class PlanningScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PlanningCalendarScreen();
  }
}

// Ancien code conservé pour référence (peut être supprimé plus tard)
/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/planning.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import 'planning_detail_screen.dart';

class PlanningScreen extends StatefulWidget {
  @override
  _PlanningScreenState createState() => _PlanningScreenState();
}

class _PlanningScreenState extends State<PlanningScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  StatusPlanning? _selectedStatus;
  PrioritePlanning? _selectedPriority;
  bool _isNavigating = false; // Protection contre navigation multiple

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false).loadPlannings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Planning'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: [
            Tab(icon: Icon(Icons.today), text: 'Aujourd\'hui'),
            Tab(icon: Icon(Icons.view_week), text: 'Semaine'),
            Tab(icon: Icon(Icons.calendar_month), text: 'Mois'),
            Tab(icon: Icon(Icons.list), text: 'Tous'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _refreshPlannings,
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return TabBarView(
            controller: _tabController,
            children: [
              _buildPlanningList(provider, filter: 'today'),
              _buildPlanningList(provider, filter: 'week'),
              _buildPlanningList(provider, filter: 'month'),
              _buildPlanningList(provider, filter: 'all'),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _signalConflict,
        backgroundColor: Colors.orange,
        child: Icon(Icons.warning, color: Colors.white),
        tooltip: 'Signaler un conflit',
      ),
    );
  }

  Widget _buildPlanningList(AppProvider provider, {required String filter}) {
    // Debug: afficher le nombre total de plannings et le filtre appliqué
    // ignore: avoid_print
    print('🔎 [UI] Plannings disponibles: ${provider.plannings.length} | filtre=$filter');
    List<Planning> plannings = _getFilteredPlannings(provider.plannings, filter);
    
    if (plannings.isEmpty) {
      return _buildEmptyState(filter);
    }

    return RefreshIndicator(
      onRefresh: _refreshPlannings,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: plannings.length,
        itemBuilder: (context, index) {
          final planning = plannings[index];
          return _buildPlanningCard(planning);
        },
      ),
    );
  }

  Widget _buildPlanningCard(Planning planning) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _openPlanningDetail(planning),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête avec statut et priorité
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: planning.statusColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          planning.status.icon,
                          size: 16,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          planning.statusDisplay,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  if (planning.planningPriority != PrioritePlanning.normale)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: planning.priorityColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: planning.priorityColor),
                      ),
                      child: Text(
                        planning.priorityDisplay,
                        style: TextStyle(
                          color: planning.priorityColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  Spacer(),
                  if (planning.estEnRetard)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'RETARD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              
              SizedBox(height: 12),
              
              // Titre et référence
              Text(
                planning.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              SizedBox(height: 8),
              
              // Type d'activité
              Row(
                children: [
                  Icon(
                    planning.activiteIcon,
                    size: 20,
                    color: AppTheme.primaryColor,
                  ),
                  SizedBox(width: 8),
                  Text(
                    planning.activiteDisplay,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 12),
              
              // Informations temporelles
              _buildTimeInfo(planning),
              
              if (planning.motif != null) ...[
                SizedBox(height: 12),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          planning.motif!,
                          style: TextStyle(
                            color: Colors.blue.shade800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              
              SizedBox(height: 16),
              
              // Boutons d'action
              Row(
                children: [
                  if (planning.estPlanifie)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _startMission(planning),
                        icon: Icon(Icons.play_arrow),
                        label: Text('Démarrer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  
                  if (planning.estPlanifie && planning.voyageId != null) ...[
                    SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _navigateToVoyageDetail(planning),
                        icon: Icon(Icons.route),
                        label: Text('Voyage'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                  
                  SizedBox(width: 8),
                  
                  IconButton(
                    onPressed: () => _openPlanningDetail(planning),
                    icon: Icon(Icons.info_outline),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.grey.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeInfo(Planning planning) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
              SizedBox(width: 8),
              Text(
                'Début: ${_formatDateTime(planning.dateDebut)}',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
              SizedBox(width: 8),
              Text(
                'Fin: ${_formatDateTime(planning.dateFin)}',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.timer, size: 16, color: Colors.grey[600]),
              SizedBox(width: 8),
              Text(
                'Durée: ${planning.dureeHeures.toStringAsFixed(1)}h',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
              Spacer(),
              if (planning.tempsRestant != null)
                Text(
                  _formatDuration(planning.tempsRestant!),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: planning.estEnRetard ? Colors.red : Colors.green,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String filter) {
    String message;
    IconData icon;
    
    switch (filter) {
      case 'today':
        message = 'Aucune mission prévue aujourd\'hui';
        icon = Icons.today;
        break;
      case 'week':
        message = 'Aucune mission cette semaine';
        icon = Icons.view_week;
        break;
      case 'month':
        message = 'Aucune mission ce mois-ci';
        icon = Icons.calendar_month;
        break;
      default:
        message = 'Aucune mission planifiée';
        icon = Icons.event_busy;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64,
            color: Colors.grey[400],
          ),
          SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Les nouvelles missions apparaîtront ici',
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  List<Planning> _getFilteredPlannings(List<Planning> plannings, String filter) {
    List<Planning> filtered = plannings;
    
    // Filtrer par période
    switch (filter) {
      case 'today':
        filtered = filtered.where((p) => p.estAujourdhui).toList();
        break;
      case 'week':
        filtered = filtered.where((p) => p.estCetteSemaine).toList();
        break;
      case 'month':
        filtered = filtered.where((p) => p.estCeMois).toList();
        break;
    }
    
    // Filtrer par statut
    if (_selectedStatus != null) {
      filtered = filtered.where((p) => p.status == _selectedStatus).toList();
    }
    
    // Filtrer par priorité
    if (_selectedPriority != null) {
      filtered = filtered.where((p) => p.planningPriority == _selectedPriority).toList();
    }
    
    // Trier par date de début
    filtered.sort((a, b) => a.dateDebut.compareTo(b.dateDebut));
    
    return filtered;
  }

  // Actions
  void _startMission(Planning planning) async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    
    final success = await provider.startPlanning(planning.id);
    
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Mission démarrée'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur lors du démarrage'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _navigateToVoyageDetail(Planning planning) {
    if (_isNavigating) return;
    _isNavigating = true;
    
    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      final voyage = provider.voyages.firstWhere(
        (v) => v.id == planning.voyageId,
        orElse: () => throw Exception('Voyage non trouvé'),
      );
      
      Navigator.pushNamed(context, '/voyage_detail', arguments: voyage)
          .then((_) => _isNavigating = false);
    } catch (e) {
      _isNavigating = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  void _openPlanningDetail(Planning planning) {
    if (_isNavigating) return;
    _isNavigating = true;
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlanningDetailScreen(planning: planning),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _signalConflict() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Signaler un Conflit'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Décrivez le problème ou conflit avec votre planning :'),
            SizedBox(height: 16),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Description du conflit...',
                border: OutlineInputBorder(),
              ),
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
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Conflit signalé aux planificateurs'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: Text('Signaler'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Filtres'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<StatusPlanning?>(
              value: _selectedStatus,
              decoration: InputDecoration(labelText: 'Statut'),
              items: [
                DropdownMenuItem(value: null, child: Text('Tous les statuts')),
                ...StatusPlanning.values.map((status) => 
                  DropdownMenuItem(
                    value: status,
                    child: Text(status.displayName),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value;
                });
              },
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<PrioritePlanning?>(
              value: _selectedPriority,
              decoration: InputDecoration(labelText: 'Priorité'),
              items: [
                DropdownMenuItem(value: null, child: Text('Toutes les priorités')),
                ...PrioritePlanning.values.map((priority) => 
                  DropdownMenuItem(
                    value: priority,
                    child: Text(priority.displayName),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedPriority = value;
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedStatus = null;
                _selectedPriority = null;
              });
              Navigator.pop(context);
            },
            child: Text('Réinitialiser'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Appliquer'),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshPlannings() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    await provider.loadPlannings();
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(Duration duration) {
    if (duration.isNegative) {
      final abs = duration.abs();
      return 'Retard de ${abs.inHours}h${abs.inMinutes.remainder(60)}min';
    } else {
      return 'Dans ${duration.inHours}h${duration.inMinutes.remainder(60)}min';
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
*/
