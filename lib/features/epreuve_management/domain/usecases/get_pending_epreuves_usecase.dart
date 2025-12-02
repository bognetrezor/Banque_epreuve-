import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/validation_status.dart';
import '../repositories/epreuve_management_repository.dart';

/// Use case pour récupérer les épreuves en attente
class GetPendingEpreuvesUseCase
    implements UseCase<List<ValidationStatus>, NoParams> {
  final EpreuveManagementRepository repository;

  GetPendingEpreuvesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ValidationStatus>>> call(NoParams params) async {
    return await repository.getPendingEpreuves();
  }
}
