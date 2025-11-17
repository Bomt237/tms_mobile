import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/incident.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../services/sync_service.dart';
import '../utils/app_theme.dart';
import 'incident_detail_screen.dart';
import 'incident_screen.dart';

class IncidentsListScreen extends StatefulWidget {
  final Voyage? voyage;
  final int? vehicleId; // Filtrer par véhicule

  const IncidentsListScreen({Key? key, this.voyage, this.vehicleId}) : super(key: key);

  @override
  State<IncidentsListScreen> createState() => _IncidentsListScreenState();
}

class _IncidentsListScreenState extends State<IncidentsListScreen> {
  String _selectedStatusFilter = 'tous';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.voyage != null
              ? 'Incidents - ${widget.voyage!.name}'
              : widget.vehicleId != null
                  ? 'Incidents du Véhicule'
                  : 'Mes Incidents',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.onPrimary,
          ),
        ),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add_alert),
            tooltip: 'Signaler un incident',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => IncidentScreen(
                    voyage: widget.voyage,
                    vehicleId: widget.vehicleId,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          List<Incident> incidents = provider.incidents;
          
          // Debug: afficher le nombre total d'incidents
          debugPrint('🔎 [IncidentsList] Total incidents: ${incidents.length}');
          if (widget.voyage != null) {
            debugPrint('🔎 [IncidentsList] Filtrage par voyage: ${widget.voyage!.id}');
          }
          if (widget.vehicleId != null) {
            debugPrint('🔎 [IncidentsList] Filtrage par véhicule: ${widget.vehicleId}');
          }

          // Filtrer par voyage si spécifié
          if (widget.voyage != null) {
            final voyageId = widget.voyage!.id;
            incidents = incidents
                .where((i) {
                  final matches = i.voyageId == voyageId;
                  if (!matches && i.voyageId != null) {
                    debugPrint('🔎 [IncidentsList] Incident ${i.id}: voyageId=${i.voyageId} != $voyageId');
                  }
                  return matches;
                })
                .toList();
            debugPrint('🔎 [IncidentsList] Incidents après filtrage voyage: ${incidents.length}');
          }

          // Filtrer par véhicule si spécifié
          if (widget.vehicleId != null) {
            incidents = incidents
                .where((i) => i.vehicleId == widget.vehicleId)
                .toList();
            debugPrint('🔎 [IncidentsList] Incidents après filtrage véhicule: ${incidents.length}');
          }

          // Filtrer par statut
          if (_selectedStatusFilter != 'tous') {
            incidents = incidents
                .where((i) => i.status == _selectedStatusFilter)
                .toList();
          }

          // Trier par date (plus récent en premier)
          incidents.sort((a, b) => b.dateIncident.compareTo(a.dateIncident));

          return Column(
            children: [
              // Filtres par statut
              _buildStatusFilters(theme, colorScheme),
              // Liste des incidents
              Expanded(
                child: incidents.isEmpty
                    ? _buildEmptyState(theme, colorScheme)
                    : RefreshIndicator(
                        onRefresh: () async {
                          // Recharger les incidents depuis le provider
                          final provider = Provider.of<AppProvider>(context, listen: false);
                          await provider.loadIncidents();
                          // Optionnel: forcer une sync pour récupérer les dernières données
                          await SyncService().performFullSync();
                        },
                        child: ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: incidents.length,
                          itemBuilder: (context, index) {
                            return _buildIncidentCard(
                              incidents[index],
                              theme,
                              colorScheme,
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatusFilters(ThemeData theme, ColorScheme colorScheme) {
    final filters = [
      {'value': 'tous', 'label': 'Tous', 'icon': Icons.list},
      {'value': 'signale', 'label': 'Signalés', 'icon': Icons.flag},
      {'value': 'en_cours', 'label': 'En cours', 'icon': Icons.hourglass_empty},
      {'value': 'resolu', 'label': 'Résolus', 'icon': Icons.check_circle},
      {'value': 'ferme', 'label': 'Fermés', 'icon': Icons.lock},
    ];

    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedStatusFilter == filter['value'];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              selected: isSelected,
              label: Text(filter['label'] as String),
              avatar: Icon(
                filter['icon'] as IconData,
                size: 18,
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedStatusFilter = filter['value'] as String;
                });
              },
              selectedColor: colorScheme.primaryContainer,
              checkmarkColor: colorScheme.onPrimaryContainer,
            ),
          );
        },
      ),
    );
  }

  Widget _buildIncidentCard(
    Incident incident,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => IncidentDetailScreen(incident: incident),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Icône du type
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: incident.typeIncident.icon == Icons.car_crash
                          ? Colors.red.withOpacity(0.1)
                          : colorScheme.primaryContainer.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      incident.typeIncident.icon,
                      color: incident.typeIncident.icon == Icons.car_crash
                          ? Colors.red
                          : colorScheme.primary,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          incident.typeDisplay,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: incident.gravite.color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: incident.gravite.color.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: incident.gravite.color,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    incident.graviteDisplay,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: incident.gravite.color,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 8),
                            // Indicateur de statut de synchronisation
                            if (!incident.synchronise)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: Colors.orange.withOpacity(0.3),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.sync,
                                      size: 12,
                                      color: Colors.orange,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'En attente',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: Colors.orange,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _getStatusColor(incident.status)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                incident.statusDisplay,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: _getStatusColor(incident.status),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (incident.estUrgent)
                    Icon(
                      Icons.priority_high,
                      color: Colors.red,
                      size: 24,
                    ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                incident.description,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12),
              // Nom du voyage si disponible
              if (incident.voyageId != null)
                Consumer<AppProvider>(
                  builder: (context, provider, child) {
                    try {
                      final voyage = provider.voyages.firstWhere(
                        (v) => v.id == incident.voyageId,
                      );
                      return Container(
                        margin: EdgeInsets.only(bottom: 8),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.primaryColor.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.route,
                              size: 14,
                              color: AppTheme.primaryColor,
                            ),
                            SizedBox(width: 6),
                            Text(
                              voyage.name,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      );
                    } catch (e) {
                      // Voyage non trouvé
                      return SizedBox.shrink();
                    }
                  },
                ),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                  SizedBox(width: 4),
                  Text(
                    _formatDateTime(incident.dateIncident),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  if (incident.lieuIncident != null) ...[
                    SizedBox(width: 16),
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: colorScheme.onSurface.withOpacity(0.6),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        incident.lieuIncident!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withOpacity(0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_outlined,
            size: 64,
            color: colorScheme.onSurface.withOpacity(0.3),
          ),
          SizedBox(height: 16),
          Text(
            'Aucun incident',
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          SizedBox(height: 8),
          Text(
            widget.voyage != null
                ? 'Aucun incident signalé pour ce voyage'
                : 'Aucun incident enregistré',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => IncidentScreen(
                    voyage: widget.voyage,
                    vehicleId: widget.vehicleId,
                  ),
                ),
              );
            },
            icon: Icon(Icons.add_alert),
            label: Text('Signaler un incident'),
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'signale':
        return Colors.orange;
      case 'en_cours':
        return Colors.blue;
      case 'resolu':
        return Colors.green;
      case 'ferme':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return 'À l\'instant';
        }
        return 'Il y a ${difference.inMinutes} min';
      }
      return 'Il y a ${difference.inHours}h';
    } else if (difference.inDays == 1) {
      return 'Hier';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} jours';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}

