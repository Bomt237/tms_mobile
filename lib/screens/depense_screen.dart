import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/voyage.dart';
import '../models/depense.dart';
import '../providers/app_provider.dart';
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
  final _montantTvaController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _observationsController = TextEditingController();
  final _litresController = TextEditingController();
  final _odometerController = TextEditingController();
  final _lieuController = TextEditingController();
  final _numeroFactureController = TextEditingController();
  final _numeroBonController = TextEditingController();
  final _quantiteController = TextEditingController();
  String? _selectedUnite;
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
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
              
              // Informations complémentaires
              _buildAdditionalInfo(),
              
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

  // Informations complémentaires
  Widget _buildAdditionalInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations Complémentaires',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            // Montant TVA
            TextFormField(
              controller: _montantTvaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Montant TVA (optionnel)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.receipt),
                hintText: '0.0',
              ),
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  if (double.tryParse(value) == null) {
                    return 'Montant TVA invalide';
                  }
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            // Lieu de la dépense
            TextFormField(
              controller: _lieuController,
              decoration: InputDecoration(
                labelText: 'Lieu de la dépense (optionnel)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
                hintText: 'Ex: Station-service Douala',
              ),
            ),
            SizedBox(height: 16),
            // Numéro de facture et bon
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _numeroFactureController,
                    decoration: InputDecoration(
                      labelText: 'N° Facture (optionnel)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.receipt_long),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _numeroBonController,
                    decoration: InputDecoration(
                      labelText: 'N° Bon (optionnel)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Quantité et unité
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _quantiteController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Quantité (optionnel)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.numbers),
                    ),
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        if (double.tryParse(value) == null) {
                          return 'Quantité invalide';
                        }
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: DropdownButtonFormField<String>(
                    value: _selectedUnite,
                    decoration: InputDecoration(
                      labelText: 'Unité (optionnel)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.straighten),
                    ),
                    items: [
                      'litre',
                      'metre',
                      'tonne',
                      'kg',
                      'unite',
                      'km',
                      'heure',
                      'jour',
                      'piece',
                      'lot',
                      'forfait',
                    ].map((unite) {
                      return DropdownMenuItem(
                        value: unite,
                        child: Text(_getUniteLabel(unite)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedUnite = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  String _getUniteLabel(String unite) {
    switch (unite) {
      case 'litre':
        return 'Litre';
      case 'metre':
        return 'Mètre';
      case 'tonne':
        return 'Tonne';
      case 'kg':
        return 'Kilogramme';
      case 'unite':
        return 'Unité';
      case 'km':
        return 'Kilomètre';
      case 'heure':
        return 'Heure';
      case 'jour':
        return 'Jour';
      case 'piece':
        return 'Pièce';
      case 'lot':
        return 'Lot';
      case 'forfait':
        return 'Forfait';
      default:
        return unite;
    }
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
      final provider = Provider.of<AppProvider>(context, listen: false);
      
      // Préparer les données de la dépense
      final depenseData = {
        'voyage_id': widget.voyage?.id,
        'vehicle_id': widget.vehicleId,
        'type_depense': _selectedType.toString().split('.').last,
        'date_depense': _selectedDate.toIso8601String(),
        'montant_ht': double.parse(_montantController.text),
        'montant_tva': _montantTvaController.text.isNotEmpty
            ? double.tryParse(_montantTvaController.text)
            : null,
        'description': _descriptionController.text,
        'lieu_depense': _lieuController.text.isNotEmpty
            ? _lieuController.text
            : null,
        'numero_facture': _numeroFactureController.text.isNotEmpty
            ? _numeroFactureController.text
            : null,
        'numero_bon': _numeroBonController.text.isNotEmpty
            ? _numeroBonController.text
            : null,
        'quantite': _quantiteController.text.isNotEmpty
            ? double.tryParse(_quantiteController.text)
            : null,
        'unite': _selectedUnite,
        /*'litre_carburant': _selectedType == TypesDepense.carburant
            ? double.tryParse(_litresController.text)
            : null,*/
        /*'odometre_carburant': _selectedType == TypesDepense.carburant
            ? int.tryParse(_odometerController.text)
            : null,*/
        'observations': _observationsController.text.isNotEmpty 
            ? _observationsController.text 
            : null,
      };

      // Sauvegarder la dépense
      await provider.createExpense(depenseData);
      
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
    _montantTvaController.dispose();
    _descriptionController.dispose();
    _litresController.dispose();
    _odometerController.dispose();
    _observationsController.dispose();
    _lieuController.dispose();
    _numeroFactureController.dispose();
    _numeroBonController.dispose();
    _quantiteController.dispose();
    super.dispose();
  }
}
