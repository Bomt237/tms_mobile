import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../utils/app_theme.dart';

class DepenseScreen extends StatefulWidget {
  final Voyage? voyage; // Optionnel maintenant
  final int? vehicleId; // ID du véhicule par défaut du chauffeur

  const DepenseScreen({
    Key? key,
    this.voyage,
    this.vehicleId,
  }) : super(key: key);

  @override
  _DepenseScreenState createState() => _DepenseScreenState();
}

class _DepenseScreenState extends State<DepenseScreen> {
  final _formKey = GlobalKey<FormState>();
  TypesDepense _selectedType = TypesDepense.carburant;
  final _montantController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _observationsController = TextEditingController();
  final _litresController = TextEditingController();
  final _odometerController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isLinkingToVoyage = true; // Par défaut, lier au voyage si disponible
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Si pas de voyage, forcer la liaison au véhicule
    if (widget.voyage == null) {
      _isLinkingToVoyage = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nouvelle Dépense'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête
              _buildHeader(),
              
              SizedBox(height: 24),
              
              // Type de dépense
              _buildTypeSelection(),
              
              SizedBox(height: 24),
              
              // Informations de base
              _buildBasicInfo(),
              
              SizedBox(height: 24),
              
              // Informations spécifiques au carburant
              if (_selectedType == TypesDepense.carburant)
                _buildCarburantInfo(),
              
              SizedBox(height: 24),
              
              // Observations
              _buildObservations(),
              
              SizedBox(height: 24),
              
              // Bouton de soumission
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  // En-tête
  Widget _buildHeader() {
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
                  _selectedType.icon,
                  color: AppTheme.primaryColor,
                  size: 32,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nouvelle Dépense',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      Text(
                        'Voyage: ${widget.voyage?.name ?? 'Véhicule'}',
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
          ],
        ),
      ),
    );
  }

  // Sélection du type
  Widget _buildTypeSelection() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Type de Dépense',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<TypesDepense>(
              value: _selectedType,
              decoration: InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: TypesDepense.values.map((type) => DropdownMenuItem(
                value: type,
                child: Row(
                  children: [
                    Icon(type.icon, color: type.icon == Icons.local_gas_station ? Colors.orange : null),
                    SizedBox(width: 8),
                    Text(type.displayName),
                  ],
                ),
              )).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // Informations de base
  Widget _buildBasicInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations de Base',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _montantController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Montant (FCFA)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez saisir le montant';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Montant invalide';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: InkWell(
                    onTap: () => _selectDate(context),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Date',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
                hintText: 'Décrivez la dépense...',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez saisir une description';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // Informations carburant
  Widget _buildCarburantInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations Carburant',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _litresController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Nombre de litres',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.local_gas_station),
                      suffixText: 'L',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez saisir le nombre de litres';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Nombre de litres invalide';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _odometerController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Odomètre',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.speed),
                      suffixText: 'km',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez saisir l\'odomètre';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Odomètre invalide';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            if (_montantController.text.isNotEmpty && _litresController.text.isNotEmpty)
              _buildPrixLitre(),
          ],
        ),
      ),
    );
  }

  // Affichage du prix au litre
  Widget _buildPrixLitre() {
    final montant = double.tryParse(_montantController.text);
    final litres = double.tryParse(_litresController.text);
    
    if (montant != null && litres != null && litres > 0) {
      final prixLitre = montant / litres;
      return Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.blue.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.info, color: Colors.blue),
            SizedBox(width: 12),
            Text(
              'Prix au litre: ${prixLitre.toStringAsFixed(2)} FCFA/L',
              style: TextStyle(
                color: Colors.blue[700],
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }
    return SizedBox.shrink();
  }

  // Observations
  Widget _buildObservations() {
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
            TextFormField(
              controller: _observationsController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Observations supplémentaires',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
                hintText: 'Ajoutez des observations...',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Bouton de soumission
  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : _submitDepense,
        icon: _isLoading 
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(Icons.save),
        label: Text(_isLoading ? 'Enregistrement...' : 'Enregistrer la Dépense'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16),
          textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Sélection de date
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(Duration(days: 30)),
      lastDate: DateTime.now().add(Duration(days: 1)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Soumission de la dépense
  void _submitDepense() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Implémenter la logique de sauvegarde
      await Future.delayed(Duration(seconds: 2)); // Simulation
      
      // Créer l'objet dépense
      final depense = Depense(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: widget.voyage?.id, // Utiliser l'ID du voyage si disponible
        vehicleId: widget.vehicleId, // Utiliser l'ID du véhicule si disponible
        typeDepense: _selectedType,
        dateDepense: _selectedDate,
        montantHt: double.parse(_montantController.text),
        description: _descriptionController.text,
        litreCarburant: _selectedType == TypesDepense.carburant 
            ? double.tryParse(_litresController.text)
            : null,
        odometreCarburant: _selectedType == TypesDepense.carburant 
            ? int.tryParse(_odometerController.text)
            : null,
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        observations: _observationsController.text.isNotEmpty 
            ? _observationsController.text 
            : null,
      );

      // TODO: Sauvegarder dans la base locale et synchroniser avec Odoo
      
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Dépense enregistrée avec succès'),
          backgroundColor: Colors.green,
        ),
      );

      // Retour à l'écran précédent
      Navigator.pop(context);
      
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'enregistrement: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _montantController.dispose();
    _descriptionController.dispose();
    _litresController.dispose();
    _odometerController.dispose();
    _observationsController.dispose();
    super.dispose();
  }
}
