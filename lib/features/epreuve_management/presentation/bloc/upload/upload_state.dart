import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/upload_result.dart';

/// States pour le UploadBloc
abstract class UploadState extends Equatable {
  const UploadState();

  @override
  List<Object?> get props => [];
}

/// État initial
class UploadInitial extends UploadState {
  const UploadInitial();
}

/// État de scan en cours
class UploadScanning extends UploadState {
  const UploadScanning();
}

/// État avec images scannées
class UploadImagesScanned extends UploadState {
  final List<Uint8List> images;

  const UploadImagesScanned(this.images);

  @override
  List<Object?> get props => [images];
}

/// État avec brouillon prêt (images + métadonnées)
class UploadDraftReady extends UploadState {
  final List<Uint8List> images;
  final String niveau;
  final String filiere;
  final String matiere;
  final String session;

  const UploadDraftReady({
    required this.images,
    required this.niveau,
    required this.filiere,
    required this.matiere,
    required this.session,
  });

  @override
  List<Object?> get props => [images, niveau, filiere, matiere, session];
}

/// État de génération de PDF en cours
class UploadGeneratingPdf extends UploadState {
  const UploadGeneratingPdf();
}

/// État avec PDF généré
class UploadPdfGenerated extends UploadState {
  final String pdfPath;
  final List<Uint8List> images;

  const UploadPdfGenerated({
    required this.pdfPath,
    required this.images,
  });

  @override
  List<Object?> get props => [pdfPath, images];
}

/// État d'upload en cours
class UploadUploading extends UploadState {
  const UploadUploading();
}

/// État d'upload réussi
class UploadSuccess extends UploadState {
  final UploadResult result;

  const UploadSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

/// État d'erreur
class UploadError extends UploadState {
  final String message;

  const UploadError(this.message);

  @override
  List<Object?> get props => [message];
}
