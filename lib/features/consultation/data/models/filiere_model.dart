import '../../domain/entities/filiere.dart';

/// Modèle Filière (Data Layer)
/// Étend l'entité Filiere et ajoute la sérialisation JSON
class FiliereModel extends Filiere {
  const FiliereModel({
    required super.nom,
    required super.niveauParent,
  });

  /// Crée un FiliereModel depuis JSON
  factory FiliereModel.fromJson(Map<String, dynamic> json) {
    return FiliereModel(
      nom: json['nom'] as String,
      niveauParent: json['niveauParent'] as String,
    );
  }

  /// Convertit le FiliereModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'niveauParent': niveauParent,
    };
  }

  /// Crée un FiliereModel depuis une entité Filiere
  factory FiliereModel.fromEntity(Filiere filiere) {
    return FiliereModel(
      nom: filiere.nom,
      niveauParent: filiere.niveauParent,
    );
  }
}
