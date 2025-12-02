import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

/// Implémentation du repository d'authentification
/// Coordonne les datasources local et distant
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      // Appel au datasource distant
      final userModel = await remoteDataSource.login(
        email: email,
        password: password,
        role: role,
      );

      // Mise en cache de l'utilisateur
      await localDataSource.cacheUser(userModel);

      // Retourne le User (entité domain)
      return Right(userModel);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('Erreur inconnue: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      // Appel au datasource distant
      await remoteDataSource.logout();

      // Suppression du cache local
      await localDataSource.clearCache();

      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('Erreur lors de la déconnexion: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, User?>> checkAuthStatus() async {
    try {
      // Récupère l'utilisateur du cache
      final cachedUser = await localDataSource.getCachedUser();

      return Right(cachedUser);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('Erreur lors de la vérification: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, bool>> canAccess(String requiredRole) async {
    try {
      // Récupère l'utilisateur du cache
      final cachedUser = await localDataSource.getCachedUser();

      if (cachedUser == null) {
        return const Right(false);
      }

      // Vérifie le rôle
      final hasAccess = cachedUser.role == requiredRole;
      return Right(hasAccess);
    } catch (e) {
      return Left(AuthFailure('Erreur lors de la vérification des droits'));
    }
  }
}
