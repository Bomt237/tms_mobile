class OdooRecord {
  final int id;
  final String name;

  OdooRecord({required this.id, required this.name});

  factory OdooRecord.create(dynamic value) {
    if (value is List && value.isNotEmpty) {
      return OdooRecord(id: value[0] as int, name: value[1] as String);
    }
    // Handle cases where the value might be false or empty
    return OdooRecord(id: 0, name: '');
  }

  // If you need to serialize it back to a simple ID for other API calls
  int toJson() => id;
}
