import '../../domain/entities/niveau.dart';

/// Modèle Niveau (Data Layer)
/// Étend l'entité Niveau et ajoute la sérialisation JSON
class NiveauModel extends Niveau {
  const NiveauModel({required super.nom});

  /// Crée un NiveauModel depuis JSON
  factory NiveauModel.fromJson(Map<String, dynamic> json) {
    return NiveauModel(
      nom: json['nom'] as String,
    );
  }

  /// Convertit le NiveauModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
    };
  }

  /// Crée un NiveauModel depuis une entité Niveau
  factory NiveauModel.fromEntity(Niveau niveau) {
    return NiveauModel(
      nom: niveau.nom,
    );
  }
}
