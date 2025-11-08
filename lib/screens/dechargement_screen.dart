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
  bool _isCompleted = false;
  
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
                  Row(
                    children: [
                      Icon(Icons.download, color: AppTheme.primaryColor, size: 32),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Déchargement',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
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
                  if (widget.voyage.cargaison.produits.isNotEmpty)
                    ...widget.voyage.cargaison.produits.map((produit) => 
                      Card(
                        margin: EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(Icons.inventory, color: AppTheme.primaryColor),
                          title: Text(produit.name),
                          subtitle: Text('Quantité: ${produit.quantitePrevue} ${produit.unite}'),
                          trailing: Checkbox(
                            value: _isCompleted,
                            onChanged: (value) {
                              setState(() => _isCompleted = value ?? false);
                            },
                          ),
                        ),
                      )
                    ).toList()
                  else
                    Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Aucun produit à décharger',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isCompleted ? () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('✅ Déchargement confirmé'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.pop(context);
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Confirmer le déchargement'),
            ),
          ),
        ],
      ),
    );
  }
}
