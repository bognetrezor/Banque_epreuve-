import 'package:equatable/equatable.dart';

/// Classe abstraite représentant un échec dans l'application
/// Utilisée pour gérer les erreurs de manière fonctionnelle avec dartz
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Échec lié au serveur (API)
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Erreur serveur']) : super(message);
}

/// Échec lié au cache local
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Erreur de cache']) : super(message);
}

/// Échec lié à la connexion réseau
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Pas de connexion internet'])
      : super(message);
}

/// Échec lié à l'authentification
class AuthFailure extends Failure {
  const AuthFailure([String message = 'Authentification échouée'])
      : super(message);
}

/// Échec lié à la validation des données
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Données invalides'])
      : super(message);
}

/// Échec lié au scan de document
class ScanFailure extends Failure {
  const ScanFailure([String message = 'Échec du scan']) : super(message);
}

/// Échec lié à l'upload de fichier
class UploadFailure extends Failure {
  const UploadFailure([String message = 'Échec de l\'upload'])
      : super(message);
}
