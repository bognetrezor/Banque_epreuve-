import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/session.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer les sessions d'une matière
class GetSessionsUseCase implements UseCase<List<Session>, GetSessionsParams> {
  final ConsultationRepository repository;

  GetSessionsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Session>>> call(GetSessionsParams params) async {
    return await repository.getSessions(params.matiereNom);
  }
}

/// Paramètres pour GetSessionsUseCase
class GetSessionsParams extends Equatable {
  final String matiereNom;

  const GetSessionsParams({required this.matiereNom});

  @override
  List<Object?> get props => [matiereNom];
}
