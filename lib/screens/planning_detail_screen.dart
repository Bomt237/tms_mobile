import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/planning.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';

class PlanningDetailScreen extends StatefulWidget {
  final Planning planning;

  const PlanningDetailScreen({super.key, required this.planning});

  @override
  State<PlanningDetailScreen> createState() => _PlanningDetailScreenState();
}

class _PlanningDetailScreenState extends State<PlanningDetailScreen> {
  late Planning _planning;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _planning = widget.planning;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails Planning'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: _sharePlanning,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPlanningHeader(),
            SizedBox(height: 20),
            _buildPlanningInfo(),
            SizedBox(height: 20),
            _buildTimeInfo(),
            SizedBox(height: 20),
            _buildLocationInfo(),
            SizedBox(height: 20),
            _buildNotesSection(),
            SizedBox(height: 20),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanningHeader() {
    return Card(
      elevation: 3,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _planning.statusColor.withOpacity(0.1),
              _planning.statusColor.withOpacity(0.05),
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
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _planning.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _planning.activiteIcon,
                    color: _planning.statusColor,
                    size: 32,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _planning.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _planning.activiteDisplay,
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
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _planning.statusColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _planning.status.icon,
                        size: 16,
                        color: Colors.white,
                      ),
                      SizedBox(width: 6),
                      Text(
                        _planning.statusDisplay,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _planning.priorityColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _planning.priorityColor),
                  ),
                  child: Text(
                    'Priorité ${_planning.priorityDisplay}',
                    style: TextStyle(
                      color: _planning.priorityColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_planning.estEnRetard) ...[
                  SizedBox(width: 12),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'EN RETARD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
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

  Widget _buildPlanningInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Informations Générales',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            _buildInfoRow(
              icon: Icons.badge,
              label: 'Référence',
              value: _planning.name,
            ),
            
            _buildInfoRow(
              icon: Icons.directions_car,
              label: 'Véhicule',
              value: 'ID: ${_planning.vehicleId}',
            ),
            
            _buildInfoRow(
              icon: Icons.person,
              label: 'Chauffeur',
              value: 'ID: ${_planning.chauffeurId}',
            ),
            
            if (_planning.convoyeurIds.isNotEmpty)
              _buildInfoRow(
                icon: Icons.people,
                label: 'Convoyeurs',
                value: '${_planning.convoyeurIds.length} convoyeur(s)',
              ),
            
            if (_planning.cargaisonId != null)
              _buildInfoRow(
                icon: Icons.inventory,
                label: 'Cargaison',
                value: 'ID: ${_planning.cargaisonId}',
              ),
            
            if (_planning.voyageId != null)
              _buildInfoRow(
                icon: Icons.route,
                label: 'Voyage associé',
                value: 'ID: ${_planning.voyageId}',
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.schedule, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Informations Temporelles',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.play_arrow, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Début:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Text(_formatDateTime(_planning.dateDebut)),
                    ],
                  ),
                  
                  SizedBox(height: 8),
                  
                  Row(
                    children: [
                      Icon(Icons.stop, color: Colors.red, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Fin:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Text(_formatDateTime(_planning.dateFin)),
                    ],
                  ),
                  
                  SizedBox(height: 8),
                  
                  Row(
                    children: [
                      Icon(Icons.timer, color: Colors.orange, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Durée:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Text('${_planning.dureeHeures.toStringAsFixed(1)} heures'),
                    ],
                  ),
                  
                  if (_planning.tempsRestant != null) ...[
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _planning.estEnRetard ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _planning.estEnRetard ? Icons.warning : Icons.access_time,
                            color: _planning.estEnRetard ? Colors.red : Colors.green,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            _formatDuration(_planning.tempsRestant!),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _planning.estEnRetard ? Colors.red : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.location_on, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Localisation',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            if (_planning.agenceDepartIds.isNotEmpty)
              _buildLocationSection(
                title: 'Agences de Départ',
                count: _planning.agenceDepartIds.length,
                icon: Icons.departure_board,
                color: Colors.green,
              ),
            
            if (_planning.zoneDepartIds.isNotEmpty)
              _buildLocationSection(
                title: 'Zones de Départ',
                count: _planning.zoneDepartIds.length,
                icon: Icons.place,
                color: Colors.blue,
              ),
            
            if (_planning.agenceArriveeIds.isNotEmpty)
              _buildLocationSection(
                title: 'Agences d\'Arrivée',
                count: _planning.agenceArriveeIds.length,
                icon: Icons.location_on,
                color: Colors.orange,
              ),
            
            if (_planning.zoneArriveeIds.isNotEmpty)
              _buildLocationSection(
                title: 'Zones d\'Arrivée',
                count: _planning.zoneArriveeIds.length,
                icon: Icons.flag,
                color: Colors.red,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSection({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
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
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection() {
    if (_planning.motif == null && _planning.notes == null && _planning.notesPlanification == null) {
      return SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.note, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Notes et Observations',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            if (_planning.motif != null)
              _buildNoteBox(
                title: 'Motif de la Mission',
                content: _planning.motif!,
                color: Colors.blue,
              ),
            
            if (_planning.notes != null)
              _buildNoteBox(
                title: 'Notes Générales',
                content: _planning.notes!,
                color: Colors.green,
              ),
            
            if (_planning.notesPlanification != null)
              _buildNoteBox(
                title: 'Notes de Planification',
                content: _planning.notesPlanification!,
                color: Colors.orange,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteBox({
    required String title,
    required String content,
    required Color color,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        if (_planning.estPlanifie)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _startMission,
              icon: Icon(Icons.play_arrow),
              label: Text('DÉMARRER LA MISSION'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        
        SizedBox(height: 12),
        
        Row(
          children: [
            if (_planning.voyageId != null) ...[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _accessVoyage,
                  icon: Icon(Icons.route),
                  label: Text('Voir le Voyage'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              SizedBox(width: 12),
            ],
            
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _signalConflict,
                icon: Icon(Icons.warning),
                label: Text('Signaler Conflit'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          SizedBox(width: 12),
          Text(
            '$label:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey[800]),
            ),
          ),
        ],
      ),
    );
  }

  // Actions
  void _startMission() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    
    final success = await provider.startPlanning(_planning.id);
    
    if (success) {
      setState(() {
        _planning = _planning.copyWith(status: StatusPlanning.enCours);
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Mission démarrée'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur lors du démarrage'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _accessVoyage() {
    if (_planning.voyageId != null) {
      if (_isNavigating) return;
      _isNavigating = true;
      Navigator.pushNamed(context, '/voyage_detail', arguments: _planning.voyageId).then((_) => _isNavigating = false);
    }
  }

  void _signalConflict() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Signaler un Conflit'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Planning: ${_planning.name}'),
            SizedBox(height: 16),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Décrivez le conflit ou problème...',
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
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Conflit signalé aux planificateurs'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: Text('Signaler'),
          ),
        ],
      ),
    );
  }

  void _sharePlanning() {
    // TODO: Implémenter le partage du planning
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Fonctionnalité de partage à implémenter')),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(Duration duration) {
    if (duration.isNegative) {
      final abs = duration.abs();
      return 'Retard de ${abs.inHours}h ${abs.inMinutes.remainder(60)}min';
    } else {
      return 'Reste ${duration.inHours}h ${duration.inMinutes.remainder(60)}min';
    }
  }
}
