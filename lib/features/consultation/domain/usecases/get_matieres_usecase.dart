import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/matiere.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer les matières d'une filière
class GetMatieresUseCase implements UseCase<List<Matiere>, GetMatieresParams> {
  final ConsultationRepository repository;

  GetMatieresUseCase(this.repository);

  @override
  Future<Either<Failure, List<Matiere>>> call(GetMatieresParams params) async {
    return await repository.getMatieres(params.filiereNom);
  }
}

/// Paramètres pour GetMatieresUseCase
class GetMatieresParams extends Equatable {
  final String filiereNom;

  const GetMatieresParams({required this.filiereNom});

  @override
  List<Object?> get props => [filiereNom];
}
