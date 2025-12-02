import 'dart:typed_data';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/entities/epreuve_draft.dart';
import '../../../domain/usecases/generate_pdf_preview_usecase.dart';
import '../../../domain/usecases/scan_document_usecase.dart';
import '../../../domain/usecases/upload_epreuve_usecase.dart';
import 'upload_event.dart';
import 'upload_state.dart';

/// BLoC pour gérer le scan et l'upload d'épreuves
class UploadBloc extends Bloc<UploadEvent, UploadState> {
  final ScanDocumentUseCase scanDocumentUseCase;
  final UploadEpreuveUseCase uploadEpreuveUseCase;
  final GeneratePdfPreviewUseCase generatePdfPreviewUseCase;

  // État temporaire pour construire le brouillon
  List<Uint8List>? _currentImages;
  String? _currentNiveau;
  String? _currentFiliere;
  String? _currentMatiere;
  String? _currentSession;

  UploadBloc({
    required this.scanDocumentUseCase,
    required this.uploadEpreuveUseCase,
    required this.generatePdfPreviewUseCase,
  }) : super(const UploadInitial()) {
    on<ScanDocumentRequested>(_onScanDocumentRequested);
    on<SetScannedImages>(_onSetScannedImages);
    on<SetEpreuveMetadata>(_onSetEpreuveMetadata);
    on<GeneratePdfPreviewRequested>(_onGeneratePdfPreviewRequested);
    on<UploadEpreuveRequested>(_onUploadEpreuveRequested);
    on<ResetUploadForm>(_onResetUploadForm);
  }

  /// Handler pour ScanDocumentRequested
  Future<void> _onScanDocumentRequested(
    ScanDocumentRequested event,
    Emitter<UploadState> emit,
  ) async {
    emit(const UploadScanning());

    final result = await scanDocumentUseCase(NoParams());

    result.fold(
      (failure) => emit(UploadError(failure.message)),
      (images) {
        _currentImages = images;
        emit(UploadImagesScanned(images));
      },
    );
  }

  /// Handler pour SetScannedImages
  void _onSetScannedImages(
    SetScannedImages event,
    Emitter<UploadState> emit,
  ) {
    _currentImages = event.images;
    emit(UploadImagesScanned(event.images));
  }

  /// Handler pour SetEpreuveMetadata
  void _onSetEpreuveMetadata(
    SetEpreuveMetadata event,
    Emitter<UploadState> emit,
  ) {
    _currentNiveau = event.niveau;
    _currentFiliere = event.filiere;
    _currentMatiere = event.matiere;
    _currentSession = event.session;

    if (_currentImages != null && _currentImages!.isNotEmpty) {
      emit(UploadDraftReady(
        images: _currentImages!,
        niveau: event.niveau,
        filiere: event.filiere,
        matiere: event.matiere,
        session: event.session,
      ));
    }
  }

  /// Handler pour GeneratePdfPreviewRequested
  Future<void> _onGeneratePdfPreviewRequested(
    GeneratePdfPreviewRequested event,
    Emitter<UploadState> emit,
  ) async {
    emit(const UploadGeneratingPdf());

    final result = await generatePdfPreviewUseCase(
      GeneratePdfPreviewParams(images: event.images),
    );

    result.fold(
      (failure) => emit(UploadError(failure.message)),
      (pdfPath) => emit(UploadPdfGenerated(
        pdfPath: pdfPath,
        images: event.images,
      )),
    );
  }

  /// Handler pour UploadEpreuveRequested
  Future<void> _onUploadEpreuveRequested(
    UploadEpreuveRequested event,
    Emitter<UploadState> emit,
  ) async {
    // Vérifier que toutes les données sont présentes
    if (_currentImages == null ||
        _currentNiveau == null ||
        _currentFiliere == null ||
        _currentMatiere == null ||
        _currentSession == null) {
      emit(const UploadError('Données incomplètes'));
      return;
    }

    emit(const UploadUploading());

    // Créer le brouillon
    final draft = EpreuveDraft(
      niveau: _currentNiveau!,
      filiere: _currentFiliere!,
      matiere: _currentMatiere!,
      session: _currentSession!,
      images: _currentImages!,
    );

    final result = await uploadEpreuveUseCase(
      UploadEpreuveParams(draft: draft),
    );

    result.fold(
      (failure) => emit(UploadError(failure.message)),
      (uploadResult) => emit(UploadSuccess(uploadResult)),
    );
  }

  /// Handler pour ResetUploadForm
  void _onResetUploadForm(
    ResetUploadForm event,
    Emitter<UploadState> emit,
  ) {
    _currentImages = null;
    _currentNiveau = null;
    _currentFiliere = null;
    _currentMatiere = null;
    _currentSession = null;
    emit(const UploadInitial());
  }
}
