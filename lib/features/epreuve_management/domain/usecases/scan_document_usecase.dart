import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/epreuve_management_repository.dart';

/// Use case pour scanner un document
class ScanDocumentUseCase implements UseCase<List<Uint8List>, NoParams> {
  final EpreuveManagementRepository repository;

  ScanDocumentUseCase(this.repository);

  @override
  Future<Either<Failure, List<Uint8List>>> call(NoParams params) async {
    return await repository.scanDocument();
  }
}
