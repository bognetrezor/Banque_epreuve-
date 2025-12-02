import '../../domain/entities/session.dart';

/// Modèle Session (Data Layer)
/// Étend l'entité Session et ajoute la sérialisation JSON
class SessionModel extends Session {
  const SessionModel({
    required super.periode,
    required super.matiereParent,
  });

  /// Crée un SessionModel depuis JSON
  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      periode: json['periode'] as String,
      matiereParent: json['matiereParent'] as String,
    );
  }

  /// Convertit le SessionModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'periode': periode,
      'matiereParent': matiereParent,
    };
  }

  /// Crée un SessionModel depuis une entité Session
  factory SessionModel.fromEntity(Session session) {
    return SessionModel(
      periode: session.periode,
      matiereParent: session.matiereParent,
    );
  }
}
