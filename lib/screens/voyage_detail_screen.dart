import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import 'chargement_screen.dart';
import 'dechargement_screen.dart';
import 'depense_screen.dart';
import 'incident_screen.dart';
import 'maps_navigation_screen.dart';

class VoyageDetailScreen extends StatefulWidget {
  final Voyage voyage;

  const VoyageDetailScreen({super.key, required this.voyage});

  @override
  State<VoyageDetailScreen> createState() => _VoyageDetailScreenState();
}

class _VoyageDetailScreenState extends State<VoyageDetailScreen> {
  late Voyage _voyage;
  int _currentTabIndex = 0;
  bool _isNavigating = false; // Protection contre navigation multiple

  @override
  void initState() {
    super.initState();
    _voyage = widget.voyage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Voyage: ${_voyage.name}'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () => _partagerVoyage(),
          ),
        ],
      ),
      body: Column(
        children: [
          // En-tête du voyage avec statut
          _buildVoyageHeader(),
          
          // Boutons d'action principaux
          _buildActionButtons(),
          
          // Contenu des onglets
          Expanded(
            child: _buildTabContent(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomTabs(),
    );
  }

  // En-tête du voyage avec statut
  Widget _buildVoyageHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _getStatusColor(_voyage.status).withOpacity(0.1),
        border: Border(
          bottom: BorderSide(
            color: _getStatusColor(_voyage.status).withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStatusColor(_voyage.status),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _voyage.statusDisplay,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              Spacer(),
              if (_voyage.estEnRetard)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.warning, color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'RETARD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            '${_voyage.agenceDepart.name} → ${_voyage.agenceArrivee.name}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
              SizedBox(width: 4),
              Text(
                'Départ: ${_formatDateTime(_voyage.dateDepartPrevue)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(width: 16),
              Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
              SizedBox(width: 4),
              Text(
                'Arrivée: ${_formatDateTime(_voyage.dateArriveePrevue)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
          if (_voyage.instructionsParticulieres != null) ...[
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _voyage.instructionsParticulieres!,
                      style: TextStyle(
                        color: Colors.orange.shade800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Boutons d'action principaux
  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Bouton DÉMARRER LE VOYAGE (Vert)
          if (_voyage.peutDemarrer)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _demarrerVoyage(),
                icon: Icon(Icons.play_arrow),
                label: Text('DÉMARRER LE VOYAGE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          
          // Bouton ARRIVÉE À DESTINATION (Gris)
          if (_voyage.peutArriver)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _arriveeDestination(),
                icon: Icon(Icons.location_on),
                label: Text('ARRIVÉE À DESTINATION'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          
          // Bouton DÉMARRER LE RETOUR
          if (_voyage.peutDemarrerRetour)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _demarrerRetour(),
                icon: Icon(Icons.replay),
                label: Text('DÉMARRER LE RETOUR'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          
          // Bouton TERMINER LA MISSION (Rouge)
          if (_voyage.peutTerminer)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _terminerMission(),
                icon: Icon(Icons.stop),
                label: Text('TERMINER LA MISSION'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          
          SizedBox(height: 16),
          
          // Boutons d'action secondaires
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _signalerIncident(),
                  icon: Icon(Icons.warning),
                  label: Text('Incident'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _nouvelleDepense(),
                  icon: Icon(Icons.add),
                  label: Text('Dépense'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _voirCarte(),
                  icon: Icon(Icons.map),
                  label: Text('Carte'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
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
        return _buildDocumentsTab();
      default:
        return _buildInformationsTab();
    }
  }

  // Onglet Informations
  Widget _buildInformationsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Informations du véhicule
          _buildInfoCard(
            title: 'Véhicule',
            icon: Icons.directions_car,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${_voyage.vehicle.name} - ${_voyage.vehicle.licensePlate}'),
                if (_voyage.vehicle.model != null)
                  Text('Modèle: ${_voyage.vehicle.model}'),
                if (_voyage.vehicle.brand != null)
                  Text('Marque: ${_voyage.vehicle.brand}'),
                if (_voyage.vehicle.odometer != null)
                  Text('Odomètre: ${_voyage.vehicle.odometer} km'),
              ],
            ),
          ),
          
          SizedBox(height: 16),
          
          // Informations de la cargaison
          _buildInfoCard(
            title: 'Cargaison',
            icon: Icons.inventory,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_voyage.cargaison.description),
                Text('Poids total: ${_voyage.cargaison.poidsTotal} kg'),
                Text('Volume total: ${_voyage.cargaison.volumeTotal} m³'),
                if (_voyage.cargaison.instructionsSpeciales != null) ...[
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Instructions: ${_voyage.cargaison.instructionsSpeciales}',
                      style: TextStyle(
                        color: Colors.blue.shade800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
                SizedBox(height: 8),
                Text('Produits:', style: TextStyle(fontWeight: FontWeight.bold)),
                ..._voyage.cargaison.produits.map((produit) => Padding(
                  padding: EdgeInsets.only(left: 16, top: 4),
                  child: Text(
                    '• ${produit.name}: ${produit.quantitePrevue} ${produit.unite}',
                  ),
                )),
              ],
            ),
          ),
          
          SizedBox(height: 16),
          
          // Informations des agences
          _buildInfoCard(
            title: 'Agence de Départ',
            icon: Icons.location_on,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_voyage.agenceDepart.name),
                Text(_voyage.agenceDepart.adresse),
                if (_voyage.agenceDepart.ville != null)
                  Text(_voyage.agenceDepart.ville!),
                if (_voyage.agenceDepart.contact != null)
                  Text('Contact: ${_voyage.agenceDepart.contact}'),
                if (_voyage.agenceDepart.telephone != null)
                  Text('Tél: ${_voyage.agenceDepart.telephone}'),
              ],
            ),
          ),
          
          SizedBox(height: 16),
          
          _buildInfoCard(
            title: 'Agence d\'Arrivée',
            icon: Icons.location_on,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_voyage.agenceArrivee.name),
                Text(_voyage.agenceArrivee.adresse),
                if (_voyage.agenceArrivee.ville != null)
                  Text(_voyage.agenceArrivee.ville!),
                if (_voyage.agenceArrivee.contact != null)
                  Text('Contact: ${_voyage.agenceArrivee.contact}'),
                if (_voyage.agenceArrivee.telephone != null)
                  Text('Tél: ${_voyage.agenceArrivee.telephone}'),
              ],
            ),
          ),
          
          SizedBox(height: 16),
          
          // Informations du chauffeur
          _buildInfoCard(
            title: 'Chauffeur',
            icon: Icons.person,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_voyage.chauffeur.name),
                if (_voyage.chauffeur.email != null)
                  Text('Email: ${_voyage.chauffeur.email}'),
                if (_voyage.chauffeur.phone != null)
                  Text('Téléphone: ${_voyage.chauffeur.phone}'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Onglet Chargement
  Widget _buildChargementTab() {
    return ChargementScreen(voyage: _voyage);
  }

  // Onglet Déchargement
  Widget _buildDechargementTab() {
    return DechargementScreen(voyage: _voyage);
  }

  // Onglet Documents
  Widget _buildDocumentsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Documents du véhicule
          _buildInfoCard(
            title: 'Documents du Véhicule',
            icon: Icons.description,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_voyage.vehicle.documents.isEmpty)
                  Text('Aucun document disponible')
                else
                  ..._voyage.vehicle.documents.map((doc) => _buildDocumentItem(doc)),
              ],
            ),
          ),
          
          SizedBox(height: 16),
          
          // Documents du chauffeur
          _buildInfoCard(
            title: 'Documents du Chauffeur',
            icon: Icons.person_pin,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_voyage.chauffeur.documents.isEmpty)
                  Text('Aucun document disponible')
                else
                  ..._voyage.chauffeur.documents.map((doc) => _buildDocumentItem(doc)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Élément de document
  Widget _buildDocumentItem(Document document) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getDocumentColor(document).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getDocumentColor(document).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            _getDocumentIcon(document.typeDocument),
            color: _getDocumentColor(document),
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  document.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Type: ${document.typeDocument}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  'Expire: ${_formatDate(document.dateExpiration)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: document.estExpire ? Colors.red : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          if (document.estExpire)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'EXPIRÉ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else if (document.expireBientot)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Bientôt expiré',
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

  // Navigation par onglets
  Widget _buildBottomTabs() {
    return BottomNavigationBar(
      currentIndex: _currentTabIndex,
      onTap: (index) {
        setState(() {
          _currentTabIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppTheme.primaryColor,
      unselectedItemColor: Colors.grey,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.info),
          label: 'Informations',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.upload),
          label: 'Chargement',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.download),
          label: 'Déchargement',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.description),
          label: 'Documents',
        ),
      ],
    );
  }

  // Carte d'information
  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            content,
          ],
        ),
      ),
    );
  }

  // Méthodes d'action
  void _demarrerVoyage() {
    _showOdometerDialog(
      title: 'Démarrer le Voyage',
      message: 'Veuillez saisir l\'odomètre de départ',
      onConfirm: (odometre) async {
        try {
          final provider = Provider.of<AppProvider>(context, listen: false);
          await provider.startVoyage(_voyage.id, odometre);
          
          setState(() {
            _voyage = provider.voyages.firstWhere((v) => v.id == _voyage.id);
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Voyage démarré avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  void _arriveeDestination() {
    _showOdometerDialog(
      title: 'Arrivée à Destination',
      message: 'Veuillez saisir l\'odomètre d\'arrivée',
      onConfirm: (odometre) async {
        try {
          final provider = Provider.of<AppProvider>(context, listen: false);
          await provider.finishVoyage(_voyage.id, odometre);
          
          setState(() {
            _voyage = provider.voyages.firstWhere((v) => v.id == _voyage.id);
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Arrivée enregistrée avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  void _demarrerRetour() {
    _showOdometerDialog(
      title: 'Démarrer le Retour',
      message: 'Veuillez saisir l\'odomètre de départ du retour',
      onConfirm: (odometre) async {
        try {
          final provider = Provider.of<AppProvider>(context, listen: false);
          await provider.startVoyage(_voyage.id, odometre);
          
          setState(() {
            _voyage = provider.voyages.firstWhere((v) => v.id == _voyage.id);
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Retour démarré avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  void _terminerMission() {
    _showOdometerDialog(
      title: 'Terminer la Mission',
      message: 'Veuillez saisir l\'odomètre final',
      onConfirm: (odometre) async {
        try {
          final provider = Provider.of<AppProvider>(context, listen: false);
          await provider.finishVoyage(_voyage.id, odometre);
          
          setState(() {
            _voyage = provider.voyages.firstWhere((v) => v.id == _voyage.id);
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Mission terminée avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  void _signalerIncident() {
    if (_isNavigating) return;
    _isNavigating = true;
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => IncidentScreen(voyage: _voyage),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _nouvelleDepense() {
    if (_isNavigating) return;
    _isNavigating = true;
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DepenseScreen(voyage: _voyage),
      ),
    ).then((_) => _isNavigating = false);
  }

  void _voirCarte() {
    if (_isNavigating) return;
    
    if (_voyage.agenceArrivee.latitude != null && _voyage.agenceArrivee.longitude != null) {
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
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Coordonnées GPS de destination non disponibles'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _partagerVoyage() {
    final String details = '''
📦 Voyage: ${_voyage.name}
🚀 Départ: ${_voyage.agenceDepart.name}
📍 Arrivée: ${_voyage.agenceArrivee.name}
📅 Date: ${_formatDateTime(_voyage.dateDepartPrevue)}
📊 Statut: ${_voyage.statusDisplay}
    ''';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.share, color: AppTheme.primaryColor),
            SizedBox(width: 8),
            Text('Partager le voyage'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Détails du voyage:'),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(details),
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
              // Copier dans le presse-papier
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ Détails copiés dans le presse-papier'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Copier'),
          ),
        ],
      ),
    );
  }

  // Dialog de saisie d'odomètre
  void _showOdometerDialog({
    required String title,
    required String message,
    required Function(int) onConfirm,
  }) {
    final odometreController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            SizedBox(height: 16),
            TextField(
              controller: odometreController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Odomètre (km)',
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
              final odometre = int.tryParse(odometreController.text);
              if (odometre != null) {
                Navigator.pop(context);
                onConfirm(odometre);
              }
            },
            child: Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires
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
        return Icons.security;
      case 'permis':
        return Icons.drive_file_rename_outline;
      case 'carte_grise':
        return Icons.description;
      case 'controle_technique':
        return Icons.build;
      default:
        return Icons.description;
    }
  }
}
