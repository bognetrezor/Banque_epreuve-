import '../../domain/entities/validation_status.dart';

/// Modèle ValidationStatus (Data Layer)
/// Étend l'entité ValidationStatus et ajoute la sérialisation JSON
class ValidationStatusModel extends ValidationStatus {
  const ValidationStatusModel({
    required super.epreuveId,
    required super.status,
    super.submittedAt,
    super.reviewedAt,
    super.reviewComment,
  });

  /// Crée un ValidationStatusModel depuis JSON
  factory ValidationStatusModel.fromJson(Map<String, dynamic> json) {
    return ValidationStatusModel(
      epreuveId: json['epreuveId'] as String,
      status: _parseStatus(json['status'] as String),
      submittedAt: json['submittedAt'] != null
          ? DateTime.parse(json['submittedAt'] as String)
          : null,
      reviewedAt: json['reviewedAt'] != null
          ? DateTime.parse(json['reviewedAt'] as String)
          : null,
      reviewComment: json['reviewComment'] as String?,
    );
  }

  /// Convertit le ValidationStatusModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'epreuveId': epreuveId,
      'status': _statusToString(status),
      if (submittedAt != null) 'submittedAt': submittedAt!.toIso8601String(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt!.toIso8601String(),
      if (reviewComment != null) 'reviewComment': reviewComment,
    };
  }

  /// Crée un ValidationStatusModel depuis une entité ValidationStatus
  factory ValidationStatusModel.fromEntity(ValidationStatus status) {
    return ValidationStatusModel(
      epreuveId: status.epreuveId,
      status: status.status,
      submittedAt: status.submittedAt,
      reviewedAt: status.reviewedAt,
      reviewComment: status.reviewComment,
    );
  }

  /// Parse le statut depuis une chaîne
  static ValidationStatusType _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'en_attente':
        return ValidationStatusType.pending;
      case 'approved':
      case 'validee':
        return ValidationStatusType.approved;
      case 'rejected':
      case 'rejetee':
        return ValidationStatusType.rejected;
      default:
        return ValidationStatusType.pending;
    }
  }

  /// Convertit le statut en chaîne
  static String _statusToString(ValidationStatusType status) {
    switch (status) {
      case ValidationStatusType.pending:
        return 'pending';
      case ValidationStatusType.approved:
        return 'approved';
      case ValidationStatusType.rejected:
        return 'rejected';
    }
  }
}
