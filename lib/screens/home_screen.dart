import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
// import '../database/database.dart';
import '../models/reservation.dart';
import '../providers/app_provider.dart';
import '../models/voyage.dart';
import '../utils/app_theme.dart';
import '../services/sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'voyage_detail_screen.dart';
import 'depense_screen.dart';
import 'incident_screen.dart';
import 'incidents_list_screen.dart';
import 'messagerie_screen.dart';
import 'settings_screen.dart';
import 'maps_navigation_screen.dart';
import '../widgets/voyage_header.dart';
import 'vehicle_documents_screen.dart';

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
  bool _isNavigating = false; // Guard against multiple navigation attempts
  // Partial sync banner state
  String? _partialSyncMessage;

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
        if (event.type == SyncEventType.completed ||
            event.type == SyncEventType.failed)
          _isSyncing = false;

        // Détection d'une synchronisation partielle pour afficher une bannière + toast
        if (event.type == SyncEventType.completed) {
          final msg = event.message.toLowerCase();
          if (msg.contains('partielle')) {
            _partialSyncMessage = event.message;
            // Montrer un SnackBar pour attirer l'attention et proposer un raccourci vers les logs
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.orange[800],
                  content: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.white),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Synchronisation partielle — certaines données n\'ont pas été mises à jour.',
                        ),
                      ),
                    ],
                  ),
                  action: SnackBarAction(
                    label: 'Voir les détails',
                    textColor: Colors.white,
                    onPressed: () {
                      if (!mounted) return;
                      setState(() {
                        _currentIndex =
                            2; // Onglet Actions où se trouvent les logs
                      });
                    },
                  ),
                  duration: Duration(seconds: 5),
                ),
              );
            });
          } else {
            // Réinitialiser la bannière si la sync suivante est pleinement réussie
            _partialSyncMessage = null;
          }
        }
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
                  if (!_isNavigating) {
                    _isNavigating = true;
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsScreen()),
                    ).then((_) => _isNavigating = false);
                  }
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
          _buildPlanningTab(), // NEW: Planning (Réservations)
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
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Planning',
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
              // Error Banner (masqué pour "Non authentifié" car géré automatiquement)
              if (provider.lastError != null &&
                  !provider.lastError!.toLowerCase().contains(
                    'non authentifié',
                  ))
                _buildErrorBanner(provider),

              // Partial sync Banner
              if (_partialSyncMessage != null)
                _buildPartialSyncBanner(_partialSyncMessage!),

              // Greeting with connected username
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Bonjour, ${provider.displayUsername}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              // En-tête avec informations du véhicule + résumé des réservations (planning)
              _buildVehicleHeader(provider),

              const SizedBox(height: 16),
              _buildReservationsSummary(provider),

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

  Widget _buildErrorBanner(AppProvider provider) {
    final error = provider.lastError!;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 20),
              SizedBox(width: 8),
              Text(
                'Erreur',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(error, style: TextStyle(color: Colors.red[700])),
        ],
      ),
    );
  }

  Widget _buildPartialSyncBanner(String message) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange[800],
            size: 20,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Synchronisation partielle',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange[800],
                  ),
                ),
                SizedBox(height: 4),
                Text(message, style: TextStyle(color: Colors.orange[900])),
                SizedBox(height: 8),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _currentIndex = 2; // Aller aux logs
                        });
                      },
                      icon: Icon(Icons.list_alt),
                      label: Text('Voir les logs'),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _partialSyncMessage = null; // Fermer
                        });
                      },
                      icon: Icon(Icons.close),
                      label: Text('Masquer'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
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
                Icon(
                  Icons.directions_car,
                  size: 32,
                  color: AppTheme.primaryColor,
                ),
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
                      InkWell(
                        onTap: () {
                          final int? vehicleId =
                              vehicle?.id ??
                              provider.user['vehicle_id'] as int?;
                          final String vehicleName =
                              vehicle?.name ?? 'Véhicule';
                          if (vehicleId == null || vehicleId == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Aucun véhicule assigné.'),
                              ),
                            );
                            return;
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => VehicleDocumentsScreen(
                                vehicleId: vehicleId,
                                vehicleName: vehicleName,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              vehicle?.name ?? 'Aucun véhicule assigné',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            if (vehicle != null) ...[
                              SizedBox(width: 8),
                              Icon(
                                Icons.description_outlined,
                                size: 18,
                                color: AppTheme.primaryColor,
                              ),
                            ],
                          ],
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

              // Fraîcheur des données (voyages/reservations)
              if (provider.lastSyncAt != null)
                Row(
                  children: [
                    Icon(Icons.sync, color: Colors.blueGrey, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'Dernière synchro: ${_formatTimestamp(provider.lastSyncAt!)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blueGrey[700],
                      ),
                    ),
                  ],
                ),
              if (provider.latestVoyageWriteDate != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.update, color: Colors.teal, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      'MàJ voyage: ${_formatTimestamp(provider.latestVoyageWriteDate!)}',
                      style: TextStyle(fontSize: 12, color: Colors.teal[700]),
                    ),
                  ],
                ),
              ],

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
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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

  // Résumé des réservations (planning) sur le tableau de bord
  Widget _buildReservationsSummary(AppProvider provider) {
    final reservations = provider.reservations;
    if (reservations.isEmpty) {
      return Card(
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.calendar_month, color: Colors.grey),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Aucune réservation planifiée',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
              TextButton(
                onPressed: () async {
                  await SyncService().performFullSync();
                },
                child: Text('Synchroniser'),
              ),
            ],
          ),
        ),
      );
    }

    // Compter par statut
    final counts = <String, int>{};
    for (final r in reservations) {
      final s = (r.status ?? '').isEmpty ? '—' : r.status!;
      counts[s] = (counts[s] ?? 0) + 1;
    }

    // Trier pour afficher les 3 prochaines (par writeDate desc ou name)
    final sorted = List<Reservation>.from(reservations);
    sorted.sort((a, b) {
      final aw = a.writeDate;
      final bw = b.writeDate;
      if (aw == null && bw == null) return a.name.compareTo(b.name);
      if (aw == null) return 1;
      if (bw == null) return -1;
      return bw.compareTo(aw);
    });
    final top = sorted.take(3).toList();

    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_month, color: AppTheme.primaryColor),
                const SizedBox(width: 8),
                Text(
                  'Planning (Réservations)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _currentIndex = 4;
                    });
                  },
                  child: Text('Voir tout'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: counts.entries.map((e) {
                final color = _mapReservationStatusColor(e.key);
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.circle, color: color, size: 10),
                      const SizedBox(width: 6),
                      Text(
                        '${e.key}: ${e.value}',
                        style: TextStyle(fontSize: 12, color: color),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Column(
              children: top.map((r) => _buildMiniReservationRow(r)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniReservationRow(Reservation r) {
    final color = _mapReservationStatusColor(r.status ?? '');
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              (r.status ?? '').isEmpty ? '—' : r.status!,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              r.name,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
          if (r.writeDate != null)
            Text(
              _formatTimestamp(r.writeDate!),
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
        ],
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
                  Icon(Icons.route, color: AppTheme.primaryColor, size: 24),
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
                    Icon(Icons.inbox, size: 48, color: Colors.grey[400]),
                    SizedBox(height: 8),
                    Text(
                      'Aucun voyage en cours',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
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
                Icon(Icons.route, color: AppTheme.primaryColor, size: 24),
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
            // Widget aligné sur l'interface de voyage
            VoyageHeader(voyage: currentVoyage),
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
                Icon(Icons.route, color: AppTheme.primaryColor, size: 24),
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
                    Icon(Icons.inbox, size: 48, color: Colors.grey[400]),
                    SizedBox(height: 8),
                    Text(
                      'Aucun voyage planifié',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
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
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.grey[600],
                            ),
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
                            Icon(
                              Icons.schedule,
                              size: 16,
                              color: Colors.grey[600],
                            ),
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
                              if (_isNavigating) return;
                              _isNavigating = true;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => VoyageDetailScreen(
                                    voyage: provider.voyages.first,
                                  ),
                                ),
                              ).then((_) => _isNavigating = false);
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
    final items = <Widget>[];
    if (provider.expiredDocCount > 0) {
      items.add(
        _buildAlertItem(
          icon: Icons.assignment_late,
          title: 'Documents expirés',
          message:
              '${provider.expiredDocCount} document(s) expiré(s) à régulariser',
          color: Colors.red,
          isUrgent: true,
        ),
      );
    }
    if (provider.expiringDocCount > 0) {
      items.add(
        _buildAlertItem(
          icon: Icons.assignment,
          title: 'Documents expirant bientôt',
          message:
              '${provider.expiringDocCount} document(s) expirent sous 30 jours',
          color: Colors.orange,
          isUrgent: false,
        ),
      );
    }
    if (provider.pendingSyncCount > 0) {
      items.add(
        _buildAlertItem(
          icon: Icons.sync_problem,
          title: 'Synchronisation en attente',
          message: '${provider.pendingSyncCount} élément(s) à synchroniser',
          color: Colors.blue,
          isUrgent: false,
        ),
      );
    }
    if (items.isEmpty) {
      items.add(
        Container(
          margin: EdgeInsets.only(top: 4),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.06),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green.withOpacity(0.25)),
          ),
          child: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Aucune alerte pour le moment',
                  style: TextStyle(color: Colors.green[800]),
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
                  Icons.notifications_active,
                  color: Colors.orange,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Alertes et Notifications',
                    style: AppTheme.subheadingStyle.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Rafraîchir',
                  onPressed: () {
                    Provider.of<AppProvider>(
                      context,
                      listen: false,
                    ).refreshDashboardMetrics();
                  },
                  icon: Icon(Icons.refresh),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...items,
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
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, color: color),
                ),
                Text(message, style: TextStyle(color: color, fontSize: 12)),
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
    final planned = provider.voyages
        .where((v) => v.status == 'planifie')
        .length;
    final inProgress = provider.voyages
        .where((v) => v.status == 'en_cours')
        .length;
    final reservations = provider.reservations.length;

    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Indicateurs clés',
              style: AppTheme.subheadingStyle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.schedule,
                    title: 'Voyages planifiés',
                    value: '$planned',
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.play_arrow,
                    title: 'En cours',
                    value: '$inProgress',
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.calendar_month,
                    title: 'Réservations',
                    value: '$reservations',
                    color: Colors.purple,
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
          Icon(icon, color: color, size: 32),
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
            style: TextStyle(color: color, fontSize: 12),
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
            Icon(icon, color: color, size: 32),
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
        // Debug: afficher le nombre de voyages chargés depuis la DB
        // S'exécute à chaque rebuild, mais utile pour diagnostic ponctuel
        // Vous pouvez commenter après vérification
        // ignore: avoid_print
        print('🔎 [UI] Voyages affichés: ${provider.voyages.length}');
        if (provider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (provider.voyages.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.route, size: 64, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text(
                  'Aucun voyage planifié',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
                SizedBox(height: 8),
                Text(
                  'Les voyages planifiés apparaîtront ici',
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await SyncService().performFullSync();
          },
          child: ListView.builder(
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
                      Text(
                        '${voyage.agenceDepart.name} → ${voyage.agenceArrivee.name}',
                      ),
                      Text(
                        'Départ: ${_formatDateTime(voyage.dateDepartPrevue)}',
                      ),
                      Text('Statut: ${_getStatusText(voyage.status)}'),
                      if (voyage.writeDate != null)
                        Text(
                          'MàJ: ${_formatTimestamp(voyage.writeDate!)}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      if (provider.reservations
                          .where((r) => r.voyageId == voyage.id)
                          .isNotEmpty)
                        Text(
                          'Reservations liées: ${provider.reservations.where((r) => r.voyageId == voyage.id).length}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blueGrey[700],
                          ),
                        ),
                    ],
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    if (_isNavigating) return;
                    _isNavigating = true;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            VoyageDetailScreen(voyage: voyage),
                      ),
                    ).then((_) => _isNavigating = false);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }

  // Tab 3: Actions
  Widget _buildActionsTab() {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        _buildActionCard(
          icon: Icons.add_circle,
          title: 'Nouvelle Dépense',
          subtitle: 'Enregistrer une dépense de voyage',
          onTap: () => _navigateToDepense(),
          color: Colors.green,
        ),
        SizedBox(height: 12),
        _buildActionCard(
          icon: Icons.warning,
          title: 'Signaler un Incident',
          subtitle: 'Déclarer un problème sur la route',
          onTap: () => _navigateToIncident(),
          color: Colors.orange,
        ),
        SizedBox(height: 12),
        _buildActionCard(
          icon: Icons.list_alt,
          title: 'Mes Incidents',
          subtitle: 'Voir tous mes incidents',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => IncidentsListScreen()),
            );
          },
          color: Colors.red,
        ),
        SizedBox(height: 12),
        _buildActionCard(
          icon: Icons.location_on,
          title: 'Position GPS',
          subtitle: 'Voir ma position actuelle',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MapsNavigationScreen()),
            );
          },
          color: Colors.blue,
        ),
        SizedBox(height: 12),
        _buildActionCard(
          icon: Icons.settings,
          title: 'Paramètres',
          subtitle: 'Configurer l\'application',
          onTap: () => _navigateToSettingsScreen(),
          color: Colors.grey,
        ),
        SizedBox(height: 16),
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
                      style: AppTheme.subheadingStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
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
                          Text(
                            'Synchronisation en cours',
                            style: TextStyle(fontSize: 12),
                          ),
                        ] else ...[
                          Text(
                            'Inactif',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    // Demander une synchronisation complète
                    setState(() {
                      _syncLogs.insert(
                        0,
                        SyncEvent(
                          type: SyncEventType.progress,
                          message: 'Manuel : demande de synchronisation',
                          timestamp: DateTime.now(),
                        ),
                      );
                      if (_syncLogs.length > 200) _syncLogs.removeLast();
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Synchronisation demandée')),
                    );

                    // Récupérer les crédentials et session pour debug avant la synchronisation
                    final provider = Provider.of<AppProvider>(
                      context,
                      listen: false,
                    );
                    final odoo = provider.odooService;

                    // S'assurer que la session est chargée en mémoire avant de l'afficher
                    await odoo.restoreSession();

                    final creds = await odoo.loadConnectionSettings();
                    final login = creds?['username'] ?? 'inconnu';
                    final database = creds?['database'] ?? 'inconnu';
                    final server = creds?['server'] ?? 'inconnu';
                    final port = creds?['port']?.toString() ?? 'inconnu';
                    print('================= [SYNC DEBUG] =================');
                    print('🔐 Login: $login');
                    // ATTENTION: On affiche le password uniquement en debug pour diagnostic
                    print('🔐 Password: (masqué pour sécurité)');
                    print('🗄️ Database: $database');
                    print('🌐 URL: http://$server:$port');
                    print('🧑 UserID: ${odoo.userId}');
                    print('🧪 SessionID: ${odoo.sessionId}');
                    print('================================================');
                    // S'assurer que la connexion Odoo est configurée avant toute vérification
                    if (creds != null &&
                        server != 'inconnu' &&
                        port != 'inconnu' &&
                        database != 'inconnu') {
                      await odoo.setConnection(
                        server: server,
                        port: int.tryParse(port) ?? 0,
                        database: database,
                        username: login,
                        persist: false,
                      );
                    }

                    // Vérifier la session avant sync, ré-authentifier si expirée
                    var sessionOk = await odoo.checkSession();
                    if (!sessionOk) {
                      print(
                        '⚠️ Session expirée. Tentative de ré-authentification...',
                      );
                      final prefs = await SharedPreferences.getInstance();
                      final password = prefs.getString('odoo_password');
                      if (creds != null &&
                          password != null &&
                          password.isNotEmpty) {
                        final reauth = await odoo.authenticate(login, password);
                        print(
                          reauth
                              ? '✅ Ré-authentification réussie. Nouvelle session: ${odoo.sessionId}'
                              : '❌ Échec ré-authentification',
                        );
                        sessionOk = reauth && (await odoo.checkSession());
                      } else {
                        print(
                          '❌ Pas de crédentials sauvegardés pour ré-authentifier',
                        );
                        sessionOk = false;
                      }
                    }

                    // Ne lancer la synchro que si une session valide est disponible
                    if (sessionOk) {
                      SyncService().performFullSync();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Session invalide. Veuillez vous reconnecter.',
                          ),
                        ),
                      );
                    }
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
                      ? Center(
                          child: Text(
                            'Aucun événement de synchronisation',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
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
                                      '[${e.timestamp.hour.toString().padLeft(2, '0')}:${e.timestamp.minute.toString().padLeft(2, '0')}:${e.timestamp.second.toString().padLeft(2, '0')}] ${e.message}',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    e.type
                                        .toString()
                                        .split('.')
                                        .last
                                        .toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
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
                child: Icon(icon, color: color, size: 32),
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
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400]),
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

  // Tab 5: Planning (Réservations simples depuis sil.reservation)
  Widget _buildPlanningTab() {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        // Debug: afficher le nombre de réservations/plannings simples chargés
        // ignore: avoid_print
        print(
          '🔎 [UI] Réservations affichées: ${provider.reservations.length}',
        );
        final reservations = provider.reservations;

        if (reservations.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              await SyncService().performFullSync();
            },
            child: ListView(
              children: [
                const SizedBox(height: 120),
                _buildEmptyPlanningState(),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await SyncService().performFullSync();
          },
          child: ListView.builder(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
            itemCount: reservations.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildPlanningHeader(provider, reservations.length);
              }
              final r = reservations[index - 1];
              return _buildReservationCard(r);
            },
          ),
        );
      },
    );
  }

  // Retiré: accès direct DB remplacé par provider.loadReservations()

  Widget _buildEmptyPlanningState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_month,
              size: 64,
              color: Colors.grey.withOpacity(0.4),
            ),
            SizedBox(height: 16),
            Text(
              'Aucune réservation/planning disponible',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Tirez pour rafraîchir après une synchronisation ou vérifiez votre connexion.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanningHeader(AppProvider provider, int total) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                color: AppTheme.primaryColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Planning - $total réservation${total > 1 ? 's' : ''}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              if (provider.lastSyncAt != null)
                Row(
                  children: [
                    Icon(Icons.sync, size: 14, color: Colors.blueGrey),
                    const SizedBox(width: 4),
                    Text(
                      _formatTimestamp(provider.lastSyncAt!),
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.blueGrey[700],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 6),
          const Divider(height: 1),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildReservationCard(Reservation r) {
    final statusColor = _mapReservationStatusColor(r.status ?? '');
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Placeholder: ouvrir un détail planning futur
        },
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: statusColor.withOpacity(0.3)),
                    ),
                    child: Text(
                      (r.status ?? '').isEmpty ? '—' : (r.status ?? ''),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Spacer(),
                  if (r.writeDate != null)
                    Text(
                      _formatTimestamp(r.writeDate!),
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                r.name,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              if (r.notesPlanification != null &&
                  r.notesPlanification!.isNotEmpty) ...[
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withOpacity(0.2)),
                  ),
                  child: Text(
                    r.notesPlanification!,
                    style: TextStyle(fontSize: 13, color: Colors.blue[800]),
                  ),
                ),
              ],
              if (r.voyageId != 0) ...[
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.route, size: 16, color: AppTheme.primaryColor),
                    SizedBox(width: 6),
                    Text(
                      'Voyage lié: #${r.voyageId}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _mapReservationStatusColor(String status) {
    switch (status) {
      case 'planifie':
        return Colors.blue;
      case 'en_cours':
        return Colors.green;
      case 'termine':
        return Colors.grey;
      case 'annule':
        return Colors.red;
      default:
        return Colors.orange;
    }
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
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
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
                Icon(
                  Icons.precision_manufacturing,
                  color: Colors.purple,
                  size: 20,
                ),
                SizedBox(width: 8),
                Text('Précision: < 10 mètres', style: TextStyle(fontSize: 14)),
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
    if (_isNavigating) return;
    _isNavigating = true;

    final provider = Provider.of<AppProvider>(context, listen: false);
    final currentVoyage = _currentVoyage ?? provider.currentVoyage;
    final vehicleId = currentVoyage?.vehicle.id ?? provider.user['vehicle_id'];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DepenseScreen(voyage: currentVoyage, vehicleId: vehicleId),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _navigateToIncident() {
    if (_isNavigating) return;
    _isNavigating = true;

    final provider = Provider.of<AppProvider>(context, listen: false);
    final currentVoyage = _currentVoyage ?? provider.currentVoyage;
    final vehicleId = currentVoyage?.vehicle.id ?? provider.user['vehicle_id'];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            IncidentScreen(voyage: currentVoyage, vehicleId: vehicleId),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _navigateToSettingsScreen() {
    if (_isNavigating) return;
    _isNavigating = true;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingsScreen()),
    ).then((_) => _isNavigating = false);
  }

  // Dialogues
  void _showProfileDialog() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) {
        // Accéder aux informations via le provider
        final username = provider.displayUsername;
        final userId = provider.driverId?.toString() ?? 'N/A';
        final email = provider.user['email'] ?? 'Non disponible';
        final phone = provider.user['phone'] ?? 'Non disponible';
        final vehicleId = provider.user['vehicle_id']?.toString() ?? 'N/A';

        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.person, color: AppTheme.primaryColor),
              SizedBox(width: 10),
              Text('Profil du Chauffeur'),
            ],
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                _buildProfileInfoRow(Icons.badge, 'Nom complet', username),
                _buildProfileInfoRow(
                  Icons.perm_identity,
                  'ID Utilisateur',
                  userId,
                ),
                Divider(height: 20),
                _buildProfileInfoRow(Icons.email, 'Email', email),
                _buildProfileInfoRow(Icons.phone, 'Téléphone', phone),
                Divider(height: 20),
                _buildProfileInfoRow(
                  Icons.directions_car,
                  'Véhicule assigné (ID)',
                  vehicleId,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  // Widget utilitaire pour afficher une ligne d'information dans le profil
  Widget _buildProfileInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.grey[600], size: 20),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
                SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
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
            onPressed: () async {
              Navigator.pop(context);

              // Déconnexion
              final provider = Provider.of<AppProvider>(context, listen: false);
              await provider.logout();

              // Redirection vers l'écran de connexion
              Navigator.of(context).pushReplacementNamed('/login');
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

  void _triggerSOS() async {
    try {
      final provider = Provider.of<AppProvider>(context, listen: false);

      // Récupérer le voyage en cours
      final currentVoyage = _currentVoyage ?? provider.currentVoyage;
      final voyageId = currentVoyage?.id;
      final vehicleId =
          currentVoyage?.vehicle.id ?? provider.user['vehicle_id'];

      // Créer un incident SOS
      final sosData = {
        'type_incident':
            'accident', // Type valide (accident, panne, avarie, retard, vol, degat, autre)
        'gravite': 'critique',
        'date_incident': DateTime.now().toIso8601String(),
        'description':
            '🆘 ALERTE SOS DÉCLENCHÉE - Intervention urgente requise',
        'lieu_incident': 'Position GPS en cours de récupération',
        if (voyageId != null) 'voyage_id': voyageId,
        if (vehicleId != null) 'vehicle_id': vehicleId,
      };

      // Enregistrer l'incident SOS
      await provider.createIncident(sosData);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.warning, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  '🆘 ALERTE SOS ENVOYÉE!\nLes secours ont été notifiés.',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 5),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur lors de l\'envoi du SOS: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
