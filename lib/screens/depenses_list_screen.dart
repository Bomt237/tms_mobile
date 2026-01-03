import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/depense.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../services/sync_service.dart';
import '../utils/app_theme.dart';
import 'depense_screen.dart';

class DepensesListScreen extends StatefulWidget {
  final Voyage? voyage;
  final int? vehicleId; // Filtrer par véhicule

  const DepensesListScreen({Key? key, this.voyage, this.vehicleId}) : super(key: key);

  @override
  State<DepensesListScreen> createState() => _DepensesListScreenState();
}

class _DepensesListScreenState extends State<DepensesListScreen> {
  String _selectedStatusFilter = 'tous';
  String? _selectedTypeFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.voyage != null
              ? 'Dépenses - ${widget.voyage!.name}'
              : widget.vehicleId != null
                  ? 'Dépenses du Véhicule'
                  : 'Mes Dépenses',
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
            icon: Icon(Icons.add),
            tooltip: 'Ajouter une dépense',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DepenseScreen(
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
          List<Depense> depenses = provider.expenses;

          // Filtrer par voyage si spécifié
          if (widget.voyage != null) {
            depenses = depenses
                .where((d) => d.voyageId != null && d.voyageId == widget.voyage!.id)
                .toList();
          }

          // Filtrer par véhicule si spécifié
          if (widget.vehicleId != null) {
            depenses = depenses
                .where((d) => d.vehicleId == widget.vehicleId)
                .toList();
          }

          // Filtrer par statut
          if (_selectedStatusFilter != 'tous') {
            depenses = depenses
                .where((d) => d.status == _selectedStatusFilter)
                .toList();
          }

          // Filtrer par type
          if (_selectedTypeFilter != null) {
            depenses = depenses
                .where((d) => d.typeDepense.name == _selectedTypeFilter)
                .toList();
          }

          // Trier par date (plus récent en premier)
          depenses.sort((a, b) => b.dateDepense.compareTo(a.dateDepense));

          return Column(
            children: [
              // Filtres
              _buildFilters(theme, colorScheme),
              // Liste des dépenses
              Expanded(
                child: depenses.isEmpty
                    ? _buildEmptyState(theme, colorScheme)
                    : RefreshIndicator(
                        onRefresh: () async {
                          final provider = Provider.of<AppProvider>(context, listen: false);
                          await provider.loadExpenses();
                          await SyncService().performFullSync();
                        },
                        child: ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: depenses.length,
                          itemBuilder: (context, index) {
                            return _buildDepenseCard(
                              depenses[index],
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

  Widget _buildFilters(ThemeData theme, ColorScheme colorScheme) {
    final statusFilters = [
      {'value': 'tous', 'label': 'Tous', 'icon': Icons.list},
      {'value': 'a_valider', 'label': 'À valider', 'icon': Icons.pending},
      {'value': 'validee', 'label': 'Validées', 'icon': Icons.check_circle},
      {'value': 'payee', 'label': 'Payées', 'icon': Icons.payment},
      {'value': 'refusee', 'label': 'Refusées', 'icon': Icons.cancel},
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filtres',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Container(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: statusFilters.length,
              itemBuilder: (context, index) {
                final filter = statusFilters[index];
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
          ),
        ],
      ),
    );
  }

  Widget _buildDepenseCard(
    Depense depense,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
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
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    depense.typeDepense.icon,
                    color: AppTheme.primaryColor,
                    size: 24,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        depense.typeDepense.displayName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _formatMontant(depense.montantHt),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Badge statut
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(depense.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _getStatusLabel(depense.status),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: _getStatusColor(depense.status),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              depense.description,
              style: theme.textTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
            SizedBox(height: 12),
            // Nom du voyage si disponible
            if (depense.voyageId != null)
              Consumer<AppProvider>(
                builder: (context, provider, child) {
                  try {
                    final voyage = provider.voyages.firstWhere(
                      (v) => v.id == depense.voyageId,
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
                  _formatDateTime(depense.dateDepense),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                if (depense.litreCarburant != null) ...[
                  SizedBox(width: 16),
                  Icon(
                    Icons.local_gas_station,
                    size: 16,
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                  SizedBox(width: 4),
                  Text(
                    '${depense.litreCarburant!.toStringAsFixed(1)} L',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ],
            ),
          ],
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
            Icons.receipt_long,
            size: 64,
            color: colorScheme.onSurface.withOpacity(0.3),
          ),
          SizedBox(height: 16),
          Text(
            'Aucune dépense',
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          SizedBox(height: 8),
          Text(
            widget.voyage != null
                ? 'Ajoutez une dépense pour ce voyage'
                : 'Ajoutez votre première dépense',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'a_valider':
        return Colors.orange;
      case 'validee':
        return Colors.blue;
      case 'payee':
        return Colors.green;
      case 'refusee':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'a_valider':
        return 'À valider';
      case 'validee':
        return 'Validée';
      case 'payee':
        return 'Payée';
      case 'refusee':
        return 'Refusée';
      default:
        return status;
    }
  }

  String _formatMontant(double montant) {
    return '${montant.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    ).trim()} FCFA';
  }

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

