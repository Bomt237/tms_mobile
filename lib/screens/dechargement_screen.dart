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
  final AppDatabase _db = SyncService().database;
  List<DechargementData> _items = [];
  StreamSubscription<SyncEvent>? _syncSub;
  bool _isLoading = false;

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
    // Charger seulement si le voyage est arrivé ou en retour
    if (widget.voyage.status == 'arrivee' || widget.voyage.status == 'retour') {
      final list =
          await (_db.select(_db.dechargements)
                ..where((t) => t.voyageId.equals(widget.voyage.id))
                ..orderBy([(t) => OrderingTerm.desc(t.dateDechargement)]))
              .get();
      setState(() => _items = list);
    } else {
      setState(() => _items = []);
    }
  }

  @override
  void dispose() {
    _syncSub?.cancel();
    super.dispose();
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
                      return _buildDechargementCard(_items[index - 1]);
                    },
                  ),
      ),
      floatingActionButton: (widget.voyage.status == 'arrivee' || widget.voyage.status == 'retour')
          ? FloatingActionButton.extended(
              onPressed: _showAddDechargementDialog,
              backgroundColor: AppTheme.primaryColor,
              icon: Icon(Icons.add, color: Colors.white),
              label: Text('Ajouter', style: TextStyle(color: Colors.white)),
            )
          : null,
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
                  child: Icon(Icons.download, color: AppTheme.primaryColor, size: 28),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Déchargements',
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
                    widget.voyage.agenceArrivee?.name?? '—',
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

  Widget _buildDechargementCard(DechargementData item) {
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
                    child: Icon(Icons.inventory, color: AppTheme.primaryColor, size: 20),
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
                          '${item.quantite} ${item.unite ?? ''} • ${item.lieu}', // AJOUTER L'UNITÉ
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
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.cloud_done, color: Colors.green, size: 16),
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
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.cloud_upload, color: Colors.orange, size: 16),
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
                          style: TextStyle(fontSize: 13, color: Colors.grey[700]),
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
                    _formatDateTime(item.dateDechargement),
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
                Icons.download_outlined,
                size: 64,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Aucun déchargement enregistré',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ajoutez votre premier déchargement',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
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
    final agenceArrivee = widget.voyage.agenceArrivee;
    final agenceDepart = widget.voyage.agenceDepart;

    final bool hasArrivee =
    (agenceArrivee?.id != null &&
        agenceArrivee!.id != 0 &&
        (agenceArrivee.name?.isNotEmpty ?? false));

    final lieuCtrl = TextEditingController(
      text: hasArrivee
          ? agenceArrivee?.name ?? ''
          : agenceDepart?.name ?? '',
    );
    final notesCtrl = TextEditingController();
    final odometreCtrl = TextEditingController();
    DateTime date = DateTime.now();
    bool isSaving = false;

    // Variables pour le dropdown lieu
    List<String> lieuxOptions = [];
    final List<String> agencesList = [
      'LDGDH',
      'M120A',
      'M120C',
      'M120D',
      'M120E',
      'M120F',
      'M120G',
      'M120H',
      'M120R',
      'M130',
      'METAL',
      'METPR',
      'MFBUR',
      'MGBER',
      'MGCMC',
      'MGJAP',
      'MGLMC',
      'MGMET',
      'MGMOK',
      'MGPLA',
      'MGSA',
      'MGSAV',
      'MGYAS',
      'MLMC1',
      'MP100',
      'MP120',
      'MPGAR',
      'P120',
      'PDMET',
      'PDYAS',
      'PFMET',
      'PFPLA',
      'PFYAS',
      'PGDHA',
      'PLAQU',
      'POAS',
      'PORT',
      'QHMET',
      'QHSE',
      'SCMIC',
      'SFYAS',
      'SOREPCO 120CB',
      'SOREPCO AKWA - AKBTQ',
      'SOREPCO ALIMENTAIRE BESSENGUE - LDBES',
      'SOREPCO ALIMENTAIRE DJELENG - LDDJE',
      'SOREPCO ALIMENTAIRE MBOPPI - LDMBO',
      'SOREPCO ALMENTAIRE BESSENGUE - ALBES',
      'SOREPCO BAMENDA - BQBAM',
      'SOREPCO BEACH - M80',
      'SOREPCO BEACH - SBEA',
      'SOREPCO BERTOUA - BQBER',
      'SOREPCO CMIC',
      'SOREPCO DJELENG - BQDJE',
      'SOREPCO DJELENG - DJEMA',
      'SOREPCO DJELENG - DJEMB',
      'SOREPCO DOUCHE - BQDOU',
      'SOREPCO ELIG-EDZOA - BQELI',
      'SOREPCO EMERAUDE - BQEME',
      'SOREPCO EMERAUDE - EMMAG',
      'SOREPCO EMERAUDE - MAGEM',
      'SOREPCO GRAND HANGAR - BQGDH',
      'SOREPCO GRAND HANGAR - GHMAG',
      'SOREPCO HM MOKOLO - HMMOK',
      'SOREPCO HM MOKOLO - MOMA2',
      'SOREPCO HM MOKOLO - MOMAG',
      'SOREPCO HM MOKOLO - MOPAR',
    ];
    bool showCustomLieuField = false;
    TextEditingController customLieuCtrl = TextEditingController();
    String? selectedLieu = widget.voyage.agenceArrivee?.name;

    // Variables pour le dropdown unité
    List<String> unites = ['Tonne', 'kg', 'Litres', 'Mètre cube', 'Unité', 'Palette'];
    String selectedUnite = 'Tonne'; // Valeur par défaut

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false, // Empêcher la fermeture pendant le chargement
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          constraints: BoxConstraints(maxWidth: 500, maxHeight: MediaQuery.of(context).size.height * 0.8),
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
                      child: Icon(Icons.add_circle_outline, color: Colors.white, size: 24),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nouveau déchargement',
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
                      onPressed: isSaving ? null : () => Navigator.pop(context),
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
                      controller: produitCtrl,
                      label: 'Produit / Désignation',
                      icon: Icons.inventory,
                      hint: 'Nom du produit à décharger',
                      required: true,
                    ),

                    //quantité
                    SizedBox(height: 16),
                    _buildModernTextField(
                      controller: quantiteCtrl,
                      label: 'Quantité',
                      icon: Icons.scale,
                      hint: '0.00',
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      required: true,
                    ),
                    /*SizedBox(height: 16),
                    _buildModernTextField(
                      controller: lieuCtrl,
                      label: 'Lieu de déchargement',
                      icon: Icons.location_on,
                      hint: 'Adresse ou site',
                    ),*/

                    // Unité (Nouveau champ dropdown)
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

                    // Lieu de déchargement (Dropdown avec option personnalisée)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 18, color: AppTheme.primaryColor),
                            SizedBox(width: 8),
                            Text(
                              'Lieu de déchargement',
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
                                    selectedLieu = null;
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
                                    selectedLieu = null;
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
                                value: selectedLieu,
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
                                    selectedLieu = newValue;
                                  });
                                },
                                items: [
                                  // Option par défaut si disponible
                                  if (widget.voyage.agenceArrivee?.name != null)
                                    DropdownMenuItem<String>(
                                      value: widget.voyage.agenceArrivee!.name!,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 8),
                                        child: Text(widget.voyage.agenceArrivee!.name!),
                                      ),
                                    ),

                                  // TODO: Ajouter ici les autres agences
                                  // Séparateur visuel
                                  DropdownMenuItem<String>(
                                    enabled: false,
                                    child: Container(
                                      height: 1,
                                      color: Colors.grey[300],
                                      margin: EdgeInsets.symmetric(vertical: 4),
                                    ),
                                  ),

                                  // Toutes les agences
                                  ...agencesList.map<DropdownMenuItem<String>>((String agence) {
                                    return DropdownMenuItem<String>(
                                      value: agence,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 8),
                                        child: Text(
                                          agence,
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ],
                              ),
                            ),
                          ),

                        if (showCustomLieuField)
                          TextField(
                            controller: customLieuCtrl,
                            decoration: InputDecoration(
                              hintText: 'Entrez le lieu de déchargement',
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

                    SizedBox(height: 16),
                    _buildModernTextField(
                      controller: notesCtrl,
                      label: 'Notes',
                      icon: Icons.note,
                      hint: 'Observations (optionnel)',
                    ),
                    SizedBox(height: 16),
                    _buildModernTextField(
                      controller: odometreCtrl,
                      label: 'Odomètre d\'arrivée (km)',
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
                        onPressed: isSaving ? null : () => Navigator.pop(context),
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
                        onPressed: isSaving ? null : () async {
                          final produit = produitCtrl.text.trim();
                          final q = double.tryParse(
                                quantiteCtrl.text.trim() == ''
                                    ? '0'
                                    : quantiteCtrl.text.trim(),
                              ) ??
                              0;
                          final odo = int.tryParse(odometreCtrl.text.trim());

                          // Récupérer le lieu sélectionné
                          String lieuFinal;
                          if (showCustomLieuField) {
                            lieuFinal = customLieuCtrl.text.trim();
                          } else {
                            lieuFinal = selectedLieu ?? '';
                          }

                          if (produit.isEmpty || q <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Veuillez remplir tous les champs requis'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (odo == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Veuillez renseigner l\'odomètre d\'arrivée'),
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
                                  'Veuillez sélectionner ou saisir un lieu de dechargement',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }


                          setDialogState(() => isSaving = true);
                          try {
                            final rowId = await _db
                                .into(_db.dechargements)
                                .insert(
                                  DechargementsCompanion(
                                    voyageId: Value(widget.voyage.id),
                                    produit: Value(produit),
                                    quantite: Value(q),
                                    unite: Value(selectedUnite),
                                    dateDechargement: Value(date),
                                    lieu: Value(lieuFinal), // ← Utiliser lieuFinal ici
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
                                'unite': selectedUnite, // AJOUTER L'UNITÉ
                                'date': date.toIso8601String(),
                                'lieu': lieuFinal, // ← Et ici aussi
                                'notes': notesCtrl.text.trim(),
                                'agence_id': hasArrivee
                                    ? widget.voyage.agenceArrivee?.id
                                    : widget.voyage.agenceDepart?.id,
                                'odometre': odo,
                              },
                            );
                            try {
                              await SyncService().syncVoyage(widget.voyage.id);
                            } catch (_) {}
                            Navigator.pop(context);
                            await _loadLocalItems();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(Icons.check_circle, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text('Déchargement ajouté avec succès'),
                                  ],
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Erreur: ${e.toString()}'),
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
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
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
              Text(
                '*',
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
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

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} à ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
