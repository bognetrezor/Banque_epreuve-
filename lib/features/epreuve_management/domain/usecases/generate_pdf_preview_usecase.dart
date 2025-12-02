import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/epreuve_management_repository.dart';

/// Use case pour générer un PDF de prévisualisation
class GeneratePdfPreviewUseCase implements UseCase<String, GeneratePdfPreviewParams> {
  final EpreuveManagementRepository repository;

  GeneratePdfPreviewUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(GeneratePdfPreviewParams params) async {
    return await repository.generatePdfPreview(params.images);
  }
}

/// Paramètres pour GeneratePdfPreviewUseCase
class GeneratePdfPreviewParams extends Equatable {
  final List<Uint8List> images;

  const GeneratePdfPreviewParams({required this.images});

  @override
  List<Object?> get props => [images];
}
