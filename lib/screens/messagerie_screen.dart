import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';

class MessagerieScreen extends StatefulWidget {
  @override
  _MessagerieScreenState createState() => _MessagerieScreenState();
}

class _MessagerieScreenState extends State<MessagerieScreen> {
  final TextEditingController _composerController = TextEditingController();
  bool _isLoading = false;
  bool _isSending = false;
  String _scope = 'voyage'; // 'voyage' | 'tous'
  List<Map<String, dynamic>> _messages = [];
  int? _partnerId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    await _ensurePartnerId();
    await _loadMessages();
  }

  Future<void> _ensurePartnerId() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    try {
      final id = await provider.odooService.getUserPartnerId();
      setState(() => _partnerId = id);
    } catch (_) {}
  }

  Future<void> _loadMessages() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    if (!provider.isOnline) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Hors ligne: la messagerie nécessite Internet.')),
      );
      return;
    }
    setState(() => _isLoading = true);
    try {
      if (_scope == 'voyage') {
        final v = provider.currentVoyage ??
            (provider.voyages.isNotEmpty ? provider.voyages.first : null);
        if (v == null) {
          setState(() {
            _messages = [];
          });
        } else {
          final serverId = v.serverId;
          if (serverId == null) {
            setState(() => _messages = []);
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Voyage non synchronisé: impossible de charger la messagerie.',
                ),
              ),
            );
            return;
          }
          final list = await provider.odooService.getMessages(
            modelName: 'sil.voyage',
            resId: serverId,
          );
          setState(() => _messages = list);
        }
      } else {
        // Tous mes messages: messages où je suis auteur OU destinataire
        final pid = _partnerId;
        final list = await provider.odooService.getMessages(
          domain: pid == null
              ? []
              : [
                  '|',
                  ['author_id', '=', pid],
                  ['partner_ids', 'in', [pid]],
                ],
        );
        setState(() => _messages = list);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur chargement messages: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _sendMessage() async {
    final text = _composerController.text.trim();
    if (text.isEmpty) return;

    final provider = Provider.of<AppProvider>(context, listen: false);
    if (!provider.isOnline) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Hors ligne: impossible d\'envoyer un message.')),
      );
      return;
    }
    final v = provider.currentVoyage ??
        (provider.voyages.isNotEmpty ? provider.voyages.first : null);
    if (v == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Aucun voyage sélectionné pour poster un message.')),
      );
      return;
    }
    final serverId = v.serverId;
    if (serverId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Voyage non synchronisé: envoi impossible.')),
      );
      return;
    }
    final pid = _partnerId;

    setState(() => _isSending = true);
    try {
      final id = await provider.odooService.postMessage(
        model: 'sil.voyage',
        resId: serverId,
        body: text,
        partnerIds: pid != null ? [pid] : null,
      );
      if (id != null) {
        _composerController.clear();
        await _loadMessages();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Message envoyé')),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Échec de l\'envoi du message')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur envoi: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  String _stripHtml(String html) {
    return html
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]+>'), '')
        .trim();
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = context.watch<AppProvider>().isOnline;
    return Scaffold(
      appBar: AppBar(
        title: Text('Messagerie'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          if (!isOnline)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              color: Colors.orange.withOpacity(0.12),
              child: Row(
                children: [
                  Icon(Icons.wifi_off, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Hors ligne — la messagerie fonctionne uniquement en ligne.',
                      style: TextStyle(color: Colors.orange[900]),
                    ),
                  ),
                ],
              ),
            ),
          _buildScopeSwitcher(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: isOnline ? _loadMessages : () async {},
              child: _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : _messages.isEmpty
                      ? _buildEmpty()
                      : ListView.builder(
                          padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final m = _messages[index];
                            final author = (m['author_id'] is List &&
                                    (m['author_id'] as List).isNotEmpty)
                                ? (m['author_id'] as List)[1]?.toString() ?? 'Inconnu'
                                : (m['email_from']?.toString() ?? 'Inconnu');
                            final body = _stripHtml(m['body']?.toString() ?? '');
                            final date = m['date']?.toString();
                            return Card(
                              margin: EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                title: Text(
                                  author,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Text(body),
                                    if (date != null) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        date,
                                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ),
          _buildComposer(),
        ],
      ),
    );
  }

  Widget _buildScopeSwitcher() {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _scope == 'voyage'
                  ? null
                  : () async {
                      setState(() => _scope = 'voyage');
                      await _loadMessages();
                    },
              icon: Icon(Icons.route),
              label: Text('Voyage courant'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _scope == 'tous'
                  ? null
                  : () async {
                      setState(() => _scope = 'tous');
                      await _loadMessages();
                    },
              icon: Icon(Icons.all_inbox),
              label: Text('Tous mes messages'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return ListView(
      children: [
        const SizedBox(height: 120),
        Center(
          child: Column(
            children: [
              Icon(Icons.mail_outline, size: 72, color: Colors.grey[400]),
              const SizedBox(height: 12),
              Text('Aucun message', style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 8),
              Text('Tirez pour rafraîchir', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComposer() {
    final isOnline = context.watch<AppProvider>().isOnline;
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.2))),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _composerController,
                minLines: 1,
                maxLines: 4,
                enabled: isOnline && !_isSending,
                decoration: InputDecoration(
                  hintText: 'Écrire un message...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: (!isOnline || _isSending) ? null : _sendMessage,
              icon: _isSending
                  ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : Icon(Icons.send),
              label: Text('Envoyer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
