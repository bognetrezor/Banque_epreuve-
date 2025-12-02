import 'dart:typed_data';
import 'package:equatable/equatable.dart';

/// Events pour le UploadBloc
abstract class UploadEvent extends Equatable {
  const UploadEvent();

  @override
  List<Object?> get props => [];
}

/// Event pour scanner un document
class ScanDocumentRequested extends UploadEvent {
  const ScanDocumentRequested();
}

/// Event pour définir les images scannées manuellement
class SetScannedImages extends UploadEvent {
  final List<Uint8List> images;

  const SetScannedImages(this.images);

  @override
  List<Object?> get props => [images];
}

/// Event pour définir les métadonnées de l'épreuve
class SetEpreuveMetadata extends UploadEvent {
  final String niveau;
  final String filiere;
  final String matiere;
  final String session;

  const SetEpreuveMetadata({
    required this.niveau,
    required this.filiere,
    required this.matiere,
    required this.session,
  });

  @override
  List<Object?> get props => [niveau, filiere, matiere, session];
}

/// Event pour générer une prévisualisation PDF
class GeneratePdfPreviewRequested extends UploadEvent {
  final List<Uint8List> images;

  const GeneratePdfPreviewRequested(this.images);

  @override
  List<Object?> get props => [images];
}

/// Event pour uploader l'épreuve
class UploadEpreuveRequested extends UploadEvent {
  const UploadEpreuveRequested();
}

/// Event pour réinitialiser le formulaire
class ResetUploadForm extends UploadEvent {
  const ResetUploadForm();
}
