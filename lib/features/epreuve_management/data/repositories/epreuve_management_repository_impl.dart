import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/epreuve_draft.dart';
import '../../domain/entities/upload_result.dart';
import '../../domain/entities/validation_status.dart';
import '../../domain/repositories/epreuve_management_repository.dart';
import '../datasources/epreuve_management_datasource.dart';
import '../models/epreuve_draft_model.dart';

/// Implémentation du repository de gestion d'épreuves
/// Coordonne le datasource
class EpreuveManagementRepositoryImpl implements EpreuveManagementRepository {
  final EpreuveManagementDataSource dataSource;

  EpreuveManagementRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<Uint8List>>> scanDocument() async {
    try {
      final images = await dataSource.scanDocument();
      return Right(images);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Erreur lors du scan: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, UploadResult>> uploadEpreuve(
    EpreuveDraft draft,
  ) async {
    try {
      // Convertir l'entité en model pour extraire les métadonnées
      final draftModel = EpreuveDraftModel.fromEntity(draft);

      final result = await dataSource.uploadEpreuve(
        images: draft.images,
        metadata: draftModel.toMetadata(),
      );

      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Erreur lors de l\'upload: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> generatePdfPreview(
    List<Uint8List> images,
  ) async {
    try {
      final pdfPath = await dataSource.generatePdfPreview(images);
      return Right(pdfPath);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(
        CacheFailure('Erreur lors de la génération du PDF: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, ValidationStatus>> checkValidationStatus(
    String epreuveId,
  ) async {
    try {
      final status = await dataSource.checkValidationStatus(epreuveId);
      return Right(status);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(
        ServerFailure('Erreur lors de la vérification: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<ValidationStatus>>> getPendingEpreuves() async {
    try {
      final epreuves = await dataSource.getPendingEpreuves();
      return Right(epreuves);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(
        ServerFailure('Erreur lors de la récupération: ${e.toString()}'),
      );
    }
  }
}
