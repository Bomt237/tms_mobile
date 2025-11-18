import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:tms_mobile/services/sync_service.dart';
import 'package:tms_mobile/screens/vehicle_documents_screen.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import 'chargement_screen.dart';
import 'dechargement_screen.dart';
import 'depense_screen.dart';
import 'depenses_list_screen.dart';
import 'incident_screen.dart';
import 'incidents_list_screen.dart';
import 'maps_navigation_screen.dart';
import '../services/odoo_service_clean.dart';
import '../models/incident.dart';
import '../models/depense.dart';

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
                        '${_voyage.agenceDepart.name} → ${_voyage.agenceArrivee.name}',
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

  Widget _buildStatusButton(
    String text,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return Material(
      borderRadius: BorderRadius.circular(12),
      elevation: 2,
      child: Container(
        width: 120,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: Text(
            text,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            shadowColor: color.withOpacity(0.3),
          ),
        ),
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
            title: 'Véhicule',
            icon: Icons.directions_car_rounded,
            trailing: TextButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VehicleDocumentsScreen(
                      vehicleId: _voyage.vehicle.id,
                      vehicleName: _voyage.vehicle.name,
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.description_outlined,
                size: 18,
                color: AppTheme.primaryColor,
              ),
              label: Text(
                'Documents',
                style: TextStyle(color: AppTheme.primaryColor),
              ),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
            ),
            children: [
              _buildInfoRow('Nom', _voyage.vehicle.name),
              if (_voyage.vehicle.licensePlate != null)
                _buildInfoRow('Plaque', _voyage.vehicle.licensePlate!),
              if (_voyage.vehicle.model != null)
                _buildInfoRow('Modèle', _voyage.vehicle.model!),
              if (_voyage.vehicle.brand != null)
                _buildInfoRow('Marque', _voyage.vehicle.brand!),
              if (_voyage.vehicle.odometer != null)
                _buildInfoRow('Odomètre', '${_voyage.vehicle.odometer} km'),
            ],
          ),

          SizedBox(height: 20),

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
                        child: Text(
                          '${produit.name}: ${produit.quantitePrevue} ${produit.unite}',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _buildModernInfoSection(
                  title: 'Agence Départ',
                  icon: Icons.location_on_rounded,
                  children: [
                    _buildInfoRow('Nom', _voyage.agenceDepart.name),
                    _buildInfoRow('Adresse', _voyage.agenceDepart.adresse),
                    if (_voyage.agenceDepart.ville != null)
                      _buildInfoRow('Ville', _voyage.agenceDepart.ville!),
                    if (_voyage.agenceDepart.contact != null)
                      _buildInfoRow('Contact', _voyage.agenceDepart.contact!),
                    if (_voyage.agenceDepart.telephone != null)
                      _buildInfoRow(
                        'Téléphone',
                        _voyage.agenceDepart.telephone!,
                      ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildModernInfoSection(
                  title: 'Agence Arrivée',
                  icon: Icons.flag_rounded,
                  children: [
                    _buildInfoRow('Nom', _voyage.agenceArrivee.name),
                    _buildInfoRow('Adresse', _voyage.agenceArrivee.adresse),
                    if (_voyage.agenceArrivee.ville != null)
                      _buildInfoRow('Ville', _voyage.agenceArrivee.ville!),
                    if (_voyage.agenceArrivee.contact != null)
                      _buildInfoRow('Contact', _voyage.agenceArrivee.contact!),
                    if (_voyage.agenceArrivee.telephone != null)
                      _buildInfoRow(
                        'Téléphone',
                        _voyage.agenceArrivee.telephone!,
                      ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          _buildModernInfoSection(
            title: 'Chauffeur',
            icon: Icons.person_rounded,
            children: [
              _buildInfoRow('Nom', _voyage.chauffeur.name),
              if (_voyage.chauffeur.email != null)
                _buildInfoRow('Email', _voyage.chauffeur.email!),
              if (_voyage.chauffeur.phone != null)
                _buildInfoRow('Téléphone', _voyage.chauffeur.phone!),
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
                    Navigator.push(
                      context,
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
                    Navigator.push(
                      context,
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
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildModernInfoSection(
            title: 'Feedback Clients',
            icon: Icons.rate_review_rounded,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: _showAddFeedbackDialog,
                    icon: Icon(Icons.add),
                    label: Text('Ajouter'),
                  ),
                ],
              ),
              FutureBuilder<List<Map<String, dynamic>>>(
                future: _loadFeedbacks(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  if (snapshot.hasError) {
                    return _buildEmptyState(
                      'Erreur de chargement des feedbacks',
                    );
                  }
                  final items = snapshot.data ?? [];
                  if (items.isEmpty) {
                    return _buildEmptyState('Aucun feedback');
                  }
                  return Column(
                    children: items
                        .map((fb) => _buildFeedbackItem(fb))
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Charger les feedbacks depuis la base locale (principe local-first)
  Future<List<Map<String, dynamic>>> _loadFeedbacks() async {
    try {
      // D'abord, charger depuis la base locale
      final db = SyncService().database;
      final localFeedbacks = await db.getFeedbacksByVoyage(_voyage.id);

      // Si on est en ligne et qu'on a des données, essayer de récupérer depuis Odoo
      // (getFeedbacks() sauvegarde automatiquement en local)
      final odooService = OdooService();
      if (odooService.isAuthenticated) {
        try {
          // Cette méthode sauvegarde automatiquement en local
          final remoteFeedbacks = await odooService.getFeedbacks(
            voyageId: _voyage.id,
          );
          // Retourner les feedbacks distants (plus à jour)
          return remoteFeedbacks;
        } catch (e) {
          // En cas d'erreur (hors ligne), utiliser les données locales
          debugPrint(
            '⚠️ Erreur lors de la récupération des feedbacks depuis Odoo: $e',
          );
        }
      }

      // Retourner les données locales
      return localFeedbacks;
    } catch (e) {
      debugPrint('❌ Erreur lors du chargement des feedbacks: $e');
      return [];
    }
  }

  Widget _buildFeedbackItem(Map<String, dynamic> fb) {
    String contactName = '';
    final contact = fb['contact_id'];
    if (contact is List && contact.length > 1) {
      contactName = contact[1]?.toString() ?? '';
    }
    final nom = (fb['nom'] ?? contactName).toString();
    final tel = (fb['telephone'] ?? '').toString();
    final lieu = (fb['lieu'] ?? '').toString();
    final obs = (fb['observation'] ?? '').toString();
    final sat = (fb['satisfaction'] ?? '').toString();
    final dateStr = (fb['date_livraison'] ?? '').toString();

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.person, color: AppTheme.primaryColor),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        nom.isEmpty ? contactName : nom,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      sat.isEmpty ? '' : sat,
                      style: TextStyle(color: Colors.grey[700], fontSize: 12),
                    ),
                  ],
                ),
                if (tel.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      tel,
                      style: TextStyle(color: Colors.grey[700], fontSize: 12),
                    ),
                  ),
                if (lieu.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      'Lieu: $lieu',
                      style: TextStyle(color: Colors.grey[700], fontSize: 12),
                    ),
                  ),
                if (dateStr.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      'Date: $dateStr',
                      style: TextStyle(color: Colors.grey[700], fontSize: 12),
                    ),
                  ),
                if (obs.isNotEmpty)
                  Padding(padding: EdgeInsets.only(top: 6), child: Text(obs)),
              ],
            ),
          ),
          SizedBox(width: 8),
          Column(
            children: [
              IconButton(
                tooltip: 'Modifier',
                icon: Icon(Icons.edit, size: 20, color: Colors.blueGrey),
                onPressed: () => _showEditFeedbackDialog(fb),
              ),
              IconButton(
                tooltip: 'Supprimer',
                icon: Icon(
                  Icons.delete_outline,
                  size: 20,
                  color: Colors.redAccent,
                ),
                onPressed: () => _confirmDeleteFeedback(fb['id'] as int),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddFeedbackDialog() {
    final nomCtrl = TextEditingController();
    final telCtrl = TextEditingController();
    final lieuCtrl = TextEditingController();
    final obsCtrl = TextEditingController();
    String? satisfactionCode;
    DateTime dateLivraison = DateTime.now();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Nouveau feedback'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomCtrl,
                decoration: InputDecoration(labelText: 'Nom'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: telCtrl,
                decoration: InputDecoration(labelText: 'Téléphone'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: lieuCtrl,
                decoration: InputDecoration(labelText: 'Lieu'),
              ),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: satisfactionCode,
                decoration: InputDecoration(labelText: 'Satisfaction'),
                items: const [
                  DropdownMenuItem(
                    value: 'tres_satisfait',
                    child: Text('Très Satisfait'),
                  ),
                  DropdownMenuItem(
                    value: 'satisfait',
                    child: Text('Satisfait'),
                  ),
                  DropdownMenuItem(value: 'neutre', child: Text('Neutre')),
                  DropdownMenuItem(
                    value: 'insatisfait',
                    child: Text('Insatisfait'),
                  ),
                ],
                onChanged: (v) {
                  satisfactionCode = v;
                },
              ),
              SizedBox(height: 8),
              TextField(
                controller: obsCtrl,
                decoration: InputDecoration(labelText: 'Observation'),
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
            onPressed: () async {
              try {
                final db = SyncService().database;
                // Insert local feedback (offline)
                final String sql =
                    'INSERT INTO feedbacks (voyage_id, contact_id, nom, telephone, lieu, observation, date_livraison, satisfaction, synchronise) '
                    'VALUES (?, ?, ?, ?, ?, ?, ${dateLivraison != null ? '?' : 'NULL'}, ${satisfactionCode != null ? '?' : 'NULL'}, ?)';

                final rowId = await db.customInsert(
                  sql,
                  variables: <Variable<Object>>[
                    Variable<Object>(_voyage.id),
                    Variable<Object>(
                      0,
                    ), // plus de Contact ID: on met 0 en local
                    Variable<Object>(
                      nomCtrl.text.trim().isEmpty ? '' : nomCtrl.text.trim(),
                    ),
                    Variable<Object>(
                      telCtrl.text.trim().isEmpty ? '' : telCtrl.text.trim(),
                    ),
                    Variable<Object>(
                      lieuCtrl.text.trim().isEmpty ? '' : lieuCtrl.text.trim(),
                    ),
                    Variable<Object>(
                      obsCtrl.text.trim().isEmpty ? '' : obsCtrl.text.trim(),
                    ),
                    if (dateLivraison != null) Variable<Object>(dateLivraison),
                    if (satisfactionCode != null)
                      Variable<Object>(satisfactionCode),
                    const Variable<Object>(false),
                  ],
                );
                // Enqueue sync to Odoo
                await SyncService().addToSyncQueue(
                  modelName: 'feedback',
                  recordId: rowId,
                  operation: 'create',
                  data: {
                    'voyage_id': _voyage.id,
                    'nom': nomCtrl.text.trim(),
                    'telephone': telCtrl.text.trim(),
                    'lieu': lieuCtrl.text.trim(),
                    'observation': obsCtrl.text.trim(),
                    'date_livraison': dateLivraison.toIso8601String(),
                    'satisfaction': satisfactionCode,
                  },
                );
                // Trigger targeted sync
                await SyncService().syncVoyage(_voyage.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Feedback enregistré hors ligne')),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Erreur enregistrement local: $e')),
                );
              }
              Navigator.pop(context);
              setState(() {});
            },
            child: Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _showEditFeedbackDialog(Map<String, dynamic> fb) {
    final lieuCtrl = TextEditingController(text: (fb['lieu'] ?? '').toString());
    final satCtrl = TextEditingController(
      text: (fb['satisfaction'] ?? '').toString(),
    );
    final obsCtrl = TextEditingController(
      text: (fb['observation'] ?? '').toString(),
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Modifier feedback'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: lieuCtrl,
                decoration: InputDecoration(labelText: 'Lieu'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: satCtrl,
                decoration: InputDecoration(labelText: 'Satisfaction'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: obsCtrl,
                decoration: InputDecoration(labelText: 'Observation'),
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
            onPressed: () async {
              final vals = <String, dynamic>{};
              vals['lieu'] = lieuCtrl.text.trim();
              vals['satisfaction'] = satCtrl.text.trim();
              vals['observation'] = obsCtrl.text.trim();
              vals.removeWhere(
                (k, v) => v == null || (v is String && v.isEmpty),
              );
              final ok = await OdooService().updateFeedback(
                fb['id'] as int,
                vals,
              );
              Navigator.pop(context);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(ok ? 'Feedback modifié' : 'Échec modification'),
                ),
              );
            },
            child: Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteFeedback(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Supprimer'),
        content: Text('Confirmer la suppression de ce feedback ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              final ok = await OdooService().deleteFeedback(id);
              Navigator.pop(context);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(ok ? 'Feedback supprimé' : 'Échec suppression'),
                ),
              );
            },
            child: Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  Widget _buildModernDocumentItem(Document document) {
    final color = _getDocumentColor(document);
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _getDocumentIcon(document.typeDocument),
              color: color,
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  document.name,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                SizedBox(height: 4),
                Text(
                  'Type: ${document.typeDocument}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                SizedBox(height: 2),
                Text(
                  'Expire: ${_formatDate(document.dateExpiration)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: document.estExpire ? Colors.red : Colors.grey[600],
                    fontWeight: document.estExpire
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          if (document.estExpire || document.expireBientot)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: document.estExpire ? Colors.red : Colors.orange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                document.estExpire ? 'EXPIRÉ' : 'BIENTÔT',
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

  Widget _buildEmptyState(String message) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(Icons.folder_open_rounded, color: Colors.grey[400], size: 48),
          SizedBox(height: 12),
          Text(
            message,
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
        ],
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

  void _signalerIncident() async {
    if (_isNavigating) return;
    _isNavigating = true;
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => IncidentScreen(voyage: _voyage)),
    );
    _isNavigating = false;

    // Si un incident a été créé, proposer de voir la liste
    if (result == true && mounted) {
      _showIncidentCreatedDialog();
    }
  }

  void _showIncidentCreatedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Incident créé'),
          ],
        ),
        content: Text(
          'Votre incident a été enregistré localement et sera synchronisé automatiquement avec le serveur.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _voirIncidents();
            },
            child: Text('Voir les incidents'),
          ),
        ],
      ),
    );
  }

  void _voirIncidents() {
    if (_isNavigating) return;
    _isNavigating = true;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => IncidentsListScreen(voyage: _voyage),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _nouvelleDepense() {
    if (_isNavigating) return;
    _isNavigating = true;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DepenseScreen(voyage: _voyage)),
    ).then((_) => _isNavigating = false);
  }

  void _voirCarte() {
    if (_isNavigating) return;

    // Essayer d'abord l'agence d'arrivée
    if (_voyage.agenceArrivee.latitude != null &&
        _voyage.agenceArrivee.longitude != null) {
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(
              _voyage.agenceArrivee.latitude!,
              _voyage.agenceArrivee.longitude!,
            ),
            destinationName: _voyage.agenceArrivee.name,
          ),
        ),
      ).then((_) => _isNavigating = false);
      return;
    }

    // Sinon, essayer l'agence de départ
    if (_voyage.agenceDepart.latitude != null &&
        _voyage.agenceDepart.longitude != null) {
      _isNavigating = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapsNavigationScreen(
            voyage: _voyage,
            destination: LatLng(
              _voyage.agenceDepart.latitude!,
              _voyage.agenceDepart.longitude!,
            ),
            destinationName: _voyage.agenceDepart.name,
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
🚀 Départ: ${_voyage.agenceDepart.name}
📍 Arrivée: ${_voyage.agenceArrivee.name}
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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

  Color _getDocumentColor(Document document) {
    if (document.estExpire) return Colors.red;
    if (document.expireBientot) return Colors.orange;
    return Colors.green;
  }

  IconData _getDocumentIcon(String typeDocument) {
    switch (typeDocument.toLowerCase()) {
      case 'assurance':
        return Icons.security_rounded;
      case 'permis':
        return Icons.badge_rounded;
      case 'carte_grise':
        return Icons.description_rounded;
      case 'controle_technique':
        return Icons.build_rounded;
      default:
        return Icons.description_rounded;
    }
  }
}
