import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/validation_status.dart';
import '../repositories/epreuve_management_repository.dart';

/// Use case pour vérifier le statut de validation
class CheckValidationStatusUseCase
    implements UseCase<ValidationStatus, CheckValidationStatusParams> {
  final EpreuveManagementRepository repository;

  CheckValidationStatusUseCase(this.repository);

  @override
  Future<Either<Failure, ValidationStatus>> call(
    CheckValidationStatusParams params,
  ) async {
    return await repository.checkValidationStatus(params.epreuveId);
  }
}

/// Paramètres pour CheckValidationStatusUseCase
class CheckValidationStatusParams extends Equatable {
  final String epreuveId;

  const CheckValidationStatusParams({required this.epreuveId});

  @override
  List<Object?> get props => [epreuveId];
}
