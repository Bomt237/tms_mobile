import 'package:flutter/material.dart';
import '../models/voyage.dart';
import '../services/odoo_service_clean.dart' show OdooService;
import '../utils/app_theme.dart';
import '../database/database.dart';
import 'package:drift/drift.dart' hide Column;
import '../services/sync_service.dart';
import 'dart:async';

class ChargementScreen extends StatefulWidget {
  final Voyage voyage;

  const ChargementScreen({super.key, required this.voyage});

  @override
  State<ChargementScreen> createState() => _ChargementScreenState();
}

class _ChargementScreenState extends State<ChargementScreen> {
  final AppDatabase _db = SyncService().database;
  List<ChargementData> _items = [];
  StreamSubscription<SyncEvent>? _syncSub;
  bool _isLoading = false;
  Voyage? _enrichedVoyage; // Ajoutez ce champ

  @override
  void initState() {
    super.initState();
    _loadLocalItems();
    _enrichVoyageData(); // Appelez cette nouvelle méthode
    // Se mettre à jour au fil des synchronisations
    _syncSub = SyncService().syncEventStream.listen((event) async {
      if (!mounted) return;
      // Rafraîchir la liste locale après progression/fin de sync
      if (event.type == SyncEventType.completed ||
          event.type == SyncEventType.progress) {
        await _loadLocalItems();
        setState(() {});
      }
    });
  }

  Future<void> _enrichVoyageData() async {
    try {
      // Utiliser le OdooService pour enrichir les noms d'agences
      final odooService = OdooService();

      // Récupérer le voyage depuis Odoo avec les noms d'agences
      final enrichedVoyage = await odooService.getVoyageById(widget.voyage.id);

      if (enrichedVoyage != null && mounted) {
        setState(() {
          _enrichedVoyage = enrichedVoyage;
        });
        print('✅ [ChargementScreen] Voyage enrichi avec noms d\'agences');
      }
    } catch (e) {
      print('⚠️ [ChargementScreen] Erreur enrichissement voyage: $e');
      // Garder le voyage original
      _enrichedVoyage = widget.voyage;
    }
  }
  Voyage get _currentVoyage => _enrichedVoyage ?? widget.voyage;


  Future<void> _loadLocalItems() async {
    // Charger tous les chargements pour ce voyage (peu importe le statut)
    final list =
        await (_db.select(_db.chargements)
              ..where((t) => t.voyageId.equals(widget.voyage.id))
              ..orderBy([(t) => OrderingTerm.desc(t.dateChargement)]))
            .get();
    setState(() => _items = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _loadLocalItems,
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : _items.isEmpty
            ? _buildEmptyState()
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: _items.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildHeader();
                  }
                  return _buildChargementCard(_items[index - 1]);
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddChargementDialog,
        backgroundColor: AppTheme.primaryColor,
        icon: Icon(Icons.add, color: Colors.white),
        label: Text('Ajouter', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.primaryColor.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.upload,
                    color: AppTheme.primaryColor,
                    size: 28,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chargements',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        widget.voyage.name,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.grey[600], size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _currentVoyage.agencesDepart.first.name ?? '—',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChargementCard(ChargementData item) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.inventory,
                      color: AppTheme.primaryColor,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.produit,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${item.quantite} ${item.unite ?? ''}• ${item.lieu}', // ← AJOUT DE L'UNITÉ
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  item.synchronise
                      ? Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.cloud_done,
                                color: Colors.green,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Synchronisé',
                                style: TextStyle(
                                  color: Colors.green[700],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.cloud_upload,
                                color: Colors.orange,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'En attente',
                                style: TextStyle(
                                  color: Colors.orange[700],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                ],
              ),
              if (item.notes != null && item.notes!.isNotEmpty) ...[
                SizedBox(height: 12),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.note, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.notes!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                  SizedBox(width: 4),
                  Text(
                    _formatDateTime(item.dateChargement),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.upload_outlined,
                size: 64,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Aucun chargement enregistré',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ajoutez votre premier chargement',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddChargementDialog() {
    final quantiteCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    final odometreCtrl = TextEditingController();
    DateTime date = DateTime.now();
    bool isSaving = false;
    List<ProduitCargaison> produitsCargaison = widget.voyage.cargaison.produits;
    ProduitCargaison? selectedProduit;
    bool useCustomProduit = false;



    // RÉCUPÉRER LA LISTE DES NOMS D'AGENCES DU VOYAGE
    List<String> nomsAgences = [];

    // Ajouter les noms des agences de départ
    for (final agence in _currentVoyage.agencesDepart) { // Utiliser _currentVoyage
      if (agence.name.isNotEmpty && agence.name != 'Agence ${agence.id}') {
        nomsAgences.add(agence.name);
        print('🏢 Agence départ: ${agence.id} -> "${agence.name}"');
      }
    }

   /* // Ajouter les noms des agences d'arrivée
    for (final agence in _currentVoyage.agencesArrivee) { // Utiliser _currentVoyage
      if (agence.name.isNotEmpty && agence.name != 'Agence ${agence.id}') {
        nomsAgences.add(agence.name);
        print('🏢 Agence arrivée: ${agence.id} -> "${agence.name}"');
      }
    }*/

    // Éliminer les doublons
    nomsAgences = nomsAgences.toSet().toList();

    // Trier par ordre alphabétique
    nomsAgences.sort();

    print('🔍 [ChargementScreen] ${nomsAgences.length} agence(s) trouvée(s): $nomsAgences');

    // Variables pour le dropdown lieu
    bool showCustomLieuField = false;
    TextEditingController customLieuCtrl = TextEditingController();

    // Sélectionner par défaut la première agence de départ si disponible
    String? selectedAgenceName = _currentVoyage.agencesDepart.isNotEmpty
        ? _currentVoyage.agencesDepart.first.name
        : null;

    // Variables pour le dropdown unité
    List<String> unites = ['tonne', 'kg', 'litres', 'm3', 'unite', 'palette','carton','conteneur_20', 'conteneur_40'];
    String selectedUnite = 'tonne';

    int? agenceID;

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 500,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header avec gradient
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primaryColor,
                        AppTheme.primaryColor.withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.add_circle_outline,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nouveau chargement',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              widget.voyage.name,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: isSaving
                            ? null
                            : () => Navigator.pop(context),
                        icon: Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                // Form content
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(24),
                    shrinkWrap: true,
                    children: [
                      _buildModernTextField(
                        controller: notesCtrl,
                        label: 'Produit / Désignation',
                        icon: Icons.inventory,
                        hint: 'Nom du produit à charger',
                        required: true,
                      ),

                      // Quantité
                      SizedBox(height: 16),
                      _buildModernTextField(
                        controller: quantiteCtrl,
                        label: 'Quantité',
                        icon: Icons.scale,
                        hint: '0.00',
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        required: true,
                      ),

                      // Unité
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.straighten, size: 18, color: AppTheme.primaryColor),
                              SizedBox(width: 8),
                              Text(
                                'Unité',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700],
                                ),
                              ),
                              SizedBox(width: 4),
                              Text('*', style: TextStyle(color: Colors.red, fontSize: 16)),
                            ],
                          ),
                          SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectedUnite,
                                isExpanded: true,
                                icon: Icon(Icons.arrow_drop_down, color: AppTheme.primaryColor),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[800],
                                ),
                                onChanged: (String? newValue) {
                                  setDialogState(() {
                                    selectedUnite = newValue!;
                                  });
                                },
                                items: unites.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 8),
                                      child: Text(value),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),

                      // Lieu de chargement
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 18, color: AppTheme.primaryColor),
                              SizedBox(width: 8),
                              Text(
                                'Lieu de chargement',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),

                          // Boutons pour choisir entre agence ou lieu personnalisé
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    setDialogState(() {
                                      showCustomLieuField = false;
                                      customLieuCtrl.clear();
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: !showCustomLieuField ? AppTheme.primaryColor.withOpacity(0.1) : Colors.transparent,
                                    foregroundColor: !showCustomLieuField ? AppTheme.primaryColor : Colors.grey[600],
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        bottomLeft: Radius.circular(8),
                                      ),
                                      side: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: Text('Choisir une agence'),
                                ),
                              ),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    setDialogState(() {
                                      showCustomLieuField = true;
                                      selectedAgenceName = null;
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: showCustomLieuField ? AppTheme.primaryColor.withOpacity(0.1) : Colors.transparent,
                                    foregroundColor: showCustomLieuField ? AppTheme.primaryColor : Colors.grey[600],
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(8),
                                        bottomRight: Radius.circular(8),
                                      ),
                                      side: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: Text('Lieu personnalisé'),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),

                          if (!showCustomLieuField)
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey[300]!),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedAgenceName,
                                  isExpanded: true,
                                  hint: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 8),
                                    child: Text(
                                      'Sélectionnez une agence',
                                      style: TextStyle(color: Colors.grey[500]),
                                    ),
                                  ),
                                  icon: Icon(Icons.arrow_drop_down, color: AppTheme.primaryColor),
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[800],
                                  ),
                                  onChanged: (String? newValue) {
                                    setDialogState(() {
                                      selectedAgenceName = newValue;
                                    });

                                  },
                                  items: nomsAgences.map<DropdownMenuItem<String>>((String nomAgence) {
                                    return DropdownMenuItem<String>(
                                      value: nomAgence,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 8),
                                        child: Text(
                                          nomAgence,
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),

                          if (showCustomLieuField)
                            TextField(
                              controller: customLieuCtrl,
                              decoration: InputDecoration(
                                hintText: 'Entrez le lieu de chargement',
                                filled: true,
                                fillColor: Colors.grey[50],
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
                                ),
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                prefixIcon: Icon(Icons.edit_location, color: AppTheme.primaryColor),
                              ),
                            ),
                        ],
                      ),

                      SizedBox(height: 16),
                      _buildModernTextField(
                        controller: odometreCtrl,
                        label: 'Odomètre (km)',
                        icon: Icons.speed,
                        hint: 'Kilométrage',
                        keyboardType: TextInputType.number,
                        required: true,
                      ),
                    ],
                  ),
                ),
                // Actions
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isSaving
                              ? null
                              : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Annuler'),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: isSaving
                              ? null
                              : () async {
                            final produit = notesCtrl.text.trim();
                            final q = double.tryParse(
                              quantiteCtrl.text.trim() == ''
                                  ? '0'
                                  : quantiteCtrl.text.trim(),
                            ) ??
                                0;
                            final odo = int.tryParse(
                              odometreCtrl.text.trim(),
                            );

                            // Récupérer le lieu sélectionné
                            String lieuFinal;

                            if (showCustomLieuField) {
                              lieuFinal = customLieuCtrl.text.trim();
                            } else {
                              lieuFinal = selectedAgenceName ?? '';
                            }

                            if (produit.isEmpty || q <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Veuillez remplir tous les champs requis',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            if (odo == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Veuillez saisir l\'odomètre (km)',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            // Vérification supplémentaire pour le lieu
                            if (lieuFinal.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Veuillez sélectionner ou saisir un lieu de chargement',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            setDialogState(() => isSaving = true);
                            try {
                              final rowId = await _db
                                  .into(_db.chargements)
                                  .insert(
                                ChargementsCompanion(
                                  voyageId: Value(widget.voyage.id),
                                  produit: Value(produit),
                                  quantite: Value(q),
                                  dateChargement: Value(date),
                                  lieu: Value(lieuFinal),
                                  notes: Value(selectedUnite),
                                  synchronise: const Value(false),
                                  unite: Value(selectedUnite),
                                ),
                              );

                              final syncData = {
                                'voyage_id': widget.voyage.id,
                                'produit': produit,
                                'quantite': q,
                                'unite': selectedUnite,
                                'date': date.toIso8601String(),
                                'lieu': lieuFinal,
                                'notes': selectedUnite,
                                'odometre': odo,
                                'agence_id' : _getAgenceIdFromName(selectedAgenceName),
                              };

                              await SyncService().addToSyncQueue(
                                modelName: 'chargement',
                                recordId: rowId,
                                operation: 'create',
                                data: syncData,
                              );

                              try {
                                await SyncService().syncVoyage(
                                  widget.voyage.id,
                                );
                              } catch (_) {}

                              Navigator.pop(context);
                              await _loadLocalItems();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Chargement ajouté avec succès',
                                      ),
                                    ],
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Erreur: ${e.toString()}',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } finally {
                              setDialogState(() => isSaving = false);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryColor,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isSaving
                              ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                              : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.save, size: 20),
                              SizedBox(width: 8),
                              Text('Enregistrer'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppTheme.primaryColor),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            if (required) ...[
              SizedBox(width: 4),
              Text('*', style: TextStyle(color: Colors.red, fontSize: 16)),
            ],
          ],
        ),
        SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  // Méthodes utilitaires
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
  //recuperer l'ID de l'agence choisie
  int? _getAgenceIdFromName(String? agenceName) {
    if (agenceName == null) return null;

    // Chercher dans les agences de départ
    for (final agence in _currentVoyage.agencesDepart) {
      if (agence.name == agenceName) {
        print('✅ ID agence trouvé: ${agence.id} pour "$agenceName"');
        return agence.id;
      }
    }

    // Chercher dans les agences d'arrivée si besoin
    for (final agence in _currentVoyage.agencesArrivee) {
      if (agence.name == agenceName) {
        print('✅ ID agence trouvé: ${agence.id} pour "$agenceName"');
        return agence.id;
      }
    }

    print('⚠️ Aucun ID trouvé pour "$agenceName"');
    return null;
  }

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
  }
}
