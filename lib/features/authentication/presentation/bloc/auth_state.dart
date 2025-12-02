import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

/// States pour le AuthBloc
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// État initial - aucune action n'a été effectuée
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// État de chargement - une opération est en cours
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// État authentifié - utilisateur connecté avec succès
class Authenticated extends AuthState {
  final User user;

  const Authenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// État non authentifié - utilisateur déconnecté
class Unauthenticated extends AuthState {
  const Unauthenticated();
}

/// État d'erreur - une erreur s'est produite
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
