import '../../domain/entities/upload_result.dart';

/// Modèle UploadResult (Data Layer)
/// Étend l'entité UploadResult et ajoute la création depuis Map
class UploadResultModel extends UploadResult {
  const UploadResultModel({
    required super.success,
    required super.message,
    super.pageCount,
    super.pdfPath,
    super.responseData,
    super.errorDetails,
  });

  /// Crée un UploadResultModel depuis un Map (réponse API/service)
  factory UploadResultModel.fromMap(Map<String, dynamic> map) {
    return UploadResultModel(
      success: map['success'] as bool? ?? false,
      message: map['message'] as String? ?? 'Aucun message',
      pageCount: map['pageCount'] as int?,
      pdfPath: map['pdfPath'] as String?,
      responseData: map['response'] as String?,
      errorDetails: map['error'] as String?,
    );
  }

  /// Crée un UploadResultModel depuis une entité UploadResult
  factory UploadResultModel.fromEntity(UploadResult result) {
    return UploadResultModel(
      success: result.success,
      message: result.message,
      pageCount: result.pageCount,
      pdfPath: result.pdfPath,
      responseData: result.responseData,
      errorDetails: result.errorDetails,
    );
  }

  /// Convertit en Map
  Map<String, dynamic> toMap() {
    return {
      'success': success,
      'message': message,
      if (pageCount != null) 'pageCount': pageCount,
      if (pdfPath != null) 'pdfPath': pdfPath,
      if (responseData != null) 'response': responseData,
      if (errorDetails != null) 'error': errorDetails,
    };
  }
}
