import 'dart:typed_data';
import 'package:equatable/equatable.dart';

/// Entité EpreuveDraft (Domain Layer)
/// Représente un brouillon d'épreuve avant soumission
class EpreuveDraft extends Equatable {
  final String niveau;
  final String filiere;
  final String matiere;
  final String session;
  final List<Uint8List> images;

  const EpreuveDraft({
    required this.niveau,
    required this.filiere,
    required this.matiere,
    required this.session,
    required this.images,
  });

  /// Retourne le nombre de pages
  int get pageCount => images.length;

  /// Vérifie si le brouillon est valide
  bool get isValid =>
      niveau.isNotEmpty &&
      filiere.isNotEmpty &&
      matiere.isNotEmpty &&
      session.isNotEmpty &&
      images.isNotEmpty;

  @override
  List<Object?> get props => [niveau, filiere, matiere, session, images];

  @override
  String toString() {
    return 'EpreuveDraft(niveau: $niveau, filiere: $filiere, matiere: $matiere, '
        'session: $session, pageCount: $pageCount)';
  }
}
