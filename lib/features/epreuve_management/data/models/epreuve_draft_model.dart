import '../../domain/entities/epreuve_draft.dart';

/// Modèle EpreuveDraft (Data Layer)
/// Étend l'entité EpreuveDraft et ajoute la sérialisation
class EpreuveDraftModel extends EpreuveDraft {
  const EpreuveDraftModel({
    required super.niveau,
    required super.filiere,
    required super.matiere,
    required super.session,
    required super.images,
  });

  /// Crée un EpreuveDraftModel depuis une entité EpreuveDraft
  factory EpreuveDraftModel.fromEntity(EpreuveDraft draft) {
    return EpreuveDraftModel(
      niveau: draft.niveau,
      filiere: draft.filiere,
      matiere: draft.matiere,
      session: draft.session,
      images: draft.images,
    );
  }

  /// Convertit en Map pour les métadonnées API
  Map<String, String> toMetadata() {
    return {
      'niveau': niveau,
      'filiere': filiere,
      'matiere': matiere,
      'session': session,
      'titre': '$matiere - $session',
      'pageCount': pageCount.toString(),
    };
  }
}
