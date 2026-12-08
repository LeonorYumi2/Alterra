import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Paleta editorial Andean Sage para Alterra.
abstract final class AlterraColors {
  static const Color eucalyptus = Color(0xFF45685B);
  static const Color eucalyptusBorder = Color(0xFF38584C);
  static const Color botanical = Color(0xFF304E42);
  static const Color clay = Color(0xFFB57554);
  static const Color clayText = Color(0xFF8E5336);
  static const Color mist = Color(0xFFDDE7DF);
  static const Color limestone = Color(0xFFF6F2E9);
  static const Color surface = Color(0xFFFFFDF9);

  static const Color sandGold = Color(0xFFF0C674);

  static const Color favoriteStar = Color(0xFFD97706);
  static const Color favoriteFill = Color(0xFFFEF3D6);
  static const Color favoriteBorder = Color(0xFFE8BA5A);

  static const Color inkPrimary = Color(0xFF232F2A);
  static const Color inkSecondary = Color(0xFF4B5951);
  static const Color borderSubtle = Color(0xFFE2DBD0);
  static const Color shadowSubtle = Color(0x10304E42);
}

/// Configuración de tema y barras del sistema para Alterra.
abstract final class AlterraTheme {
  static const SystemUiOverlayStyle systemOverlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  );

  static ThemeData build() {
    const colorScheme = ColorScheme.light(
      primary: AlterraColors.botanical,
      onPrimary: AlterraColors.limestone,
      secondary: AlterraColors.clay,
      onSecondary: AlterraColors.surface,
      surface: AlterraColors.surface,
      onSurface: AlterraColors.inkPrimary,
      outline: AlterraColors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      primaryColor: AlterraColors.botanical,
      scaffoldBackgroundColor: AlterraColors.limestone,
      appBarTheme: const AppBarTheme(
        backgroundColor: AlterraColors.eucalyptus,
        foregroundColor: AlterraColors.limestone,
        systemOverlayStyle: systemOverlayStyle,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontFamily: 'serif',
          fontWeight: FontWeight.w700,
          color: AlterraColors.botanical,
          letterSpacing: -0.35,
        ),
        titleLarge: TextStyle(
          fontFamily: 'serif',
          fontWeight: FontWeight.w700,
          color: AlterraColors.botanical,
          letterSpacing: -0.25,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 1.7,
          color: AlterraColors.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: AlterraColors.inkSecondary,
        ),
      ),
    );
  }
}
