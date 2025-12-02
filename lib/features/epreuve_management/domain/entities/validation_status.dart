import 'package:equatable/equatable.dart';

/// Énumération du statut de validation
enum ValidationStatusType {
  pending, // En attente
  approved, // Validée
  rejected, // Rejetée
}

/// Entité ValidationStatus (Domain Layer)
/// Représente le statut de validation d'une épreuve
class ValidationStatus extends Equatable {
  final String epreuveId;
  final ValidationStatusType status;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;
  final String? reviewComment;

  const ValidationStatus({
    required this.epreuveId,
    required this.status,
    this.submittedAt,
    this.reviewedAt,
    this.reviewComment,
  });

  /// Retourne true si l'épreuve est en attente
  bool get isPending => status == ValidationStatusType.pending;

  /// Retourne true si l'épreuve est validée
  bool get isApproved => status == ValidationStatusType.approved;

  /// Retourne true si l'épreuve est rejetée
  bool get isRejected => status == ValidationStatusType.rejected;

  @override
  List<Object?> get props => [
        epreuveId,
        status,
        submittedAt,
        reviewedAt,
        reviewComment,
      ];

  @override
  String toString() {
    return 'ValidationStatus(epreuveId: $epreuveId, status: $status)';
  }
}
