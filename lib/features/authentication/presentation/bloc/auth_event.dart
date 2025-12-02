import 'package:equatable/equatable.dart';

/// Events pour le AuthBloc
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event déclenché lors d'une tentative de connexion
class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  final String role;

  const LoginRequested({
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, role];
}

/// Event déclenché lors d'une déconnexion
class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}

/// Event déclenché pour vérifier le statut d'authentification
class CheckAuthStatusRequested extends AuthEvent {
  const CheckAuthStatusRequested();
}
