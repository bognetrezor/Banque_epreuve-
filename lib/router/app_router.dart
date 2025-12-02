import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/authentication/presentation/bloc/auth_bloc.dart';
import '../features/authentication/presentation/bloc/auth_state.dart';
import '../features/authentication/presentation/pages/login_page.dart';
import '../features/consultation/presentation/pages/consultation_page.dart';

/// Router principal de l'application basé sur l'état d'authentification
class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // Si l'utilisateur est authentifié
        if (state is Authenticated) {
          // Vérifier le rôle pour rediriger vers la bonne page
          if (state.user.isEtudiantDelegue) {
            // Étudiant délégué : accès à la consultation ET à l'ajout d'épreuves
            // Pour l'instant, on affiche la page de consultation
            // TODO: Créer une HomePage avec navigation vers consultation et ajout
            return const ConsultationPage();
          } else {
            // Étudiant simple : accès uniquement à la consultation
            return const ConsultationPage();
          }
        }

        // Si en cours de chargement
        if (state is AuthLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Par défaut (état initial, non authentifié ou erreur) : afficher la page de login
        return const LoginPage();
      },
    );
  }
}
