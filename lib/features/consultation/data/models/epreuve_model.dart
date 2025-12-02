import '../../domain/entities/epreuve.dart';

/// Modèle Épreuve (Data Layer)
/// Étend l'entité Epreuve et ajoute la sérialisation JSON
class EpreuveModel extends Epreuve {
  const EpreuveModel({
    required super.id,
    required super.titre,
    required super.filiere,
    required super.niveau,
    required super.matiere,
    required super.session,
    required super.dateAjout,
    required super.taille,
    required super.pages,
    required super.vues,
    required super.telechargements,
    super.urlFichier,
  });

  /// Crée un EpreuveModel depuis JSON
  factory EpreuveModel.fromJson(Map<String, dynamic> json) {
    return EpreuveModel(
      id: json['id'] as String,
      titre: json['titre'] as String,
      filiere: json['filiere'] as String,
      niveau: json['niveau'] as String,
      matiere: json['matiere'] as String,
      session: json['session'] as String,
      dateAjout: DateTime.parse(json['dateAjout'] as String),
      taille: json['taille'] as String,
      pages: json['pages'] as int,
      vues: json['vues'] as int,
      telechargements: json['telechargements'] as int,
      urlFichier: json['urlFichier'] as String?,
    );
  }

  /// Convertit le EpreuveModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'filiere': filiere,
      'niveau': niveau,
      'matiere': matiere,
      'session': session,
      'dateAjout': dateAjout.toIso8601String(),
      'taille': taille,
      'pages': pages,
      'vues': vues,
      'telechargements': telechargements,
      'urlFichier': urlFichier,
    };
  }

  /// Crée un EpreuveModel depuis une entité Epreuve
  factory EpreuveModel.fromEntity(Epreuve epreuve) {
    return EpreuveModel(
      id: epreuve.id,
      titre: epreuve.titre,
      filiere: epreuve.filiere,
      niveau: epreuve.niveau,
      matiere: epreuve.matiere,
      session: epreuve.session,
      dateAjout: epreuve.dateAjout,
      taille: epreuve.taille,
      pages: epreuve.pages,
      vues: epreuve.vues,
      telechargements: epreuve.telechargements,
      urlFichier: epreuve.urlFichier,
    );
  }

  /// Copie avec modifications
  EpreuveModel copyWith({
    String? id,
    String? titre,
    String? filiere,
    String? niveau,
    String? matiere,
    String? session,
    DateTime? dateAjout,
    String? taille,
    int? pages,
    int? vues,
    int? telechargements,
    String? urlFichier,
  }) {
    return EpreuveModel(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      filiere: filiere ?? this.filiere,
      niveau: niveau ?? this.niveau,
      matiere: matiere ?? this.matiere,
      session: session ?? this.session,
      dateAjout: dateAjout ?? this.dateAjout,
      taille: taille ?? this.taille,
      pages: pages ?? this.pages,
      vues: vues ?? this.vues,
      telechargements: telechargements ?? this.telechargements,
      urlFichier: urlFichier ?? this.urlFichier,
    );
  }
}
