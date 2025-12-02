import 'package:equatable/equatable.dart';

/// Entité Filière (Domain Layer)
/// Représente une filière/spécialisation (Génie Logiciel, Réseaux, etc.)
class Filiere extends Equatable {
  final String nom;
  final String niveauParent;

  const Filiere({
    required this.nom,
    required this.niveauParent,
  });

  @override
  List<Object?> get props => [nom, niveauParent];

  @override
  String toString() => 'Filiere(nom: $nom, niveauParent: $niveauParent)';
}
