import 'dart:convert';
import '../models/user_model.dart';

/// Interface du datasource local pour l'authentification
abstract class AuthLocalDataSource {
  /// Récupère l'utilisateur en cache
  Future<UserModel?> getCachedUser();

  /// Met en cache l'utilisateur
  Future<void> cacheUser(UserModel user);

  /// Supprime l'utilisateur du cache
  Future<void> clearCache();
}

/// Implémentation du datasource local avec stockage en mémoire
/// TODO: Remplacer par SharedPreferences pour persistence réelle
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  UserModel? _cachedUser;

  @override
  Future<UserModel?> getCachedUser() async {
    return _cachedUser;
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    _cachedUser = user;
  }

  @override
  Future<void> clearCache() async {
    _cachedUser = null;
  }
}
