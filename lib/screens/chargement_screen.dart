import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/voyage.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';

class ChargementScreen extends StatefulWidget {
  final Voyage voyage;

  const ChargementScreen({super.key, required this.voyage});

  @override
  State<ChargementScreen> createState() => _ChargementScreenState();
}

class _ChargementScreenState extends State<ChargementScreen> {
  late Chargement _chargement;
  bool _isLoading = false;
  final _observationsController = TextEditingController();
  final _odometreController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Récupérer le chargement existant ou en créer un nouveau
    _chargement = widget.voyage.chargements.isNotEmpty 
        ? widget.voyage.chargements.first 
        : Chargement(
            id: 0,
            status: 'en_attente',
            produits: widget.voyage.cargaison.produits.map((produit) => 
              ProduitChargement(
                id: produit.id,
                name: produit.name,
                quantitePrevue: produit.quantitePrevue,
                unite: produit.unite,
              )
            ).toList(),
          );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête du chargement
          _buildChargementHeader(),
          
          SizedBox(height: 16),
          
          // Statut du chargement
          _buildStatusCard(),
          
          SizedBox(height: 16),
          
          // Liste des produits à charger
          _buildProduitsList(),
          
          SizedBox(height: 16),
          
          // Observations
          _buildObservationsCard(),
          
          SizedBox(height: 16),
          
          // Odomètre
          _buildOdometerCard(),
          
          SizedBox(height: 24),
          
          // Boutons d'action
          _buildActionButtons(),
        ],
      ),
    );
  }

  // En-tête du chargement
  Widget _buildChargementHeader() {
    return Card(
      elevation: 3,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.primaryColor.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.upload,
                  color: AppTheme.primaryColor,
                  size: 32,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chargement',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      Text(
                        'Voyage: ${widget.voyage.name}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.grey[600]),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Site: ${widget.voyage.agenceDepart.name}',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.schedule, color: Colors.grey[600]),
                SizedBox(width: 8),
                Text(
                  'Date prévue: ${_formatDateTime(widget.voyage.dateDepartPrevue)}',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Carte de statut
  Widget _buildStatusCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statut du Chargement',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(_chargement.status),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getStatusText(_chargement.status),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Spacer(),
                if (_chargement.dateDebutReelle != null)
                  Text(
                    'Démarré: ${_formatDateTime(_chargement.dateDebutReelle!)}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
              ],
            ),
            if (_chargement.dateFinReelle != null) ...[
              SizedBox(height: 8),
              Text(
                'Terminé: ${_formatDateTime(_chargement.dateFinReelle!)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Liste des produits
  Widget _buildProduitsList() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.inventory, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Produits à Charger',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                TextButton.icon(
                  onPressed: _chargement.status == 'en_attente' ? _toutCharger : null,
                  icon: Icon(Icons.check_circle),
                  label: Text('Tout charger'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ..._chargement.produits.map((produit) => _buildProduitItem(produit)),
          ],
        ),
      ),
    );
  }

  // Élément de produit
  Widget _buildProduitItem(ProduitChargement produit) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  produit.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              if (_chargement.status == 'en_attente')
                IconButton(
                  onPressed: () => _modifierQuantite(produit),
                  icon: Icon(Icons.edit, color: AppTheme.primaryColor),
                  tooltip: 'Modifier la quantité',
                ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quantité prévue: ${produit.quantitePrevue} ${produit.unite}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    if (_chargement.status != 'en_attente')
                      Text(
                        'Quantité chargée: ${produit.quantiteChargee} ${produit.unite}',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
              if (_chargement.status == 'en_attente')
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'À charger',
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else if (produit.quantiteChargee >= produit.quantitePrevue)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Chargé',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Partiel',
                    style: TextStyle(
                      color: Colors.orange[700],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Carte des observations
  Widget _buildObservationsCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Observations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _observationsController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Ajoutez des observations sur le chargement...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
              ),
              onChanged: (value) {
                setState(() {
                  // Mettre à jour les observations
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // Carte de l'odomètre
  Widget _buildOdometerCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Odomètre',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _odometreController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Valeur de l\'odomètre (km)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.speed),
                suffixText: 'km',
              ),
              onChanged: (value) {
                setState(() {
                  // Mettre à jour l'odomètre
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // Boutons d'action
  Widget _buildActionButtons() {
    return Column(
      children: [
        // Bouton Démarrer le Chargement
        if (_chargement.status == 'en_attente')
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _demarrerChargement,
              icon: Icon(Icons.play_arrow),
              label: Text('DÉMARRER LE CHARGEMENT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        
        // Bouton Terminer le Chargement
        if (_chargement.status == 'en_cours')
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _terminerChargement,
              icon: Icon(Icons.stop),
              label: Text('TERMINER LE CHARGEMENT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        
        // Bouton Modifier le Chargement
        if (_chargement.status == 'termine')
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _modifierChargement,
              icon: Icon(Icons.edit),
              label: Text('MODIFIER LE CHARGEMENT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  // Méthodes d'action
  void _demarrerChargement() async {
    if (_odometreController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez saisir l\'odomètre'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Implémenter la logique de démarrage du chargement
      await Future.delayed(Duration(seconds: 2)); // Simulation
      
      setState(() {
        _chargement = _chargement.copyWith(
          status: 'en_cours',
          dateDebutReelle: DateTime.now(),
          odometreChargement: int.tryParse(_odometreController.text),
        );
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Chargement démarré'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _terminerChargement() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Implémenter la logique de fin du chargement
      await Future.delayed(Duration(seconds: 2)); // Simulation
      
      setState(() {
        _chargement = _chargement.copyWith(
          status: 'termine',
          dateFinReelle: DateTime.now(),
        );
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Chargement terminé'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _modifierChargement() {
    setState(() {
      _chargement = _chargement.copyWith(
        status: 'en_cours',
        dateFinReelle: null,
      );
    });
  }

  void _toutCharger() {
    setState(() {
      for (var produit in _chargement.produits) {
        produit = produit.copyWith(
          quantiteChargee: produit.quantitePrevue,
        );
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Toutes les quantités ont été définies au maximum'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _modifierQuantite(ProduitChargement produit) {
    final quantiteController = TextEditingController(
      text: produit.quantiteChargee.toString(),
    );
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier la quantité'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Produit: ${produit.name}'),
            SizedBox(height: 16),
            TextField(
              controller: quantiteController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantité chargée',
                border: OutlineInputBorder(),
                suffixText: produit.unite,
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
              final quantite = double.tryParse(quantiteController.text);
              if (quantite != null) {
                setState(() {
                  // Mettre à jour la quantité
                });
                Navigator.pop(context);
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'en_attente':
        return Colors.grey;
      case 'en_cours':
        return Colors.blue;
      case 'termine':
        return Colors.green;
      default:
        return Colors.orange;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'en_attente':
        return 'En attente';
      case 'en_cours':
        return 'En cours';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }

  @override
  void dispose() {
    _observationsController.dispose();
    _odometreController.dispose();
    super.dispose();
  }
}
