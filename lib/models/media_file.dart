import 'dart:typed_data';
import 'dart:convert';


class MediaFile {
  final String fileName;
  final Uint8List bytes;
  final String mimetype;
  final String? path;
  final int size;

  MediaFile({
    required this.fileName,
    required this.bytes,
    required this.mimetype,
    this.path,
    required this.size,
  });

  /// Convertir en payload Odoo
  Map<String, dynamic> toOdooPayload({
    required int resId,
    required String resModel,
  }) {
    return {
      'name': fileName,
      'datas': base64Encode(bytes),
      'res_model': resModel,
      'res_id': resId,
      'mimetype': mimetype,
    };
  }
}
