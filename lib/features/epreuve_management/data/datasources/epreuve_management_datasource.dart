import 'dart:io';
import 'dart:typed_data';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/validation_status.dart';
import '../models/upload_result_model.dart';
import '../models/validation_status_model.dart';

/// Interface du datasource de gestion d'épreuves
abstract class EpreuveManagementDataSource {
  /// Scanne un document avec ML Kit
  Future<List<Uint8List>> scanDocument();

  /// Upload une épreuve (conversion PDF + envoi API)
  Future<UploadResultModel> uploadEpreuve({
    required List<Uint8List> images,
    required Map<String, String> metadata,
  });

  /// Génère un PDF de prévisualisation
  Future<String> generatePdfPreview(List<Uint8List> images);

  /// Vérifie le statut de validation
  Future<ValidationStatusModel> checkValidationStatus(String epreuveId);

  /// Récupère les épreuves en attente
  Future<List<ValidationStatusModel>> getPendingEpreuves();
}

/// Implémentation du datasource
/// Migré depuis lib/services/pdf_service.dart et epreuve_validation_service.dart
class EpreuveManagementDataSourceImpl implements EpreuveManagementDataSource {
  final String apiUrl;
  final DocumentScannerOptions scannerOptions;
  final ImagePicker imagePicker;

  EpreuveManagementDataSourceImpl({
    this.apiUrl = 'http://localhost:8080/api/epreuves',
    DocumentScannerOptions? scannerOptions,
    ImagePicker? imagePicker,
  })  : scannerOptions = scannerOptions ??
            DocumentScannerOptions(
              documentFormat: DocumentFormat.jpeg,
              mode: ScannerMode.full,
            ),
        imagePicker = imagePicker ?? ImagePicker();

  @override
  Future<List<Uint8List>> scanDocument() async {
    try {
      // Tenter le scan avec ML Kit
      final documentScanner = DocumentScanner(options: scannerOptions);
      final DocumentScanningResult result = await documentScanner.scanDocument();

      if (result.images.isEmpty) {
        throw const ServerException('Aucune image scannée');
      }

      // Convertir les images en Uint8List
      final images = <Uint8List>[];
      for (final imagePath in result.images) {
        final file = File(imagePath);
        final bytes = await file.readAsBytes();
        images.add(bytes);
      }

      return images;
    } catch (e) {
      // Fallback: utiliser la caméra
      try {
        final XFile? photo = await imagePicker.pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );

        if (photo == null) {
          throw const ServerException('Scan annulé');
        }

        final bytes = await photo.readAsBytes();
        return [bytes];
      } catch (fallbackError) {
        throw ServerException('Échec du scan: ${fallbackError.toString()}');
      }
    }
  }

  @override
  Future<UploadResultModel> uploadEpreuve({
    required List<Uint8List> images,
    required Map<String, String> metadata,
  }) async {
    try {
      // 1. Créer le document PDF
      final pdf = pw.Document();

      // Ajouter chaque image comme une page du PDF
      for (final imageData in images) {
        final image = pw.MemoryImage(imageData);

        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) {
              return pw.Center(
                child: pw.Image(
                  image,
                  fit: pw.BoxFit.contain,
                ),
              );
            },
          ),
        );
      }

      // 2. Sauvegarder le PDF dans un fichier temporaire
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final pdfFile = File('${tempDir.path}/epreuve_$timestamp.pdf');
      await pdfFile.writeAsBytes(await pdf.save());

      // 3. Préparer la requête multipart
      final request = http.MultipartRequest('POST', Uri.parse(apiUrl));

      // Ajouter le fichier PDF
      final multipartFile = await http.MultipartFile.fromPath(
        'file',
        pdfFile.path,
        filename: 'epreuve_${metadata['titre'] ?? 'document'}.pdf',
      );
      request.files.add(multipartFile);

      // Ajouter les métadonnées
      metadata.forEach((key, value) {
        request.fields[key] = value;
      });

      // 4. Envoyer la requête
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      // 5. Traiter la réponse
      if (response.statusCode == 200 || response.statusCode == 201) {
        return UploadResultModel(
          success: true,
          message: 'Épreuve envoyée avec succès',
          pageCount: images.length,
          pdfPath: pdfFile.path,
          responseData: response.body,
        );
      } else {
        // En cas d'erreur, supprimer le fichier
        try {
          await pdfFile.delete();
        } catch (e) {
          // Ignorer si suppression échoue
        }

        throw ServerException(
          'Erreur lors de l\'envoi: ${response.statusCode}',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Erreur inattendue: ${e.toString()}');
    }
  }

  @override
  Future<String> generatePdfPreview(List<Uint8List> images) async {
    try {
      final pdf = pw.Document();

      for (final imageData in images) {
        final image = pw.MemoryImage(imageData);
        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) => pw.Center(
              child: pw.Image(
                image,
                fit: pw.BoxFit.contain,
              ),
            ),
          ),
        );
      }

      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final file = File('${tempDir.path}/preview_$timestamp.pdf');
      await file.writeAsBytes(await pdf.save());

      return file.path;
    } catch (e) {
      throw const CacheException('Erreur lors de la génération du PDF');
    }
  }

  @override
  Future<ValidationStatusModel> checkValidationStatus(String epreuveId) async {
    // TODO: Implémenter l'appel API réel
    // Pour l'instant, retourne un statut mock
    await Future.delayed(const Duration(milliseconds: 500));

    return ValidationStatusModel(
      epreuveId: epreuveId,
      status: ValidationStatusType.pending,
      submittedAt: DateTime.now().subtract(const Duration(hours: 2)),
    );
  }

  @override
  Future<List<ValidationStatusModel>> getPendingEpreuves() async {
    // TODO: Implémenter l'appel API réel
    // Pour l'instant, retourne une liste vide
    await Future.delayed(const Duration(milliseconds: 500));

    return [];
  }
}
