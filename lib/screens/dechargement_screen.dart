import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../utils/app_theme.dart';

class DechargementScreen extends StatefulWidget {
  final Voyage voyage;

  const DechargementScreen({super.key, required this.voyage});

  @override
  State<DechargementScreen> createState() => _DechargementScreenState();
}

class _DechargementScreenState extends State<DechargementScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Déchargement',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text('Voyage: ${widget.voyage.name}'),
                  Text('Site: ${widget.voyage.agenceArrivee.name}'),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Produits à décharger',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text('Fonctionnalité à implémenter'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
