import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latlong2/latlong.dart';
import 'package:tms_mobile/screens/vehicle_documents_screen.dart';
import 'package:image_picker/image_picker.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../services/odoo_service_clean.dart';
import '../utils/app_theme.dart';
import 'chargement_screen.dart';
import 'dechargement_screen.dart';
import 'feedback_screen.dart';
import 'maps_navigation_screen.dart';
import '../models/incident.dart';
import '../models/depense.dart';
import 'incidents_list_screen.dart';
import 'depenses_list_screen.dart';
import '../models/media_file.dart';

class VoyageDetailScreen extends StatefulWidget {
  final Voyage voyage;

  const VoyageDetailScreen({super.key, required this.voyage});

  @override
  State<VoyageDetailScreen> createState() => _VoyageDetailScreenState();
}

class _VoyageDetailScreenState extends State<VoyageDetailScreen> {
  late Voyage _voyage;
  int _currentTabIndex = 0;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _voyage = widget.voyage;
    _loadAdditionalData();
    Future.microtask(() {
      context.read<AppProvider>().chargerVoyageComplet(widget.voyage.id);
    });
  }

  Future<void> _loadAdditionalData() async {
    try {
      print('🔍 Chargement données supplémentaires pour voyage ID: ${widget.voyage.id}');
      final odooService = OdooService();

      // 1. Recharger le voyage pour avoir les dernières données
      final voyageMaj = await odooService.getVoyageById(widget.voyage.id);

      if (voyageMaj != null) {
        setState(() {
          _voyage = voyageMaj;
        });
        print('✅ Voyage mis à jour: ${voyageMaj.name}');
      }

      // 2. Charger la cargaison (IMPORTANT : avec voyage.id, pas cargaison.id)
      await _chargerCargaison();

    } catch (e) {
      print('❌ Erreur chargement données supplémentaires: $e');
    }
  }

  Future<void> _chargerCargaison() async {
    try {
      final odooService = OdooService();

      // CORRECTION ICI : Utilisez _voyage.id (ID du voyage)
      final cargaison = await odooService.getCargaisonParVoyageId(_voyage.id);

      if (cargaison != null) {
        setState(() {
          _voyage = _voyage.copyWith(cargaison: cargaison);
        });
        print('✅ Cargaison chargée: ${cargaison.produits.length} produits');

        // Afficher les détails pour déboguer
        print('📦 Détails cargaison:');
        print('   - Nom: ${cargaison.name}');
        print('   - Poids total: ${cargaison.poidsTotal} kg');
        print('   - Nombre de produits: ${cargaison.produits.length}');
        if (cargaison.produits.isNotEmpty) {
          for (var produit in cargaison.produits.take(3)) {
            print('   - Produit: ${produit.name}, ${produit.quantitePrevue} ${produit.unite}');
          }
        }
      } else {
        print('⚠️ Aucune cargaison trouvée pour ce voyage');

        // Même si pas de cargaison, mettez à jour avec une cargaison vide explicite
        setState(() {
          _voyage = _voyage.copyWith(
            cargaison: Cargaison(
              id: _voyage.id, // Utilisez voyage.id comme ID
              name: 'Pas de cargaison',
              description: 'Aucun détail de cargaison disponible',
              poidsTotal: 0.0,
              volumeTotal: 0.0,
              produits: [],
            ),
          );
        });
      }
    } catch (e) {
      print('❌ Erreur lors du chargement de la cargaison: $e');
      print('Stack trace: ${e.toString()}');
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Détails du Voyage',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, size: 22),
            onPressed: () => _partagerVoyage(),
            tooltip: 'Partager',
          ),
          IconButton(
            icon: Icon(Icons.more_vert, size: 22),
            onPressed: () => _showMoreOptions(),
            tooltip: 'Options',
          ),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_buildModernHeader(), _buildModernActionButtons()],
            ),
          ),
        ],
        body: Column(
          children: [
            _buildTabIndicator(),
            Expanded(child: _buildTabContent()),
          ],
        ),
      ),
    );
  }

  // En-tête moderne avec gradient et design épuré
  Widget _buildModernHeader() {
    final statusColor = _getStatusColor(_voyage.status);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor.withOpacity(0.9),
            AppTheme.primaryColor.withOpacity(0.7),
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statut et badge retard
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _voyage.statusDisplay.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                SizedBox(width: 6),
                if (_voyage.estEnRetard)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.schedule, color: Colors.white, size: 12),
                        SizedBox(width: 3),
                        Text(
                          'RETARD',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            SizedBox(height: 8),

            // Itinéraire principal
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.place, color: statusColor, size: 18),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_voyage.agencesDepart.isNotEmpty ? _voyage.agencesDepart.first.name : "Aucune"} → ${_voyage.agencesArrivee.isNotEmpty ? _voyage.agencesArrivee.first.name : "Aucune"}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        _voyage.name,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 12),

            // Informations clés
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildHeaderInfo(
                    Icons.schedule,
                    'Départ',
                    _formatDateTime(_voyage.dateDepartPrevue),
                  ),
                  _buildHeaderInfo(
                    Icons.flag,
                    'Arrivée',
                    _formatDateTime(_voyage.dateArriveePrevue),
                  ),
                  if (_voyage.compteurDepart != null)
                    _buildHeaderInfo(
                      Icons.speed,
                      'Odomètre',
                      '${_voyage.compteurDepart} km',
                    ),
                ],
              ),
            ),

            SizedBox(height: 10),

            // Véhicule et chauffeur
            Wrap(
              spacing: 8,
              runSpacing: 8,

              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => VehicleDocumentsScreen(
                          vehicleId: _voyage.vehicle.id,
                          vehicleName: _voyage.vehicle.name,
                        ),
                      ),
                    );
                  },
                  child: _buildModernChip(
                    Icons.directions_car,
                    _voyage.vehicle.name,
                  ),
                ),
                _buildModernChip(Icons.person, _voyage.chauffeur.name),
                _buildModernChip(Icons.inventory_2, _voyage.cargaison.name),
              ],
            ),

            // Instructions particulières
            if (_voyage.instructionsParticulieres != null &&
                _voyage.instructionsParticulieres!.trim().isNotEmpty) ...[
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withOpacity(0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.amber[800],
                      size: 18,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _voyage.instructionsParticulieres!,
                        style: TextStyle(
                          color: Colors.amber[900],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderInfo(IconData icon, String title, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 11),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // Boutons d'action modernes avec design matériel
  Widget _buildModernActionButtons() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Column(
        children: [
          // Bouton d'état principal (un seul visible selon le statut)
          Builder(
            builder: (context) {
              if (_voyage.peutDemarrer) {
                return _buildPrimaryStatusButton(
                  'DÉMARRER',
                  Icons.play_arrow_rounded,
                  Colors.green,
                  _demarrerVoyage,
                );
              } else if (_voyage.peutArriver) {
                return _buildPrimaryStatusButton(
                  'ARRIVÉE',
                  Icons.flag_rounded,
                  Colors.blue,
                  _arriveeDestination,
                );
              } else if (_voyage.peutDemarrerRetour) {
                return _buildPrimaryStatusButton(
                  'RETOUR',
                  Icons.replay_rounded,
                  Colors.orange,
                  _demarrerRetour,
                );
              } else if (_voyage.peutTerminer) {
                return _buildPrimaryStatusButton(
                  'TERMINER',
                  Icons.check_circle_rounded,
                  Colors.red,
                  _terminerMission,
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),

          SizedBox(height: 12),

          // Boutons d'action rapides
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                _buildQuickAction(
                  Icons.warning_amber_rounded,
                  'Incident',
                  Colors.orange,
                  _signalerIncident,
                ),
                _buildQuickAction(
                  Icons.attach_money_rounded,
                  'Dépense',
                  Colors.green,
                  _nouvelleDepense,
                ),
                _buildQuickAction(
                  Icons.map_rounded,
                  'Carte',
                  Colors.blue,
                  _voirCarte,
                ),
                _buildQuickAction(
                  Icons.photo_camera_rounded,
                  'Photos',
                  Colors.purple,
                  _prendrePhotos,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryStatusButton(
    String text,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 22),
        label: Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Text(
            text,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          shadowColor: color.withOpacity(0.3),
          elevation: 3,
        ),
      ),
    );
  }

  Widget _buildQuickAction(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Indicateur d'onglets moderne
  Widget _buildTabIndicator() {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            _buildTabItem('Informations', 0),
            _buildTabItem('Chargement', 1),
            _buildTabItem('Déchargement', 2),
            _buildTabItem('Feedback', 3),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String label, int index) {
    bool isSelected = _currentTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTabIndex = index),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected ? AppTheme.primaryColor : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  // Contenu des onglets
  Widget _buildTabContent() {
    switch (_currentTabIndex) {
      case 0:
        return _buildInformationsTab();
      case 1:
        return _buildChargementTab();
      case 2:
        return _buildDechargementTab();
      case 3:
        return _buildFeedbackTab();
      default:
        return _buildInformationsTab();
    }
  }

  // Onglet Informations moderne
  Widget _buildInformationsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          _buildModernInfoSection(
            title: 'Cargaison',
            icon: Icons.inventory_2_rounded,
            children: [
              _buildInfoRow('Description', _voyage.cargaison.description),
              _buildInfoRow(
                'Poids total',
                '${_voyage.cargaison.poidsTotal} kg',
              ),
              _buildInfoRow(
                'Volume total',
                '${_voyage.cargaison.volumeTotal} m³',
              ),
              if (_voyage.cargaison.instructionsSpeciales != null) ...[
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withOpacity(0.1)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue, size: 16),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _voyage.cargaison.instructionsSpeciales!,
                          style: TextStyle(
                            color: Colors.blue[800],
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              if (_voyage.cargaison.produits.isNotEmpty) ...[
                SizedBox(height: 12),
                Text(
                  'Produits:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 8),
                ..._voyage.cargaison.produits.map(
                      (produit) => Padding(
                    padding: EdgeInsets.only(left: 8, bottom: 6),
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                produit.name,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[800],
                                ),
                              ),

                              SizedBox(height: 2),
                              Row(
                                children: [
                                  Text(
                                    'Quantité: ',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  Text(
                                    '${produit.quantitePrevue} ${produit.unite}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                ],
                              ),
                              if (produit.poidsUnitaire != null && produit.poidsUnitaire! > 0)
                                Row(
                                  children: [
                                    Text(
                                      'Poids unitaire: ',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    Text(
                                      '${produit.poidsUnitaire} kg',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ).toList(),
              ] else ...[
                SizedBox(height: 12),
                Text(
                  'Aucun produit défini',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],

            ],
          ),

          SizedBox(height: 20),


          // Section Dépenses
          Consumer<AppProvider>(
            builder: (context, provider, child) {
              final voyageDepenses = provider.expenses
                  .where((d) => d.voyageId == _voyage.id)
                  .toList();

              return _buildModernInfoSection(
                title: 'Dépenses',
                icon: Icons.attach_money_rounded,
                trailing: TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            DepensesListScreen(voyage: _voyage),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.list_alt,
                    size: 18,
                    color: AppTheme.primaryColor,
                  ),
                  label: Text(
                    'Voir tout',
                    style: TextStyle(color: AppTheme.primaryColor),
                  ),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ),
                children: [
                  if (voyageDepenses.isEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: Colors.green,
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Aucune dépense enregistrée',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.green[700],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    // Montant total
                    Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.green.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.attach_money,
                                  color: Colors.green,
                                  size: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Total: ${_formatMontant(voyageDepenses.fold<double>(0, (sum, d) => sum + d.montantHt))} FCFA',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.green[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Répartition par type
                    ..._buildDepenseTypeSummary(voyageDepenses),
                    SizedBox(height: 8),
                    // Répartition par statut
                    ..._buildDepenseStatusSummary(voyageDepenses),
                  ],
                ],
              );
            },
          ),

          SizedBox(height: 20),

          // Section Incidents
          Consumer<AppProvider>(
            builder: (context, provider, child) {
              final voyageIncidents = provider.incidents
                  .where((i) => i.voyageId == _voyage.id)
                  .toList();

              return _buildModernInfoSection(
                title: 'Incidents',
                icon: Icons.warning_amber_rounded,
                trailing: TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            IncidentsListScreen(voyage: _voyage),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.list_alt,
                    size: 18,
                    color: AppTheme.primaryColor,
                  ),
                  label: Text(
                    'Voir tout',
                    style: TextStyle(color: AppTheme.primaryColor),
                  ),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ),
                children: [
                  if (voyageIncidents.isEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: Colors.green,
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Aucun incident signalé',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.green[700],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    // Nombre total d'incidents
                    Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.orange.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.warning,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  '${voyageIncidents.length} incident${voyageIncidents.length > 1 ? 's' : ''}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.orange[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Répartition par type
                    ..._buildIncidentTypeSummary(voyageIncidents),
                    SizedBox(height: 8),
                    // Répartition par gravité
                    ..._buildIncidentGravitySummary(voyageIncidents),
                    SizedBox(height: 8),
                    // Répartition par statut
                    ..._buildIncidentStatusSummary(voyageIncidents),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildIncidentTypeSummary(List<Incident> incidents) {
    final typeCounts = <TypesIncident, int>{};
    for (final incident in incidents) {
      typeCounts[incident.typeIncident] =
          (typeCounts[incident.typeIncident] ?? 0) + 1;
    }

    if (typeCounts.isEmpty) return [];

    return [
      Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(
          'Par type:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: typeCounts.entries.map((entry) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(entry.key.icon, size: 14, color: Colors.blue),
                SizedBox(width: 4),
                Text(
                  '${entry.key.displayName}: ${entry.value}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.blue[800],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ];
  }

  List<Widget> _buildIncidentGravitySummary(List<Incident> incidents) {
    final gravityCounts = <GraviteIncident, int>{};
    for (final incident in incidents) {
      gravityCounts[incident.gravite] =
          (gravityCounts[incident.gravite] ?? 0) + 1;
    }

    if (gravityCounts.isEmpty) return [];

    return [
      Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(
          'Par gravité:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: gravityCounts.entries.map((entry) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: entry.key.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: entry.key.color.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: entry.key.color,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  '${entry.key.displayName}: ${entry.value}',
                  style: TextStyle(
                    fontSize: 11,
                    color: entry.key.color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ];
  }

  List<Widget> _buildIncidentStatusSummary(List<Incident> incidents) {
    final statusCounts = <String, int>{};
    for (final incident in incidents) {
      statusCounts[incident.status] = (statusCounts[incident.status] ?? 0) + 1;
    }

    if (statusCounts.isEmpty) return [];

    return [
      Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(
          'Par statut:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: statusCounts.entries.map((entry) {
          final statusColor = _getIncidentStatusColor(entry.key);
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Text(
              '${_getIncidentStatusLabel(entry.key)}: ${entry.value}',
              style: TextStyle(
                fontSize: 11,
                color: statusColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
      ),
    ];
  }

  Color _getIncidentStatusColor(String status) {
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

  String _getIncidentStatusLabel(String status) {
    switch (status) {
      case 'signale':
        return 'Signalé';
      case 'en_cours':
        return 'En cours';
      case 'resolu':
        return 'Résolu';
      case 'ferme':
        return 'Fermé';
      default:
        return status;
    }
  }

  List<Widget> _buildDepenseTypeSummary(List<Depense> depenses) {
    final typeCounts = <TypesDepense, double>{};
    for (final depense in depenses) {
      typeCounts[depense.typeDepense] =
          (typeCounts[depense.typeDepense] ?? 0) + depense.montantHt;
    }

    if (typeCounts.isEmpty) return [];

    return [
      Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(
          'Par type:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: typeCounts.entries.map((entry) {
          final count = depenses
              .where((d) => d.typeDepense == entry.key)
              .length;
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(entry.key.icon, size: 14, color: Colors.blue),
                SizedBox(width: 4),
                Text(
                  '${entry.key.displayName}: ${_formatMontant(entry.value)} FCFA ($count)',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.blue[800],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ];
  }

  List<Widget> _buildDepenseStatusSummary(List<Depense> depenses) {
    final statusCounts = <String, double>{};
    for (final depense in depenses) {
      statusCounts[depense.status] =
          (statusCounts[depense.status] ?? 0) + depense.montantHt;
    }

    if (statusCounts.isEmpty) return [];

    return [
      Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(
          'Par statut:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey[600],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: statusCounts.entries.map((entry) {
          final statusColor = _getDepenseStatusColor(entry.key);
          final count = depenses.where((d) => d.status == entry.key).length;
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Text(
              '${_getDepenseStatusLabel(entry.key)}: ${_formatMontant(entry.value)} FCFA ($count)',
              style: TextStyle(
                fontSize: 11,
                color: statusColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
      ),
    ];
  }

  Color _getDepenseStatusColor(String status) {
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

  String _getDepenseStatusLabel(String status) {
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
    return montant
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]} ',
        )
        .trim();
  }

  Widget _buildModernInfoSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
    Widget? trailing,
  }) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppTheme.primaryColor, size: 20),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                if (trailing != null) trailing,
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Onglets existants (conservés mais avec design cohérent)
  Widget _buildChargementTab() {
    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ChargementScreen(voyage: _voyage),
      ),
    );
  }

  Widget _buildDechargementTab() {
    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: DechargementScreen(voyage: _voyage),
      ),
    );
  }

  Widget _buildFeedbackTab() {
    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: FeedbackScreen(voyage: _voyage),
      ),
    );
  }

  Widget _buildModernChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Méthodes d'action (conservées mais avec design amélioré)
  void _demarrerVoyage() => _showModernOdometerDialog(
    title: 'Démarrer le Voyage',
    message: 'Saisissez l\'odomètre de départ pour commencer le voyage',
    icon: Icons.play_arrow_rounded,
    onConfirm: (odometre) async {
      try {
        final provider = Provider.of<AppProvider>(context, listen: false);
        await provider.startVoyage(_voyage.id, odometre);
        _updateVoyage();
        _showSuccessSnackbar('Voyage démarré avec succès');
      } catch (e) {
        _showErrorSnackbar('Erreur: $e');
      }
    },
  );

  void _arriveeDestination() => _showModernOdometerDialog(
    title: 'Arrivée à Destination',
    message: 'Saisissez l\'odomètre d\'arrivée',
    icon: Icons.flag_rounded,
    confirmLabel: 'Terminée',
    onConfirm: (odometre) async {
      try {
        final provider = Provider.of<AppProvider>(context, listen: false);
        // Respecte le workflow Odoo: passe à "arrivee" au clic Arrivée
        await provider.arriveeVoyage(_voyage.id, odometre);
        _updateVoyage();
        _showSuccessSnackbar('Arrivée enregistrée avec succès');
      } catch (e) {
        _showErrorSnackbar('Erreur: $e');
      }
    },
  );

  void _demarrerRetour() async {
    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      await provider.retourVoyage(_voyage.id);
      _updateVoyage();
      _showSuccessSnackbar('Retour démarré avec succès');
    } catch (e) {
      _showErrorSnackbar('Erreur: $e');
    }
  }

  void _terminerMission() => _showModernOdometerDialog(
    title: 'Terminer la Mission',
    message: 'Saisissez l\'odomètre final',
    icon: Icons.check_circle_rounded,
    confirmLabel: 'Terminée',
    onConfirm: (odometre) async {
      try {
        final provider = Provider.of<AppProvider>(context, listen: false);
        await provider.finishVoyage(_voyage.id, odometre);
        _updateVoyage();
        _showSuccessSnackbar('Mission terminée avec succès');
      } catch (e) {
        _showErrorSnackbar('Erreur: $e');
      }
    },
  );

  void _signalerIncident() {
    _showAddIncidentDialog();
  }

  void _nouvelleDepense() {
    _showAddDepenseDialog();
  }

  void _voirCarte() {
    if (_isNavigating) return;

    // Essayer d'abord l'agence d'arrivée
    final arrivee = _voyage.agencesArrivee;

    if (arrivee.first.latitude != null && arrivee.first.longitude != null) {
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(
              arrivee.first.latitude!,
              arrivee.first.longitude!,
            ),
            destinationName: arrivee.first.name ?? 'Agence d arrivee',
          ),
        ),
      ).then((_) => _isNavigating = false);
      return;
    }

    // Sinon, essayer l'agence de départ
    final depart = _voyage.agencesDepart;

    if (depart.first.latitude != null && depart.first.longitude != null) {
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(
              depart.first.latitude!,
              depart.first.longitude!,
            ),
            destinationName: depart.first.name ?? 'Agence de départ',
          ),
        ),
      ).then((_) => _isNavigating = false);
      return;
    }

    // Sinon, essayer les coordonnées GPS du voyage (latitudeArrivee/longitudeArrivee)
    if (_voyage.latitudeArrivee != null && _voyage.longitudeArrivee != null) {
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(
              _voyage.latitudeArrivee!,
              _voyage.longitudeArrivee!,
            ),
            destinationName: 'Destination',
          ),
        ),
      ).then((_) => _isNavigating = false);
      return;
    }

    // Sinon, essayer les positions GPS du voyage
    if (_voyage.positionsGps.isNotEmpty) {
      final lastPosition = _voyage.positionsGps.last;
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(lastPosition.latitude, lastPosition.longitude),
            destinationName: 'Dernière position GPS',
          ),
        ),
      ).then((_) => _isNavigating = false);
      return;
    }

    // Aucune coordonnée GPS disponible
    _showWarningSnackbar('Coordonnées GPS de destination non disponibles');
  }

  void _prendrePhotos() {
    // Implémentation pour prendre des photos
    _showInfoSnackbar('Fonctionnalité photo bientôt disponible');
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 20),
            _buildMenuOption(Icons.history, 'Historique', () {}),
            _buildMenuOption(Icons.print, 'Imprimer', () {}),
            _buildMenuOption(Icons.archive, 'Archiver', () {}),
            _buildMenuOption(Icons.notifications, 'Notifications', () {}),
            _buildMenuOption(Icons.help, 'Aide', () {}),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  void _showModernOdometerDialog({
    required String title,
    required String message,
    required IconData icon,
    String confirmLabel = 'Confirmer',
    required Function(int) onConfirm,
  }) {
    final odometreController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppTheme.primaryColor, size: 30),
              ),
              SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
              SizedBox(height: 20),
              TextField(
                controller: odometreController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Odomètre (km)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.speed_rounded),
                ),
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Annuler'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final odometre = int.tryParse(odometreController.text);
                        if (odometre != null) {
                          Navigator.pop(context);
                          onConfirm(odometre);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(confirmLabel),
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

  void _partagerVoyage() {
    final String details =
        '''
📦 Voyage: ${_voyage.name}
🚀 Départ: ${_voyage.agencesDepart.first.name}
📍 Arrivée: ${_voyage.agencesArrivee.first.name}
📅 Date: ${_formatDateTime(_voyage.dateDepartPrevue)}
📊 Statut: ${_voyage.statusDisplay}
    ''';

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.share_rounded, size: 40, color: AppTheme.primaryColor),
              SizedBox(height: 16),
              Text(
                'Partager le voyage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(details, style: TextStyle(fontSize: 13)),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Annuler'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _showSuccessSnackbar(
                          'Détails copiés dans le presse-papier',
                        );
                      },
                      child: Text('Copier'),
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

  // Méthodes utilitaires
  void _updateVoyage() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    setState(() {
      _voyage = provider.voyages.firstWhere((v) => v.id == _voyage.id);
    });
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.error, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showWarningSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.warning, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showInfoSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.info, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.blue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'planifie':
        return Colors.blue;
      case 'en_cours':
        return Colors.green;
      case 'en_retour':
        return Colors.orange;
      case 'termine':
        return Colors.grey;
      default:
        return Colors.orange;
    }
  }

  // Modal d'ajout d'incident
  void _showAddIncidentDialog() {
    final descriptionCtrl = TextEditingController();
    final lieuCtrl = TextEditingController();
    final observationsCtrl = TextEditingController();
    TypesIncident selectedType = TypesIncident.panne;
    GraviteIncident selectedGravite = GraviteIncident.modere;
    DateTime selectedDate = DateTime.now();
    MediaFile? photoFile;
    MediaFile? videoFile;
    bool isSaving = false;

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          // 📸 Fonctions de capture définies ICI dans le builder du StatefulBuilder
          final picker = ImagePicker();

          Future<void> takePhoto() async {
            try {
              final XFile? picked = await picker.pickImage(
                source: ImageSource.camera,
                imageQuality: 85,
              );
              if (picked != null && context.mounted) {
                final bytes = await picked.readAsBytes();
                setDialogState(() {
                  photoFile = MediaFile(
                    fileName: picked.name,
                    bytes: bytes,
                    mimetype: 'image/jpeg',
                    path: picked.path,
                    size: bytes.length,
                  );
                });
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Erreur photo: $e')),
                );
              }
            }
          }

          Future<void> takeVideo() async {
            try {
              final XFile? picked = await picker.pickVideo(
                source: ImageSource.camera,
                maxDuration: const Duration(minutes: 5),
              );
              if (picked != null && context.mounted) {
                final bytes = await picked.readAsBytes();
                setDialogState(() {
                  videoFile = MediaFile(
                    fileName: picked.name,
                    bytes: bytes,
                    mimetype: 'video/mp4',
                    path: picked.path,
                    size: bytes.length,
                  );
                });
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Erreur vidéo: $e')),
                );
              }
            }
          }

          return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 500,
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header avec gradient
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange, Colors.orange.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Signaler un Incident',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Voyage: ${_voyage.name}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isSaving)
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                    ],
                  ),
                ),
                // Contenu scrollable
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(24),
                    children: [
                      // Type et Gravité
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<TypesIncident>(
                              value: selectedType,
                              decoration: InputDecoration(
                                labelText: 'Type',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                prefixIcon: Icon(Icons.category),
                              ),
                              items: TypesIncident.values.map((type) {
                                return DropdownMenuItem(
                                  value: type,
                                  child: Row(
                                    children: [
                                      Icon(type.icon, size: 18),
                                      SizedBox(width: 8),
                                      Text(type.displayName),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: isSaving
                                  ? null
                                  : (value) {
                                      setDialogState(() {
                                        selectedType = value!;
                                      });
                                    },
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: DropdownButtonFormField<GraviteIncident>(
                              value: selectedGravite,
                              decoration: InputDecoration(
                                labelText: 'Gravité',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                prefixIcon: Icon(Icons.priority_high),
                              ),
                              items: GraviteIncident.values.map((gravite) {
                                return DropdownMenuItem(
                                  value: gravite,
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: gravite.color,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text(gravite.displayName),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: isSaving
                                  ? null
                                  : (value) {
                                      setDialogState(() {
                                        selectedGravite = value!;
                                      });
                                    },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Description
                      TextFormField(
                        controller: descriptionCtrl,
                        maxLines: 4,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Description *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.description),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Lieu
                      TextFormField(
                        controller: lieuCtrl,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Lieu',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.location_on),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Date
                      InkWell(
                        onTap: isSaving
                            ? null
                            : () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: selectedDate,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime.now(),
                                );
                                if (date != null) {
                                  setDialogState(() {
                                    selectedDate = date;
                                  });
                                }
                              },
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Date',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Observations
                      TextFormField(
                        controller: observationsCtrl,
                        maxLines: 3,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Observations',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.note),
                        ),
                      ),
                      SizedBox(height: 24),
                      // 📸 PREUVES VISUELLES
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.photo_library_rounded, color: Colors.blue, size: 20),
                                SizedBox(width: 8),
                                Text('Preuves Visuelles', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                SizedBox(width: 8),
                                Text('(Optionnel)', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: isSaving ? null : takePhoto,
                                    icon: Icon(Icons.photo_camera_rounded),
                                    label: Text('Photo'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue.withOpacity(0.1),
                                      foregroundColor: Colors.blue,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: isSaving ? null : takeVideo,
                                    icon: Icon(Icons.videocam_rounded),
                                    label: Text('Vidéo'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.withOpacity(0.1),
                                      foregroundColor: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (photoFile != null || videoFile != null) ...[
                              SizedBox(height: 12),
                              if (photoFile != null)
                                Row(
                                  children: [
                                    Icon(Icons.photo_rounded, color: Colors.blue, size: 16),
                                    SizedBox(width: 8),
                                    Expanded(child: Text('📷 ${photoFile!.fileName}', overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12))),
                                    InkWell(onTap: () => setDialogState(() => photoFile = null), child: Icon(Icons.close, size: 16, color: Colors.red)),
                                  ],
                                ),
                              if (videoFile != null) ...[
                                if (photoFile != null) SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.video_library_rounded, color: Colors.green, size: 16),
                                    SizedBox(width: 8),
                                    Expanded(child: Text('🎥 ${videoFile!.fileName}', overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12))),
                                    InkWell(onTap: () => setDialogState(() => videoFile = null), child: Icon(Icons.close, size: 16, color: Colors.red)),
                                  ],
                                ),
                              ],
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Footer avec boutons
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (!isSaving)
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Annuler'),
                        ),
                      SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: isSaving
                            ? null
                            : () async {
                                if (descriptionCtrl.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Veuillez saisir une description',
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                setDialogState(() => isSaving = true);
                                try {
                                  final provider = Provider.of<AppProvider>(
                                    context,
                                    listen: false,
                                  );
                                  await provider.createIncident(
                                    {
                                      'voyage_id': _voyage.id,
                                      'type_incident': selectedType.name,
                                      'gravite': selectedGravite.name,
                                      'description': descriptionCtrl.text.trim(),
                                      'lieu_incident': lieuCtrl.text.trim(),
                                      'date_incident': selectedDate.toIso8601String(),
                                      'observations': observationsCtrl.text.trim(),
                                    },
                                    photos: photoFile != null ? [photoFile!] : [],
                                    videos: videoFile != null ? [videoFile!] : [],
                                  );
                                  if (mounted) {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Incident créé avec succès',
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                    setState(() {});
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Erreur: $e'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    setDialogState(() => isSaving = false);
                                  }
                                }
                              },
                        icon: isSaving
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Icon(Icons.save),
                        label: Text(
                          isSaving ? 'Enregistrement...' : 'Enregistrer',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );  // Ferme Dialog
        },  // Ferme le builder du StatefulBuilder
      ),
    );
  }

  // Modal d'ajout de dépense
  void _showAddDepenseDialog() {
    final montantCtrl = TextEditingController();
    final descriptionCtrl = TextEditingController();
    final lieuCtrl = TextEditingController();
    final observationsCtrl = TextEditingController();
    TypesDepense selectedType = TypesDepense.carburant;
    DateTime selectedDate = DateTime.now();
    MediaFile? photoFile;
    MediaFile? videoFile;
    bool isSaving = false;

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          // 📸 Fonctions de capture définies ICI dans le builder du StatefulBuilder
          final picker = ImagePicker();

          Future<void> takePhoto() async {
            try {
              final XFile? picked = await picker.pickImage(
                source: ImageSource.camera,
                imageQuality: 85,
              );
              if (picked != null && context.mounted) {
                final bytes = await picked.readAsBytes();
                setDialogState(() {
                  photoFile = MediaFile(
                    fileName: picked.name,
                    bytes: bytes,
                    mimetype: 'image/jpeg',
                    path: picked.path,
                    size: bytes.length,
                  );
                });
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Erreur photo: $e')),
                );
              }
            }
          }

          Future<void> takeVideo() async {
            try {
              final XFile? picked = await picker.pickVideo(
                source: ImageSource.camera,
                maxDuration: const Duration(minutes: 5),
              );
              if (picked != null && context.mounted) {
                final bytes = await picked.readAsBytes();
                setDialogState(() {
                  videoFile = MediaFile(
                    fileName: picked.name,
                    bytes: bytes,
                    mimetype: 'video/mp4',
                    path: picked.path,
                    size: bytes.length,
                  );
                });
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Erreur vidéo: $e')),
                );
              }
            }
          }

          return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 500,
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header avec gradient
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green, Colors.green.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.attach_money_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nouvelle Dépense',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Voyage: ${_voyage.name}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isSaving)
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                    ],
                  ),
                ),
                // Contenu scrollable
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(24),
                    children: [
                      // Type de dépense
                      DropdownButtonFormField<TypesDepense>(
                        value: selectedType,
                        decoration: InputDecoration(
                          labelText: 'Type de dépense *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.category),
                        ),
                        items: TypesDepense.values.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Row(
                              children: [
                                Icon(type.icon, size: 18),
                                SizedBox(width: 8),
                                Text(type.displayName),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: isSaving
                            ? null
                            : (value) {
                                setDialogState(() {
                                  selectedType = value!;
                                });
                              },
                      ),
                      SizedBox(height: 16),
                      // Montant
                      TextFormField(
                        controller: montantCtrl,
                        keyboardType: TextInputType.number,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Montant (FCFA) *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.attach_money),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Description
                      TextFormField(
                        controller: descriptionCtrl,
                        maxLines: 3,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Description *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.description),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Lieu
                      TextFormField(
                        controller: lieuCtrl,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Lieu',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.location_on),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Date
                      InkWell(
                        onTap: isSaving
                            ? null
                            : () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: selectedDate,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime.now(),
                                );
                                if (date != null) {
                                  setDialogState(() {
                                    selectedDate = date;
                                  });
                                }
                              },
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Date',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Observations
                      TextFormField(
                        controller: observationsCtrl,
                        maxLines: 3,
                        enabled: !isSaving,
                        decoration: InputDecoration(
                          labelText: 'Observations',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.note),
                        ),
                      ),
                    ],
                  ),
                ),
                // Footer avec boutons
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (!isSaving)
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Annuler'),
                        ),
                      SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: isSaving
                            ? null
                            : () async {
                                if (montantCtrl.text.isEmpty ||
                                    descriptionCtrl.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Veuillez remplir tous les champs requis',
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                final montant = double.tryParse(
                                  montantCtrl.text,
                                );
                                if (montant == null || montant <= 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Montant invalide'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                setDialogState(() => isSaving = true);
                                try {
                                  final provider = Provider.of<AppProvider>(
                                    context,
                                    listen: false,
                                  );
                                  await provider.createExpense({
                                    'voyageId': _voyage.id,
                                    'typeDepense': selectedType.name,
                                    'montantHt': montant,
                                    'description': descriptionCtrl.text.trim(),
                                    'lieu': lieuCtrl.text.trim(),
                                    'date': selectedDate.toIso8601String(),
                                    'observations': observationsCtrl.text
                                        .trim(),
                                  });
                                  if (mounted) {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Dépense créée avec succès',
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                    setState(() {});
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Erreur: $e'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    setDialogState(() => isSaving = false);
                                  }
                                }
                              },
                        icon: isSaving
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Icon(Icons.save),
                        label: Text(
                          isSaving ? 'Enregistrement...' : 'Enregistrer',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );  // Ferme Dialog
        },  // Ferme le builder du StatefulBuilder
      ),
    );
  }
}
