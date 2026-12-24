// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'lifelens_colors.dart';

/// Builds the exact LifeLens Material 3 light theme and typography.
ThemeData buildLifeLensTheme({bool useDevanagari = false}) {
  final fontFamily = useDevanagari
      ? 'NotoSansDevanagari'
      : 'AtkinsonHyperlegible';

  const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: LifeLensColors.royalNavy,
    onPrimary: LifeLensColors.pureWhite,
    primaryContainer: LifeLensColors.royalNavyContainer,
    onPrimaryContainer: LifeLensColors.royalNavyDark,
    secondary: LifeLensColors.deepTeal,
    onSecondary: LifeLensColors.pureWhite,
    secondaryContainer: LifeLensColors.deepTealContainer,
    onSecondaryContainer: LifeLensColors.deepTealDark,
    tertiary: LifeLensColors.indigoAccent,
    onTertiary: LifeLensColors.pureWhite,
    tertiaryContainer: LifeLensColors.indigoContainer,
    onTertiaryContainer: LifeLensColors.indigoDark,
    error: LifeLensColors.crimsonAlert,
    onError: LifeLensColors.pureWhite,
    errorContainer: LifeLensColors.crimsonAlertContainer,
    onErrorContainer: LifeLensColors.crimsonAlertDark,
    surface: LifeLensColors.pureWhite,
    onSurface: LifeLensColors.charcoalInk,
    surfaceContainerLowest: LifeLensColors.pureWhite,
    surfaceContainerLow: LifeLensColors.cleanLightBg,
    surfaceContainer: LifeLensColors.softSurface,
    surfaceContainerHigh: LifeLensColors.softSurface,
    surfaceContainerHighest: LifeLensColors.slateBadgeContainer,
    onSurfaceVariant: LifeLensColors.slateInk,
    outline: LifeLensColors.crispOutline,
    outlineVariant: LifeLensColors.subtleBorder,
    shadow: LifeLensColors.charcoalInk,
    scrim: LifeLensColors.charcoalInk,
    inverseSurface: LifeLensColors.charcoalInk,
    onInverseSurface: LifeLensColors.pureWhite,
    inversePrimary: LifeLensColors.royalNavyContainer,
  );

  final textTheme = TextTheme(
    displaySmall: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 32,
      height: 40 / 32,
      letterSpacing: 0,
      color: LifeLensColors.charcoalInk,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 26,
      height: 34 / 26,
      letterSpacing: 0,
      color: LifeLensColors.charcoalInk,
    ),
    headlineSmall: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 22,
      height: 30 / 22,
      letterSpacing: 0,
      color: LifeLensColors.charcoalInk,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 20,
      height: 28 / 20,
      letterSpacing: 0.1,
      color: LifeLensColors.charcoalInk,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 18,
      height: 25 / 18,
      letterSpacing: 0.15,
      color: LifeLensColors.charcoalInk,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: 18,
      height: 27 / 18,
      letterSpacing: 0.2,
      color: LifeLensColors.charcoalInk,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      height: 24 / 16,
      letterSpacing: 0.2,
      color: LifeLensColors.charcoalInk,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 17,
      height: 22 / 17,
      letterSpacing: 0.25,
    ),
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 14,
      height: 20 / 14,
      letterSpacing: 0.3,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: LifeLensColors.cleanLightBg,
    fontFamily: fontFamily,
    textTheme: textTheme,
    cardTheme: CardThemeData(
      color: LifeLensColors.pureWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: LifeLensColors.pureWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(26),
      ),
    ),
  );
}
