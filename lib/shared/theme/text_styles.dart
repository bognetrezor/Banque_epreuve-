import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Définit les styles de texte réutilisables dans l'application
class TextStyles {
  // Styles pour les titres
  static const TextStyle title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle appBarTitle = TextStyle(
    color: AppColors.textLight,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  // Styles pour le contenu
  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static TextStyle bodySecondary = TextStyle(
    fontSize: 14,
    color: AppColors.grey(600),
  );

  static TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.grey(600),
  );

  // Styles pour la navigation
  static const TextStyle breadcrumb = TextStyle(
    color: AppColors.primary,
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );

  // Styles pour les cartes
  static const TextStyle cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static TextStyle cardCaption = TextStyle(
    fontSize: 12,
    color: AppColors.grey(600),
  );

  // Styles pour les détails d'épreuves
  static TextStyle epreuveDetailTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle epreuveDetailType = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static TextStyle epreuveDetailSession = TextStyle(
    fontSize: 14,
    color: AppColors.grey(700),
  );

  static TextStyle epreuveDetailStats = TextStyle(
    fontSize: 12,
    color: AppColors.grey(600),
  );

  static TextStyle epreuveDetailSectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.grey(800),
  );

  // Styles pour les boutons
  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // Styles pour la recherche
  static const TextStyle searchHint = TextStyle(
    color: Colors.white70,
  );

  static const TextStyle searchText = TextStyle(
    color: Colors.white,
    fontSize: 16,
  );

  // Styles pour messages vides ou d'erreur
  static TextStyle emptyStateTitle = TextStyle(
    fontSize: 16,
    color: AppColors.grey(600),
    fontWeight: FontWeight.w500,
  );

  // Style pour les messages système (SnackBar, etc.)
  static const TextStyle systemMessage = TextStyle(
    fontSize: 14,
    color: Colors.white,
  );

  // Private constructor pour empêcher l'instanciation
  TextStyles._();
}
