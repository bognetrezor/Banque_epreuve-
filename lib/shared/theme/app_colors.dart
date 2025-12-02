import 'package:flutter/material.dart';

/// Définit les couleurs utilisées dans l'application
class AppColors {
  // Couleurs principales
  static const Color primary = Color(0xFF6750A4);      // Violet principal
  static const Color primaryLight = Color(0xFFE6E0FA); // Violet clair
  static const Color secondary = Color(0xFF3F51B5);    // Bleu indigo
  static const Color accent = Color(0xFF009688);       // Vert teal
  static const Color success = Color(0xFF4CAF50);      // Vert

  // Couleurs de fond
  static const Color background = Color(0xFFF5F5F5);   // Gris très clair
  static const Color cardBackground = Colors.white;

  // Couleurs pour le texte
  static const Color textPrimary = Color(0xFF000000);  // Noir
  static const Color textSecondary = Color(0xFF757575); // Gris foncé
  static const Color textLight = Colors.white;

  // Couleurs pour les catégories
  static const Color niveauColor = primary;
  static const Color filiereColor = secondary;
  static const Color matiereColor = accent;
  static const Color sessionColor = success;

  // Couleurs pour les icônes
  static const Color pdfIconColor = Colors.red;
  static const Color iconBackground = Color(0xFFEEEEEE);  // Gris très clair

  // Couleurs d'action
  static const Color downloadColor = secondary;
  static const Color visualizeColor = primary;
  static const Color shareColor = primary;

  // Utilitaires de couleurs grises (similaires à Colors.grey[XXX])
  static Color grey(int weight) {
    switch (weight) {
      case 200: return const Color(0xFFEEEEEE);
      case 300: return const Color(0xFFE0E0E0);
      case 400: return const Color(0xFFBDBDBD);
      case 500: return const Color(0xFF9E9E9E);
      case 600: return const Color(0xFF757575);
      case 700: return const Color(0xFF616161);
      case 800: return const Color(0xFF424242);
      default: return const Color(0xFF9E9E9E); // Default is grey[500]
    }
  }

  // Couleurs d'état
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  static const Color info = Colors.blue;

  // Private constructor pour empêcher l'instanciation
  AppColors._();
}
