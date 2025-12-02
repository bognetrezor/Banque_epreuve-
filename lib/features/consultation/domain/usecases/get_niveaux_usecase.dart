import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/niveau.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer tous les niveaux
class GetNiveauxUseCase implements UseCase<List<Niveau>, NoParams> {
  final ConsultationRepository repository;

  GetNiveauxUseCase(this.repository);

  @override
  Future<Either<Failure, List<Niveau>>> call(NoParams params) async {
    return await repository.getNiveaux();
  }
}
