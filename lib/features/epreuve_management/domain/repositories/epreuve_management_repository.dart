import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/epreuve_draft.dart';
import '../entities/upload_result.dart';
import '../entities/validation_status.dart';

/// Interface du repository de gestion d'épreuves (Domain Layer)
/// Définit les opérations de gestion d'épreuves sans spécifier l'implémentation
abstract class EpreuveManagementRepository {
  /// Scanne un document et retourne les images
  Future<Either<Failure, List<Uint8List>>> scanDocument();

  /// Upload une épreuve vers le serveur
  Future<Either<Failure, UploadResult>> uploadEpreuve(EpreuveDraft draft);

  /// Génère un PDF de prévisualisation
  Future<Either<Failure, String>> generatePdfPreview(List<Uint8List> images);

  /// Vérifie le statut de validation d'une épreuve
  Future<Either<Failure, ValidationStatus>> checkValidationStatus(
    String epreuveId,
  );

  /// Récupère les épreuves en attente de validation
  Future<Either<Failure, List<ValidationStatus>>> getPendingEpreuves();
}
