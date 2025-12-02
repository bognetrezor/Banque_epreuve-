import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

/// Interface du repository d'authentification (Domain Layer)
/// Définit les opérations d'authentification sans spécifier l'implémentation
abstract class AuthRepository {
  /// Connecte un utilisateur avec email et mot de passe
  /// Retourne Either<Failure, User>:
  /// - Left(Failure) en cas d'échec
  /// - Right(User) en cas de succès
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
    required String role,
  });

  /// Déconnecte l'utilisateur actuel
  /// Retourne Either<Failure, void>:
  /// - Left(Failure) en cas d'échec
  /// - Right(void) en cas de succès
  Future<Either<Failure, void>> logout();

  /// Vérifie si un utilisateur est déjà connecté
  /// Retourne Either<Failure, User?>:
  /// - Left(Failure) en cas d'échec
  /// - Right(User?) avec User si connecté, null sinon
  Future<Either<Failure, User?>> checkAuthStatus();

  /// Vérifie si l'utilisateur a accès à une fonctionnalité basée sur son rôle
  /// Retourne Either<Failure, bool>
  Future<Either<Failure, bool>> canAccess(String requiredRole);
}
