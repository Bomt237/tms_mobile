import 'package:flutter/material.dart';
import '../models/voyage.dart';

class VoyageHeader extends StatelessWidget {
  final Voyage voyage;

  const VoyageHeader({super.key, required this.voyage});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _getStatusColor(voyage.status).withOpacity(0.1),
        border: Border(
          bottom: BorderSide(
            color: _getStatusColor(voyage.status).withOpacity(0.3),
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
                  color: _getStatusColor(voyage.status),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  voyage.statusDisplay,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              Spacer(),
              if (voyage.estEnRetard)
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
            '${voyage.agencesDepart.isNotEmpty ? voyage.agencesDepart.first.name : "Départ non défini"} '
                '→ ${voyage.agencesArrivee.isNotEmpty ? voyage.agencesArrivee.first.name : "Arrivée non définie"}',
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
                'Départ: ${_formatDateTime(voyage.dateDepartPrevue)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(width: 16),
              Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
              SizedBox(width: 4),
              Text(
                'Arrivée: ${_formatDateTime(voyage.dateArriveePrevue)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
          if (voyage.instructionsParticulieres != null) ...[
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
                      voyage.instructionsParticulieres!,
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
}


