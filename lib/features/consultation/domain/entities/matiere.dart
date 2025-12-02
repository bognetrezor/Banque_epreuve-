import 'package:equatable/equatable.dart';

/// Entité Matière (Domain Layer)
/// Représente une matière/cours (Programmation, Base de Données, etc.)
class Matiere extends Equatable {
  final String nom;
  final String filiereParent;

  const Matiere({
    required this.nom,
    required this.filiereParent,
  });

  @override
  List<Object?> get props => [nom, filiereParent];

  @override
  String toString() => 'Matiere(nom: $nom, filiereParent: $filiereParent)';
}
