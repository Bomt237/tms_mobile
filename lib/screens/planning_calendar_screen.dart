import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../models/planning.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import 'planning_detail_screen.dart';

class PlanningCalendarScreen extends StatefulWidget {
  @override
  _PlanningCalendarScreenState createState() => _PlanningCalendarScreenState();
}

class _PlanningCalendarScreenState extends State<PlanningCalendarScreen> {
  late ValueNotifier<List<Planning>> _selectedPlannings;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  String _viewMode = 'month'; // 'month', 'week', 'day', 'list'

  @override
  void initState() {
    super.initState();
    _selectedPlannings = ValueNotifier(_getPlanningsForDay(_selectedDay));
    
    // Charger les plannings au démarrage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false).loadPlannings();
    });
  }

  @override
  void dispose() {
    _selectedPlannings.dispose();
    super.dispose();
  }

  List<Planning> _getPlanningsForDay(DateTime day) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    return provider.plannings.where((planning) {
      final planningDate = DateTime(
        planning.dateDebut.year,
        planning.dateDebut.month,
        planning.dateDebut.day,
      );
      final dayDate = DateTime(day.year, day.month, day.day);
      return planningDate == dayDate;
    }).toList();
  }

  Map<DateTime, List<Planning>> _getPlanningsMap() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final Map<DateTime, List<Planning>> planningsMap = {};
    
    for (final planning in provider.plannings) {
      final date = DateTime(
        planning.dateDebut.year,
        planning.dateDebut.month,
        planning.dateDebut.day,
      );
      
      if (planningsMap.containsKey(date)) {
        planningsMap[date]!.add(planning);
      } else {
        planningsMap[date] = [planning];
      }
    }
    
    return planningsMap;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Planning'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.view_module),
            onSelected: (value) {
              setState(() {
                _viewMode = value;
                if (value == 'month') {
                  _calendarFormat = CalendarFormat.month;
                } else if (value == 'week') {
                  _calendarFormat = CalendarFormat.week;
                }
              });
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'month',
                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: _viewMode == 'month' ? AppTheme.primaryColor : Colors.grey),
                    SizedBox(width: 8),
                    Text('Mois'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'week',
                child: Row(
                  children: [
                    Icon(Icons.view_week, color: _viewMode == 'week' ? AppTheme.primaryColor : Colors.grey),
                    SizedBox(width: 8),
                    Text('Semaine'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'day',
                child: Row(
                  children: [
                    Icon(Icons.today, color: _viewMode == 'day' ? AppTheme.primaryColor : Colors.grey),
                    SizedBox(width: 8),
                    Text('Jour'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'list',
                child: Row(
                  children: [
                    Icon(Icons.list, color: _viewMode == 'list' ? AppTheme.primaryColor : Colors.grey),
                    SizedBox(width: 8),
                    Text('Liste'),
                  ],
                ),
              ),
            ],
          ),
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

          switch (_viewMode) {
            case 'month':
            case 'week':
              return _buildCalendarView(provider);
            case 'day':
              return _buildDayView(provider);
            case 'list':
              return _buildListView(provider);
            default:
              return _buildCalendarView(provider);
          }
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

  Widget _buildCalendarView(AppProvider provider) {
    final planningsMap = _getPlanningsMap();
    
    return Column(
      children: [
        TableCalendar<Planning>(
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          calendarFormat: _calendarFormat,
          eventLoader: (day) {
            final date = DateTime(day.year, day.month, day.day);
            return planningsMap[date] ?? [];
          },
          startingDayOfWeek: StartingDayOfWeek.monday,
          calendarStyle: CalendarStyle(
            outsideDaysVisible: false,
            weekendTextStyle: TextStyle(color: Colors.red),
            selectedDecoration: BoxDecoration(
              color: AppTheme.primaryColor,
              shape: BoxShape.circle,
            ),
            todayDecoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            markerDecoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            markersMaxCount: 3,
            markerSize: 6,
            canMarkersOverflow: true,
          ),
          headerStyle: HeaderStyle(
            formatButtonVisible: true,
            titleCentered: true,
            formatButtonShowsNext: false,
            formatButtonDecoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(8),
            ),
            formatButtonTextStyle: TextStyle(color: Colors.white),
            leftChevronIcon: Icon(Icons.chevron_left, color: AppTheme.primaryColor),
            rightChevronIcon: Icon(Icons.chevron_right, color: AppTheme.primaryColor),
          ),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
            _selectedPlannings.value = _getPlanningsForDay(selectedDay);
          },
          onPageChanged: (focusedDay) {
            _focusedDay = focusedDay;
          },
          calendarBuilders: CalendarBuilders(
            markerBuilder: (context, date, events) {
              if (events.isEmpty) return SizedBox.shrink();
              
              final urgentCount = events.where((e) => e.estUrgent).length;
              final highCount = events.where((e) => e.estHautePriorite).length;
              final normalCount = events.length - urgentCount - highCount;
              
              return Positioned(
                bottom: 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (urgentCount > 0)
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (highCount > 0)
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (normalCount > 0)
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        Divider(height: 1),
        Expanded(
          child: ValueListenableBuilder<List<Planning>>(
            valueListenable: _selectedPlannings,
            builder: (context, plannings, _) {
              if (plannings.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
                      SizedBox(height: 16),
                      Text(
                        'Aucune mission ce jour',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: plannings.length,
                itemBuilder: (context, index) {
                  return _buildPlanningCard(plannings[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDayView(AppProvider provider) {
    final plannings = _getPlanningsForDay(_selectedDay);
    
    return Column(
      children: [
        // En-tête avec date sélectionnée
        Container(
          padding: EdgeInsets.all(16),
          color: AppTheme.primaryColor.withOpacity(0.1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.chevron_left),
                onPressed: () {
                  setState(() {
                    _selectedDay = _selectedDay.subtract(Duration(days: 1));
                  });
                },
              ),
              Column(
                children: [
                  Text(
                    DateFormat('EEEE', 'fr_FR').format(_selectedDay),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  Text(
                    DateFormat('d MMMM yyyy', 'fr_FR').format(_selectedDay),
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ],
              ),
              IconButton(
                icon: Icon(Icons.chevron_right),
                onPressed: () {
                  setState(() {
                    _selectedDay = _selectedDay.add(Duration(days: 1));
                  });
                },
              ),
            ],
          ),
        ),
        // Liste des plannings du jour
        Expanded(
          child: plannings.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
                      SizedBox(height: 16),
                      Text(
                        'Aucune mission ce jour',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: plannings.length,
                  itemBuilder: (context, index) {
                    return _buildPlanningCard(plannings[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildListView(AppProvider provider) {
    final plannings = provider.plannings;
    
    if (plannings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
            SizedBox(height: 16),
            Text(
              'Aucune mission planifiée',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshPlannings,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: plannings.length,
        itemBuilder: (context, index) {
          return _buildPlanningCard(plannings[index]);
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
                  
                  if (planning.estPlanifie && planning.voyageId != null && planning.voyageId! > 0) ...[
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
      await _refreshPlannings();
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
    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      final voyage = provider.voyages.firstWhere(
        (v) => v.id == planning.voyageId,
        orElse: () => throw Exception('Voyage non trouvé'),
      );
      
      Navigator.pushNamed(context, '/voyage_detail', arguments: voyage);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  void _openPlanningDetail(Planning planning) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlanningDetailScreen(planning: planning),
      ),
    );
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
        content: Text('Fonctionnalité de filtrage à venir'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshPlannings() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    await provider.loadPlannings();
    setState(() {
      _selectedPlannings.value = _getPlanningsForDay(_selectedDay);
    });
  }

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm', 'fr_FR').format(dateTime);
  }

  String _formatDuration(Duration duration) {
    if (duration.isNegative) {
      final abs = duration.abs();
      return 'Retard de ${abs.inHours}h${abs.inMinutes.remainder(60)}min';
    } else {
      return 'Dans ${duration.inHours}h${duration.inMinutes.remainder(60)}min';
    }
  }
}

