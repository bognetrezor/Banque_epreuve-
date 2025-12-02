import 'package:equatable/equatable.dart';

/// Entité User (Domain Layer)
/// Représente un utilisateur authentifié dans le système
class User extends Equatable {
  final String email;
  final String role;

  const User({
    required this.email,
    required this.role,
  });

  /// Vérifie si l'utilisateur a le rôle Étudiant Délégué
  bool get isEtudiantDelegue => role == 'Étudiant Délégué';

  /// Vérifie si l'utilisateur a le rôle Étudiant
  bool get isEtudiant => role == 'Étudiant';

  @override
  List<Object?> get props => [email, role];

  @override
  String toString() => 'User(email: $email, role: $role)';
}
