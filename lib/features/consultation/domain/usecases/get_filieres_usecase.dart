import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/filiere.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour récupérer les filières d'un niveau
class GetFilieresUseCase implements UseCase<List<Filiere>, GetFilieresParams> {
  final ConsultationRepository repository;

  GetFilieresUseCase(this.repository);

  @override
  Future<Either<Failure, List<Filiere>>> call(GetFilieresParams params) async {
    return await repository.getFilieres(params.niveauNom);
  }
}

/// Paramètres pour GetFilieresUseCase
class GetFilieresParams extends Equatable {
  final String niveauNom;

  const GetFilieresParams({required this.niveauNom});

  @override
  List<Object?> get props => [niveauNom];
}
