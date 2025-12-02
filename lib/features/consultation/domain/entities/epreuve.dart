import 'package:equatable/equatable.dart';

/// Entité Épreuve (Domain Layer)
/// Représente un document d'examen/épreuve
class Epreuve extends Equatable {
  final String id;
  final String titre;
  final String filiere;
  final String niveau;
  final String matiere;
  final String session;
  final DateTime dateAjout;
  final String taille;
  final int pages;
  final int vues;
  final int telechargements;
  final String? urlFichier;

  const Epreuve({
    required this.id,
    required this.titre,
    required this.filiere,
    required this.niveau,
    required this.matiere,
    required this.session,
    required this.dateAjout,
    required this.taille,
    required this.pages,
    required this.vues,
    required this.telechargements,
    this.urlFichier,
  });

  @override
  List<Object?> get props => [
        id,
        titre,
        filiere,
        niveau,
        matiere,
        session,
        dateAjout,
        taille,
        pages,
        vues,
        telechargements,
        urlFichier,
      ];

  @override
  String toString() {
    return 'Epreuve(id: $id, titre: $titre, filiere: $filiere, niveau: $niveau, '
        'matiere: $matiere, session: $session, dateAjout: $dateAjout, '
        'taille: $taille, pages: $pages, vues: $vues, telechargements: $telechargements)';
  }
}
