import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/epreuve.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer une épreuve par son ID
class GetEpreuveByIdUseCase implements UseCase<Epreuve, GetEpreuveByIdParams> {
  final ConsultationRepository repository;

  GetEpreuveByIdUseCase(this.repository);

  @override
  Future<Either<Failure, Epreuve>> call(GetEpreuveByIdParams params) async {
    return await repository.getEpreuveById(params.id);
  }
}

/// Paramètres pour GetEpreuveByIdUseCase
class GetEpreuveByIdParams extends Equatable {
  final String id;

  const GetEpreuveByIdParams({required this.id});

  @override
  List<Object?> get props => [id];
}
