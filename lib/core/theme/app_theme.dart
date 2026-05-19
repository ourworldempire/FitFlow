import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';

class AppTheme {
  AppTheme._();

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return TextTheme(
      displayLarge: GoogleFonts.getFont(AppFonts.heading,
          fontSize: 40, fontWeight: FontWeight.w800, color: primary),
      displayMedium: GoogleFonts.getFont(AppFonts.heading,
          fontSize: 32, fontWeight: FontWeight.w700, color: primary),
      displaySmall: GoogleFonts.getFont(AppFonts.heading,
          fontSize: 26, fontWeight: FontWeight.w700, color: primary),
      headlineMedium: GoogleFonts.getFont(AppFonts.heading,
          fontSize: 22, fontWeight: FontWeight.w700, color: primary),
      headlineSmall: GoogleFonts.getFont(AppFonts.heading,
          fontSize: 18, fontWeight: FontWeight.w700, color: primary),
      titleLarge: GoogleFonts.getFont(AppFonts.body,
          fontSize: 16, fontWeight: FontWeight.w500, color: primary),
      bodyLarge: GoogleFonts.getFont(AppFonts.body,
          fontSize: 16, fontWeight: FontWeight.w400, color: primary),
      bodyMedium: GoogleFonts.getFont(AppFonts.body,
          fontSize: 14, fontWeight: FontWeight.w400, color: secondary),
      bodySmall: GoogleFonts.getFont(AppFonts.body,
          fontSize: 12, fontWeight: FontWeight.w300, color: secondary),
      labelLarge: GoogleFonts.getFont(AppFonts.body,
          fontSize: 14, fontWeight: FontWeight.w500, color: primary),
    );
  }

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.bgPrimary,
          error: AppColors.coral,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.bgPrimary,
        textTheme: _buildTextTheme(
            AppColors.textPrimary, AppColors.textSecondary),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.bgPrimary,
          elevation: 0,
          titleTextStyle: GoogleFonts.getFont(AppFonts.heading,
              fontSize: 18, fontWeight: FontWeight.w700,
              color: AppColors.textPrimary),
          iconTheme: const IconThemeData(color: AppColors.textPrimary),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: GoogleFonts.getFont(AppFonts.body,
                fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppColors.primary, width: 2)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.bgDark,
          error: AppColors.coral,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: AppColors.bgDark,
        textTheme: _buildTextTheme(
            AppColors.textDark, AppColors.textDarkSecondary),
        cardTheme: CardThemeData(
          color: AppColors.cardDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.bgDark,
          elevation: 0,
          titleTextStyle: GoogleFonts.getFont(AppFonts.heading,
              fontSize: 18, fontWeight: FontWeight.w700,
              color: AppColors.textDark),
          iconTheme: const IconThemeData(color: AppColors.textDark),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: GoogleFonts.getFont(AppFonts.body,
                fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surfaceDark,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppColors.primary, width: 2)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );
}
