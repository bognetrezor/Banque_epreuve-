import 'package:equatable/equatable.dart';

/// Entité Session (Domain Layer)
/// Représente une session d'examen (02/2023, 06/2023, etc.)
class Session extends Equatable {
  final String periode;
  final String matiereParent;

  const Session({
    required this.periode,
    required this.matiereParent,
  });

  /// Retourne le mois de la session (format: MM)
  String get mois => periode.split('/')[0];

  /// Retourne l'année de la session (format: YYYY)
  String get annee => periode.split('/')[1];

  @override
  List<Object?> get props => [periode, matiereParent];

  @override
  String toString() => 'Session(periode: $periode, matiereParent: $matiereParent)';
}
