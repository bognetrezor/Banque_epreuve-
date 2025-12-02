/// Constantes globales de l'application

class AppConstants {
  // API Configuration
  static const String apiBaseUrl = 'http://localhost:8080';
  static const String apiEpreuvesEndpoint = '/api/epreuves';

  // Cache keys
  static const String cacheKeyNiveaux = 'cached_niveaux';
  static const String cacheKeyFilieres = 'cached_filieres';
  static const String cacheKeyMatieres = 'cached_matieres';
  static const String cacheKeySessions = 'cached_sessions';
  static const String cacheKeyEpreuves = 'cached_epreuves';

  // Auth keys
  static const String authTokenKey = 'auth_token';
  static const String userRoleKey = 'user_role';
  static const String userEmailKey = 'user_email';

  // User roles
  static const String roleEtudiant = 'Étudiant';
  static const String roleEtudiantDelegue = 'Étudiant Délégué';

  // File settings
  static const int maxFileSizeMB = 50;
  static const List<String> allowedFileTypes = ['pdf', 'jpg', 'jpeg', 'png'];

  // Pagination
  static const int itemsPerPage = 20;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheExpiration = Duration(hours: 24);

  // Private constructor pour empêcher l'instanciation
  AppConstants._();
}
