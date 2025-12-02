import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/epreuve.dart';
import '../../domain/entities/filiere.dart';
import '../../domain/entities/matiere.dart';
import '../../domain/entities/niveau.dart';
import '../../domain/entities/session.dart';
import '../../domain/repositories/consultation_repository.dart';
import '../datasources/consultation_local_datasource.dart';

/// Implémentation du repository de consultation
/// Coordonne le datasource local (et potentiellement distant)
class ConsultationRepositoryImpl implements ConsultationRepository {
  final ConsultationLocalDataSource localDataSource;

  ConsultationRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Niveau>>> getNiveaux() async {
    try {
      final niveaux = await localDataSource.getNiveaux();
      return Right(niveaux);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération des niveaux'));
    }
  }

  @override
  Future<Either<Failure, List<Filiere>>> getFilieres(String niveauNom) async {
    try {
      final filieres = await localDataSource.getFilieres(niveauNom);
      return Right(filieres);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération des filières'));
    }
  }

  @override
  Future<Either<Failure, List<Matiere>>> getMatieres(String filiereNom) async {
    try {
      final matieres = await localDataSource.getMatieres(filiereNom);
      return Right(matieres);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération des matières'));
    }
  }

  @override
  Future<Either<Failure, List<Session>>> getSessions(String matiereNom) async {
    try {
      final sessions = await localDataSource.getSessions(matiereNom);
      return Right(sessions);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération des sessions'));
    }
  }

  @override
  Future<Either<Failure, List<Epreuve>>> getEpreuves(String sessionPeriode) async {
    try {
      // Note: Pour une implémentation complète, vous devriez passer
      // niveau, filiere, et matiere en paramètres
      // Pour l'instant, on utilise des valeurs par défaut
      final epreuves = await localDataSource.getEpreuves(
        sessionPeriode,
        niveau: 'BTS',
        filiere: 'Génie Logiciel',
        matiere: 'Programmation',
      );
      return Right(epreuves);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération des épreuves'));
    }
  }

  @override
  Future<Either<Failure, List<Epreuve>>> searchEpreuves(String query) async {
    try {
      final epreuves = await localDataSource.searchEpreuves(query);
      return Right(epreuves);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la recherche'));
    }
  }

  @override
  Future<Either<Failure, Epreuve>> getEpreuveById(String id) async {
    try {
      final epreuve = await localDataSource.getEpreuveById(id);
      return Right(epreuve);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Erreur lors de la récupération de l\'épreuve'));
    }
  }
}
