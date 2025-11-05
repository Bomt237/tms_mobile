import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../models/incident.dart';
import '../utils/app_theme.dart';

class IncidentScreen extends StatefulWidget {
  final Voyage? voyage; // Optionnel maintenant
  final int? vehicleId; // ID du véhicule par défaut du chauffeur

  const IncidentScreen({
    Key? key,
    this.voyage,
    this.vehicleId,
  }) : super(key: key);

  @override
  _IncidentScreenState createState() => _IncidentScreenState();
}

class _IncidentScreenState extends State<IncidentScreen> {
  final _formKey = GlobalKey<FormState>();
  TypesIncident _selectedType = TypesIncident.panne;
  GraviteIncident _selectedGravite = GraviteIncident.moyenne;
  final _descriptionController = TextEditingController();
  final _lieuController = TextEditingController();
  final _observationsController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isLinkingToVoyage = true; // Par défaut, lier au voyage si disponible
  bool _isLoading = false;
  String? _photoPath;
  String? _videoPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Signaler un Incident'),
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
              
              // Type et gravité
              _buildTypeAndGravity(),
              
              SizedBox(height: 24),
              
              // Description
              _buildDescription(),
              
              SizedBox(height: 24),
              
              // Lieu et date
              _buildLocationAndDate(),
              
              SizedBox(height: 24),
              
              // Médias
              _buildMediaSection(),
              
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
              Colors.red.withOpacity(0.1),
              Colors.red.withOpacity(0.05),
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
                  Icons.warning,
                  color: Colors.red,
                  size: 32,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Signalement d\'Incident',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      Text(
                        'Voyage: ${widget.voyage?.name ?? 'Inconnu'}',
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
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Un incident a été détecté. Veuillez fournir tous les détails nécessaires.',
                      style: TextStyle(
                        color: Colors.orange[700],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Type et gravité
  Widget _buildTypeAndGravity() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Type et Gravité',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<TypesIncident>(
                    value: _selectedType,
                    decoration: InputDecoration(
                      labelText: 'Type d\'incident',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: TypesIncident.values.map((type) => DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(type.icon, color: type.icon == Icons.warning ? Colors.orange : null),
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
                ),
                SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<GraviteIncident>(
                    value: _selectedGravite,
                    decoration: InputDecoration(
                      labelText: 'Gravité',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.priority_high),
                    ),
                    items: GraviteIncident.values.map((gravite) => DropdownMenuItem(
                      value: gravite,
                      child: Row(
                        children: [
                          Icon(Icons.circle, color: gravite.color, size: 16),
                          SizedBox(width: 8),
                          Text(gravite.displayName),
                        ],
                      ),
                    )).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedGravite = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            if (_selectedGravite == GraviteIncident.elevee)
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Incident de gravité élevée - Notification automatique envoyée aux responsables',
                        style: TextStyle(
                          color: Colors.red[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Description
  Widget _buildDescription() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Description de l\'Incident',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description détaillée',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
                hintText: 'Décrivez l\'incident en détail...',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez saisir une description';
                }
                if (value.length < 10) {
                  return 'La description doit contenir au moins 10 caractères';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // Lieu et date
  Widget _buildLocationAndDate() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lieu et Date',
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
                    controller: _lieuController,
                    decoration: InputDecoration(
                      labelText: 'Lieu de l\'incident',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                      hintText: 'ex: Route Nationale 1, km 45',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez saisir le lieu';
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
                        labelText: 'Date et heure',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year} à ${_selectedDate.hour}:${_selectedDate.minute.toString().padLeft(2, '0')}',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.gps_fixed, color: Colors.blue),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Position GPS automatiquement enregistrée',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section médias
  Widget _buildMediaSection() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Médias (Optionnel)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _takePhoto,
                    icon: Icon(Icons.camera_alt),
                    label: Text('Photo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _takeVideo,
                    icon: Icon(Icons.videocam),
                    label: Text('Vidéo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            if (_photoPath != null || _videoPath != null) ...[
              SizedBox(height: 16),
              if (_photoPath != null)
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Photo enregistrée: $_photoPath',
                          style: TextStyle(color: Colors.green[700]),
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _photoPath = null),
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              if (_videoPath != null)
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.blue),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Vidéo enregistrée: $_videoPath',
                          style: TextStyle(color: Colors.blue[700]),
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _videoPath = null),
                        icon: Icon(Icons.delete, color: Colors.red),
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

  // Observations
  Widget _buildObservations() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Observations Supplémentaires',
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
                labelText: 'Observations',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
                hintText: 'Ajoutez des observations supplémentaires...',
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
        onPressed: _isLoading ? null : _submitIncident,
        icon: _isLoading 
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(Icons.send),
        label: Text(_isLoading ? 'Envoi en cours...' : 'Signaler l\'Incident'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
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
      firstDate: DateTime.now().subtract(Duration(days: 1)),
      lastDate: DateTime.now().add(Duration(days: 1)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Prendre une photo
  void _takePhoto() {
    // TODO: Implémenter la capture de photo
    setState(() {
      _photoPath = 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Photo capturée'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Prendre une vidéo
  void _takeVideo() {
    // TODO: Implémenter la capture de vidéo
    setState(() {
      _videoPath = 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Vidéo capturée'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Soumission de l'incident
  void _submitIncident() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Implémenter la logique de sauvegarde
      await Future.delayed(Duration(seconds: 2)); // Simulation
      
      // Créer l'objet incident
      final incident = Incident(
        id: DateTime.now().millisecondsSinceEpoch,
        voyageId: widget.voyage?.id, // Utiliser l'ID du voyage si disponible
        vehicleId: widget.vehicleId, // ID du véhicule
        typeIncident: _selectedType,
        gravite: _selectedGravite,
        dateIncident: _selectedDate,
        latitude: 0.0, // TODO: Récupérer la position GPS actuelle
        longitude: 0.0, // TODO: Récupérer la position GPS actuelle
        description: _descriptionController.text,
        status: 'en_attente',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        lieuIncident: _lieuController.text,
        observations: _observationsController.text.isNotEmpty 
            ? _observationsController.text 
            : null,
        photoPath: _photoPath,
        videoPath: _videoPath,
      );

      // TODO: Sauvegarder dans la base locale et synchroniser avec Odoo
      
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Incident signalé avec succès'),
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
          content: Text('Erreur lors du signalement: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _lieuController.dispose();
    _observationsController.dispose();
    super.dispose();
  }
}
