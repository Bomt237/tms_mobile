import 'dart:async';

import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../utils/app_theme.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide Column;
import '../services/sync_service.dart';

class DechargementScreen extends StatefulWidget {
  final Voyage voyage;

  const DechargementScreen({super.key, required this.voyage});

  @override
  State<DechargementScreen> createState() => _DechargementScreenState();
}

class _DechargementScreenState extends State<DechargementScreen> {
  bool _isCompleted = false;
  final AppDatabase _db = SyncService().database;
  List<DechargementData> _items = [];
  StreamSubscription<SyncEvent>? _syncSub;

  @override
  void initState() {
    super.initState();
    _loadLocalItems();
    _syncSub = SyncService().syncEventStream.listen((event) async {
      if (!mounted) return;
      if (event.type == SyncEventType.completed ||
          event.type == SyncEventType.progress) {
        await _loadLocalItems();
        setState(() {});
      }
    });
  }

  Future<void> _loadLocalItems() async {
    final list =
        await (_db.select(_db.dechargements)
              ..where((t) => t.voyageId.equals(widget.voyage.id))
              ..orderBy([(t) => OrderingTerm.desc(t.dateDechargement)]))
            .get();
    setState(() => _items = list);
  }

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
  }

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
                      Icon(
                        Icons.download,
                        color: AppTheme.primaryColor,
                        size: 32,
                      ),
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
          _buildLocalDechargementsList(),
          SizedBox(height: 16),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Produits à décharger',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  if (widget.voyage.cargaison.produits.isNotEmpty)
                    ...widget.voyage.cargaison.produits
                        .map(
                          (produit) => Card(
                            margin: EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: Icon(
                                Icons.inventory,
                                color: AppTheme.primaryColor,
                              ),
                              title: Text(produit.name),
                              subtitle: Text(
                                'Quantité: ${produit.quantitePrevue} ${produit.unite}',
                              ),
                              trailing: Checkbox(
                                value: _isCompleted,
                                onChanged: (value) {
                                  setState(() => _isCompleted = value ?? false);
                                },
                              ),
                            ),
                          ),
                        )
                        .toList()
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
              onPressed: _isCompleted
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('✅ Déchargement confirmé'),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Confirmer le déchargement'),
            ),
          ),
          SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _showAddDechargementDialog,
              icon: Icon(Icons.add),
              label: Text('Ajouter un déchargement'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocalDechargementsList() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.list_alt, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Text(
                  'Déchargements saisis',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                TextButton.icon(
                  onPressed: _showAddDechargementDialog,
                  icon: Icon(Icons.add),
                  label: Text('Ajouter'),
                ),
              ],
            ),
            SizedBox(height: 12),
            if (_items.isEmpty)
              Center(
                child: Text(
                  'Aucun déchargement saisi',
                  style: TextStyle(color: Colors.grey),
                ),
              )
            else
              ..._items.map(
                (e) => ListTile(
                  leading: Icon(Icons.download, color: AppTheme.primaryColor),
                  title: Text(e.produit),
                  subtitle: Text(
                    '${e.quantite} • ${e.lieu} • ${_formatDateTime(e.dateDechargement)}',
                  ),
                  trailing: e.synchronise
                      ? Icon(Icons.cloud_done, color: Colors.green)
                      : Icon(Icons.cloud_upload, color: Colors.orange),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showAddDechargementDialog() {
    final produitCtrl = TextEditingController();
    final quantiteCtrl = TextEditingController();
    final bool hasArrivee =
        (widget.voyage.agenceArrivee.id != 0 &&
        widget.voyage.agenceArrivee.name.isNotEmpty);
    final lieuCtrl = TextEditingController(
      text: hasArrivee
          ? widget.voyage.agenceArrivee.name
          : widget.voyage.agenceDepart.name,
    );
    final notesCtrl = TextEditingController();
    final odometreCtrl = TextEditingController();
    DateTime date = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nouveau déchargement'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: produitCtrl,
                decoration: InputDecoration(labelText: 'Produit'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: quantiteCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Quantité'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: lieuCtrl,
                decoration: InputDecoration(labelText: 'Lieu'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: notesCtrl,
                decoration: InputDecoration(labelText: 'Notes'),
              ),
              SizedBox(height: 8),
              TextField(
                controller: odometreCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Odomètre (arrivée)'),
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
              final produit = produitCtrl.text.trim();
              final q =
                  double.tryParse(
                    quantiteCtrl.text.trim() == ''
                        ? '0'
                        : quantiteCtrl.text.trim(),
                  ) ??
                  0;
              final odo = int.tryParse(odometreCtrl.text.trim());
              if (produit.isEmpty || q <= 0) return;
              if (odo == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Veuillez renseigner l\'odomètre d\'arrivée'),
                  ),
                );
                return;
              }
              final rowId = await _db
                  .into(_db.dechargements)
                  .insert(
                    DechargementsCompanion(
                      voyageId: Value(widget.voyage.id),
                      produit: Value(produit),
                      quantite: Value(q),
                      dateDechargement: Value(date),
                      lieu: Value(lieuCtrl.text.trim()),
                      notes: Value(notesCtrl.text.trim()),
                      synchronise: const Value(false),
                    ),
                  );
              await SyncService().addToSyncQueue(
                modelName: 'dechargement',
                recordId: rowId,
                operation: 'create',
                data: {
                  'voyage_id': widget.voyage.id,
                  'produit': produit,
                  'quantite': q,
                  'date': date.toIso8601String(),
                  'lieu': lieuCtrl.text.trim(),
                  'notes': notesCtrl.text.trim(),
                  'agence_id': hasArrivee
                      ? widget.voyage.agenceArrivee.id
                      : widget.voyage.agenceDepart.id,
                  'odometre': odo,
                },
              );
              // Synchroniser uniquement le voyage concerné
              try {
                await SyncService().syncVoyage(widget.voyage.id);
              } catch (_) {}
              Navigator.pop(context);
              await _loadLocalItems();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Déchargement ajouté (hors ligne)')),
              );
            },
            child: Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
