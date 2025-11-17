import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tms_mobile/models/vehicle_document.dart';
import 'package:tms_mobile/services/odoo_service_clean.dart';
import 'package:tms_mobile/screens/incidents_list_screen.dart';

class VehicleDocumentsScreen extends StatelessWidget {
  final int vehicleId;
  final String vehicleName;

  const VehicleDocumentsScreen({
    Key? key,
    required this.vehicleId,
    required this.vehicleName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Documents du véhicule',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        actions: [
          IconButton(
            icon: Icon(Icons.warning_amber_rounded),
            tooltip: 'Voir les incidents de ce véhicule',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => IncidentsListScreen(
                    vehicleId: vehicleId,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _fetchAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState();
          }
          if (snapshot.hasError) {
            return _buildErrorState(context, snapshot.error.toString());
          }
          return _buildContent(snapshot.data ?? {});
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Chargement des documents...',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
            const SizedBox(height: 16),
            Text(
              'Erreur de chargement',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _refreshData(context),
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Réessayer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(Map<String, dynamic> data) {
    final List<VehicleDocument> silDocs =
        (data['sil'] as List<VehicleDocument>? ?? <VehicleDocument>[]);
    final List<Map<String, dynamic>> atts =
        (data['att'] as List<Map<String, dynamic>>? ??
        <Map<String, dynamic>>[]);

    if (silDocs.isEmpty && atts.isEmpty) {
      return _buildEmptyState();
    }

    return CustomScrollView(
      slivers: [
        // En-tête du véhicule
        SliverToBoxAdapter(child: _buildVehicleHeader()),

        // Section des documents SIL
        if (silDocs.isNotEmpty)
          _buildDocumentSection(
            title: 'Documents administratifs',
            icon: Icons.description_rounded,
            documents: silDocs,
            isSilDocument: true,
          ),

        // Section des pièces jointes
        if (atts.isNotEmpty)
          _buildDocumentSection(
            title: 'Pièces jointes',
            icon: Icons.attach_file_rounded,
            documents: atts,
            isSilDocument: false,
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  Widget _buildVehicleHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.shade50, Colors.blue.shade100],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.shade200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_shipping_rounded,
                color: Colors.blue.shade700,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  vehicleName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.blue.shade900,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Gestion des documents associés',
            style: TextStyle(fontSize: 14, color: Colors.blue.shade700),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSection({
    required String title,
    required IconData icon,
    required List<dynamic> documents,
    required bool isSilDocument,
  }) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue.shade700, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    documents.length.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue.shade800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...documents.map<Widget>((d) {
              if (isSilDocument && d is VehicleDocument) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildSilDocumentItem(d),
                );
              } else if (!isSilDocument && d is Map<String, dynamic>) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildAttachmentItem(d),
                );
              } else {
                return const SizedBox.shrink();
              }
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_open_rounded,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 20),
            Text(
              'Aucun document trouvé',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Aucun document n\'est actuellement associé à ce véhicule.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard({
    required String title,
    required List<Widget> details,
    required IconData icon,
    required Color iconColor,
    Color? backgroundColor,
    Color? borderColor,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 2,
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor ?? Colors.transparent),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    ...details,
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSilDocumentItem(VehicleDocument document) {
    final type = document.typeDocument ?? 'Non spécifié';
    final status = document.status ?? 'Inconnu';
    final dateExp = document.dateExpiration != null
        ? DateFormat('dd/MM/yyyy').format(document.dateExpiration!)
        : 'Non définie';

    final statusColor = _getStatusColor(status);
    final isExpired =
        document.dateExpiration != null &&
        document.dateExpiration!.isBefore(DateTime.now());
    final Color bgColor = isExpired ? Colors.red.shade50 : Colors.green.shade50;
    final Color brColor = isExpired
        ? Colors.red.shade200
        : Colors.green.shade200;

    return _buildDocumentCard(
      title: document.name,
      details: [
        _buildDetailRow('Type', type),
        _buildDetailRow(
          'Statut',
          status,
          valueColor: isExpired ? Colors.red : Colors.green.shade700,
        ),
        _buildDetailRow(
          'Expiration',
          dateExp,
          valueColor: isExpired ? Colors.red : null,
          icon: isExpired ? Icons.warning_amber_rounded : null,
        ),
      ],
      icon: Icons.description_rounded,
      iconColor: Colors.blue.shade700,
      backgroundColor: bgColor,
      borderColor: brColor,
      onTap: () => _onDocumentTap(document),
    );
  }

  Widget _buildAttachmentItem(Map<String, dynamic> attachment) {
    final name = (attachment['name'] ?? 'Sans nom') as String;
    final mime = (attachment['mimetype'] ?? '-') as String;
    final created = (attachment['create_date'] ?? '') as String;
    final formattedDate = _formatDate(created);

    return _buildDocumentCard(
      title: name,
      details: [
        _buildDetailRow('Type MIME', mime),
        _buildDetailRow('Date de création', formattedDate),
      ],
      icon: Icons.attach_file_rounded,
      iconColor: Colors.green.shade700,
      onTap: () => _onAttachmentTap(attachment),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    Color? valueColor,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (icon != null)
            Icon(icon, size: 14, color: valueColor ?? Colors.grey.shade600),
          if (icon != null) const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                color: valueColor ?? Colors.grey.shade800,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'valide':
      case 'validé':
        return Colors.green.shade700;
      case 'en attente':
      case 'en cours':
        return Colors.orange.shade700;
      case 'expiré':
      case 'rejeté':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd/MM/yyyy à HH:mm').format(date);
    } catch (e) {
      return dateString;
    }
  }

  void _onDocumentTap(VehicleDocument document) {
    // Implémenter l'action de visualisation du document
    print('Document tapped: ${document.name}');
  }

  void _onAttachmentTap(Map<String, dynamic> attachment) {
    // Implémenter l'action de visualisation de la pièce jointe
    print('Attachment tapped: ${attachment['name']}');
  }

  void _refreshData(BuildContext context) {
    // Rafraîchir les données
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => VehicleDocumentsScreen(
          vehicleId: vehicleId,
          vehicleName: vehicleName,
        ),
      ),
    );
  }

  Future<Map<String, dynamic>> _fetchAll() async {
    final service = OdooService();
    var sil = await service.getVehicleSilDocuments(vehicleId);
    if (sil.isEmpty) {
      sil = await service.getVehicleSilDocumentsFromVehicle(vehicleId);
    }
    final att = await service.getVehicleAttachments(vehicleId);
    return {'sil': sil, 'att': att};
  }
}
