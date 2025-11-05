import 'package:json_annotation/json_annotation.dart';

part 'gps_position.g.dart';

@JsonSerializable()
class GpsPosition {
  final int id;
  final int voyageId;
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double? altitude;
  final double? precision;
  final double? vitesse;
  final String? adresse;
  final bool synchronisee;
  final String? commentaire;

  GpsPosition({
    required this.id,
    required this.voyageId,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.altitude,
    this.precision,
    this.vitesse,
    this.adresse,
    this.synchronisee = false,
    this.commentaire,
  });

  factory GpsPosition.fromJson(Map<String, dynamic> json) => _$GpsPositionFromJson(json);
  Map<String, dynamic> toJson() => _$GpsPositionToJson(this);

  // Getters utilitaires
  bool get estValide => latitude != 0.0 && longitude != 0.0;
  bool get estPrecise => precision != null && precision! < 10.0; // Précision < 10m
  bool get estEnMouvement => vitesse != null && vitesse! > 5.0; // Vitesse > 5 km/h

  // Méthode copyWith
  GpsPosition copyWith({
    int? id,
    int? voyageId,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
    double? altitude,
    double? precision,
    double? vitesse,
    String? adresse,
    bool? synchronisee,
    String? commentaire,
  }) {
    return GpsPosition(
      id: id ?? this.id,
      voyageId: voyageId ?? this.voyageId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
      altitude: altitude ?? this.altitude,
      precision: precision ?? this.precision,
      vitesse: vitesse ?? this.vitesse,
      adresse: adresse ?? this.adresse,
      synchronisee: synchronisee ?? this.synchronisee,
      commentaire: commentaire ?? this.commentaire,
    );
  }
}
