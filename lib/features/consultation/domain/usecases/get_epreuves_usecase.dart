import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/epreuve.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer les épreuves d'une session
class GetEpreuvesUseCase implements UseCase<List<Epreuve>, GetEpreuvesParams> {
  final ConsultationRepository repository;

  GetEpreuvesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Epreuve>>> call(GetEpreuvesParams params) async {
    return await repository.getEpreuves(params.sessionPeriode);
  }
}

/// Paramètres pour GetEpreuvesUseCase
class GetEpreuvesParams extends Equatable {
  final String sessionPeriode;

  const GetEpreuvesParams({required this.sessionPeriode});

  @override
  List<Object?> get props => [sessionPeriode];
}
