import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'text_styles.dart';

/// Définit le thème global de l'application
class AppTheme {
  // Thème principal de l'application
  static ThemeData get theme {
    return ThemeData(
      // Couleurs de base
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: Colors.white,
        error: AppColors.error,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        elevation: 0,
        titleTextStyle: TextStyles.appBarTitle,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // Cards
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: AppColors.cardBackground,
      ),

      // Boutons élevés
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      // Boutons outlined
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          side: const BorderSide(color: AppColors.primary),
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      // Boutons texte
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.primary),
      ),

      // Indicateur de progression
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.grey(400)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        fillColor: Colors.white,
        filled: true,
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: AppColors.grey(300),
        thickness: 1,
        space: 30,
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.grey(800),
        contentTextStyle: TextStyles.systemMessage,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),

      // Bottom Sheet
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
    );
  }

  // Thème pour la recherche
  static ThemeData get searchTheme {
    return ThemeData(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyles.searchHint,
      ),
      textTheme: const TextTheme(titleLarge: TextStyles.searchText),
    );
  }

  // Styles spécifiques pour les widgets de navigation
  static BoxDecoration breadcrumbDecoration = const BoxDecoration(
    color: AppColors.primaryLight,
  );

  static BoxDecoration iconContainerDecoration(Color color) {
    return BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle);
  }

  // Styles pour les modals
  static BoxDecoration modalHandleDecoration = BoxDecoration(
    color: AppColors.grey(300),
    borderRadius: BorderRadius.circular(10),
  );

  // Styles pour les aperçus de documents
  static BoxDecoration documentPreviewDecoration = BoxDecoration(
    color: AppColors.grey(200),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: AppColors.grey(300)),
  );

  // Styles pour les aperçus de contenu
  static BoxDecoration contentPreviewDecoration = BoxDecoration(
    color: AppColors.grey(200),
    borderRadius: BorderRadius.circular(10),
  );

  // Private constructor pour empêcher l'instanciation
  AppTheme._();
}
