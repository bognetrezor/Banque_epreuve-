import '../../domain/entities/user.dart';

/// Modèle User (Data Layer)
/// Étend l'entité User et ajoute la sérialisation JSON
class UserModel extends User {
  const UserModel({
    required super.email,
    required super.role,
  });

  /// Crée un UserModel depuis JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] as String,
      role: json['role'] as String,
    );
  }

  /// Convertit le UserModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'role': role,
    };
  }

  /// Crée un UserModel depuis une entité User
  factory UserModel.fromEntity(User user) {
    return UserModel(
      email: user.email,
      role: user.role,
    );
  }

  /// Copie avec modifications
  UserModel copyWith({
    String? email,
    String? role,
  }) {
    return UserModel(
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }
}
