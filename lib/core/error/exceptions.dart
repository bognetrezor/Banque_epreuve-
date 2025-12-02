/// Exception levée quand l'API retourne une erreur
class ServerException implements Exception {
  final String message;

  const ServerException([this.message = 'Erreur serveur']);

  @override
  String toString() => 'ServerException: $message';
}

/// Exception levée quand le cache est vide ou corrompu
class CacheException implements Exception {
  final String message;

  const CacheException([this.message = 'Erreur de cache']);

  @override
  String toString() => 'CacheException: $message';
}

/// Exception levée quand il n'y a pas de connexion réseau
class NetworkException implements Exception {
  final String message;

  const NetworkException([this.message = 'Pas de connexion internet']);

  @override
  String toString() => 'NetworkException: $message';
}

/// Exception levée quand l'authentification échoue
class AuthException implements Exception {
  final String message;

  const AuthException([this.message = 'Authentification échouée']);

  @override
  String toString() => 'AuthException: $message';
}

/// Exception levée quand les données sont invalides
class ValidationException implements Exception {
  final String message;

  const ValidationException([this.message = 'Données invalides']);

  @override
  String toString() => 'ValidationException: $message';
}
