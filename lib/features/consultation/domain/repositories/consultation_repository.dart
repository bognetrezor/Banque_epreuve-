import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/epreuve.dart';
import '../entities/filiere.dart';
import '../entities/matiere.dart';
import '../entities/niveau.dart';
import '../entities/session.dart';

/// Interface du repository de consultation (Domain Layer)
/// Définit les opérations de consultation sans spécifier l'implémentation
abstract class ConsultationRepository {
  /// Récupère tous les niveaux disponibles
  Future<Either<Failure, List<Niveau>>> getNiveaux();

  /// Récupère les filières d'un niveau donné
  Future<Either<Failure, List<Filiere>>> getFilieres(String niveauNom);

  /// Récupère les matières d'une filière donnée
  Future<Either<Failure, List<Matiere>>> getMatieres(String filiereNom);

  /// Récupère les sessions d'une matière donnée
  Future<Either<Failure, List<Session>>> getSessions(String matiereNom);

  /// Récupère les épreuves d'une session donnée
  Future<Either<Failure, List<Epreuve>>> getEpreuves(String sessionPeriode);

  /// Recherche des épreuves par mot-clé
  Future<Either<Failure, List<Epreuve>>> searchEpreuves(String query);

  /// Récupère une épreuve par son ID
  Future<Either<Failure, Epreuve>> getEpreuveById(String id);
}
