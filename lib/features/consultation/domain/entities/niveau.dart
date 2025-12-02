import 'package:equatable/equatable.dart';

/// Entité Niveau (Domain Layer)
/// Représente un niveau académique (BTS, Licence, etc.)
class Niveau extends Equatable {
  final String nom;

  const Niveau({required this.nom});

  @override
  List<Object?> get props => [nom];

  @override
  String toString() => 'Niveau(nom: $nom)';
}
