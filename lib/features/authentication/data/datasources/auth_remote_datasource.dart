import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// Interface du datasource distant pour l'authentification
abstract class AuthRemoteDataSource {
  /// Authentifie un utilisateur via l'API
  Future<UserModel> login({
    required String email,
    required String password,
    required String role,
  });

  /// Déconnecte l'utilisateur via l'API
  Future<void> logout();
}

/// Implémentation mock du datasource distant
/// TODO: Remplacer par vraie implémentation avec ApiClient
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // Données mock pour les tests
  final Map<String, Map<String, dynamic>> _mockUsers = {
    'etudiant@test.com': {
      'password': 'password123',
      'role': 'Étudiant',
    },
    'delegue@test.com': {
      'password': 'password123',
      'role': 'Étudiant Délégué',
    },
  };

  @override
  Future<UserModel> login({
    required String email,
    required String password,
    required String role,
  }) async {
    // Simule un délai réseau
    await Future.delayed(const Duration(milliseconds: 500));

    // Validation basique
    if (email.isEmpty || password.isEmpty) {
      throw const AuthException('Email et mot de passe requis');
    }

    // Vérification des credentials mock
    final mockUser = _mockUsers[email];
    if (mockUser == null || mockUser['password'] != password) {
      throw const AuthException('Email ou mot de passe incorrect');
    }

    // Vérification du rôle
    if (mockUser['role'] != role) {
      throw const AuthException('Rôle incorrect');
    }

    // Succès - retourne le UserModel
    return UserModel(
      email: email,
      role: role,
    );
  }

  @override
  Future<void> logout() async {
    // Simule un délai réseau
    await Future.delayed(const Duration(milliseconds: 300));

    // Dans une vraie app, on invaliderait le token côté serveur
    return;
  }
}
