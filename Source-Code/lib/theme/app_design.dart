import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const primary = Color(0xFF365A78);
  static const primaryStrong = Color(0xFF244963);
  static const primaryContainer = Color(0xFFE8F0F7);
  static const onPrimaryContainer = Color(0xFF17384F);

  static const secondary = Color(0xFF6D6258);
  static const secondaryContainer = Color(0xFFF2EEE8);
  static const onSecondaryContainer = Color(0xFF493F35);

  static const surface = Color(0xFFF8F9FB);
  static const surfaceRaised = Color(0xFFFFFFFF);
  static const surfaceContainer = Color(0xFFF1F3F5);
  static const onSurface = Color(0xFF1C252B);
  static const onSurfaceVariant = Color(0xFF606A70);
  static const outline = Color(0xFFD7DEE2);
  static const outlineStrong = Color(0xFFBBC7CE);

  static const success = Color(0xFF3D7058);
  static const successContainer = Color(0xFFE4EFE8);
  static const onSuccessContainer = Color(0xFF294936);

  static const darkPrimary = Color(0xFFAFC7DB);
  static const darkPrimaryContainer = Color(0xFF3C5A70);
  static const darkOnPrimaryContainer = Color(0xFFF2F7FA);
  static const darkSurface = Color(0xFF11181C);
  static const darkSurfaceRaised = Color(0xFF172126);
  static const darkSurfaceContainer = Color(0xFF1D282D);
  static const darkOnSurface = Color(0xFFE7ECEF);
  static const darkOnSurfaceVariant = Color(0xFFBBC5CA);
  static const darkOutline = Color(0xFF39474D);
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;
}

abstract final class AppTypography {
  static const TextTheme textTheme = TextTheme(
    displaySmall: TextStyle(
      fontSize: 36,
      height: 1.12,
      fontWeight: FontWeight.w700,
      letterSpacing: -1,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      height: 1.2,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      height: 1.25,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.2,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      height: 1.35,
      fontWeight: FontWeight.w700,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.35,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 1.5,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.45,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      height: 1.4,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
  );
}
