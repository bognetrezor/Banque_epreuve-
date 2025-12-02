import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/epreuve_draft.dart';
import '../entities/upload_result.dart';
import '../repositories/epreuve_management_repository.dart';

/// Use case pour uploader une épreuve
class UploadEpreuveUseCase implements UseCase<UploadResult, UploadEpreuveParams> {
  final EpreuveManagementRepository repository;

  UploadEpreuveUseCase(this.repository);

  @override
  Future<Either<Failure, UploadResult>> call(UploadEpreuveParams params) async {
    return await repository.uploadEpreuve(params.draft);
  }
}

/// Paramètres pour UploadEpreuveUseCase
class UploadEpreuveParams extends Equatable {
  final EpreuveDraft draft;

  const UploadEpreuveParams({required this.draft});

  @override
  List<Object?> get props => [draft];
}
