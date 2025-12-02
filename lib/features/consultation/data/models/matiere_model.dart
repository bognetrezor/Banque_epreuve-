import '../../domain/entities/matiere.dart';

/// Modèle Matière (Data Layer)
/// Étend l'entité Matiere et ajoute la sérialisation JSON
class MatiereModel extends Matiere {
  const MatiereModel({
    required super.nom,
    required super.filiereParent,
  });

  /// Crée un MatiereModel depuis JSON
  factory MatiereModel.fromJson(Map<String, dynamic> json) {
    return MatiereModel(
      nom: json['nom'] as String,
      filiereParent: json['filiereParent'] as String,
    );
  }

  /// Convertit le MatiereModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'filiereParent': filiereParent,
    };
  }

  /// Crée un MatiereModel depuis une entité Matiere
  factory MatiereModel.fromEntity(Matiere matiere) {
    return MatiereModel(
      nom: matiere.nom,
      filiereParent: matiere.filiereParent,
    );
  }
}
