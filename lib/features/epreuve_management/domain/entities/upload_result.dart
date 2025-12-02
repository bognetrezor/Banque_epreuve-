import 'package:equatable/equatable.dart';

/// Entité UploadResult (Domain Layer)
/// Représente le résultat d'un upload d'épreuve
class UploadResult extends Equatable {
  final bool success;
  final String message;
  final int? pageCount;
  final String? pdfPath;
  final String? responseData;
  final String? errorDetails;

  const UploadResult({
    required this.success,
    required this.message,
    this.pageCount,
    this.pdfPath,
    this.responseData,
    this.errorDetails,
  });

  @override
  List<Object?> get props => [
        success,
        message,
        pageCount,
        pdfPath,
        responseData,
        errorDetails,
      ];

  @override
  String toString() {
    return 'UploadResult(success: $success, message: $message, pageCount: $pageCount)';
  }
}
