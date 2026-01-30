import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

/// The [AppTheme] defines light and dark themes for the app.
///
/// Theme setup for FlexColorScheme package v8.
/// Use same major flex_color_scheme package version. If you use a
/// lower minor version, some properties may not be supported.
/// In that case, remove them after copying this theme to your
/// app or upgrade the package to version 8.3.1.
///
/// Use it in a [MaterialApp] like this:
///
/// MaterialApp(
///   theme: AppTheme.light,
///   darkTheme: AppTheme.dark,
/// );
abstract final class AppTheme {
  /// Manrope/Text sm/Medium – 14px, weight 500. Use for account popup labels etc.
  static TextStyle get textSmMedium =>
      GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500);

  /// Manrope/Display xs/Semibold – 18px, weight 600. Use for small headings.
  static TextStyle get textDisplayXsSemibold =>
      GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.w600);

  /// Manrope/Display sm/Semibold – 24px, weight 600. Use for modal/dialog titles (e.g. Log Out).
  static TextStyle get textDisplaySmSemibold =>
      GoogleFonts.manrope(fontSize: 24, fontWeight: FontWeight.w600);

  /// Manrope/Text sm/Regular – 14px, weight 400. Use for dialog description body text.
  static TextStyle get textSmRegular =>
      GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w400);

  /// Manrope/Text md/Semibold – 16px, weight 600. Use for dialog buttons (Cancel, Log Out).
  static TextStyle get textMdSemibold =>
      GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.w600);

  // The FlexColorScheme defined light mode ThemeData.
  static ThemeData light =
      FlexThemeData.light(
        // User defined custom colors made with FlexSchemeColor() API.
        colors: const FlexSchemeColor(
          primary: Color(0xFF133442),
          primaryContainer: Color(0xFF5B42F1),
          secondary: Color(0xFF5B42F1),
          secondaryContainer: Color(0xFFFFDBCF),
          tertiary: Color(0xFFB5D94F),
          tertiaryContainer: Color(0xFFDCE8B4),
          appBarColor: Color(0xFFFFDBCF),
          error: Color(0xFFBA1A1A),
          errorContainer: Color(0xFFFFDAD6),
        ),
        primary: Color(0xFF133442),
        // Surface color adjustments.
        lightIsWhite: true,
        // Component theme configurations for light mode.
        subThemesData: const FlexSubThemesData(
          filledButtonRadius: 32.0,
          inputDecoratorSchemeColor: SchemeColor.onPrimary,
          inputDecoratorIsFilled: false,
          inputDecoratorBorderSchemeColor: SchemeColor.outlineVariant,
          inputDecoratorBorderType: FlexInputBorderType.outline,
          inputDecoratorUnfocusedHasBorder: true,
          inputDecoratorUnfocusedBorderIsColored: true,
          inputDecoratorRadius: 32.0,
          inputCursorSchemeColor: SchemeColor.primary,
          inputSelectionSchemeColor: SchemeColor.primary,
          inputDecoratorContentPadding: EdgeInsetsGeometry.only(left: 16.0, right: 16.0),
          alignedDropdown: true,
          tooltipRadius: 4,
          tooltipSchemeColor: SchemeColor.inverseSurface,
          tooltipOpacity: 0.9,
          snackBarElevation: 6,
          snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
          searchBarBackgroundSchemeColor: SchemeColor.onPrimary,
          searchViewBackgroundSchemeColor: SchemeColor.onPrimary,
          navigationRailUseIndicator: true,
        ),

        // ColorScheme seed generation configuration for light mode.
        keyColors: const FlexKeyColors(keepPrimary: true, useSecondary: true, useTertiary: true),
        // Direct ThemeData properties.
        visualDensity: FlexColorScheme.comfortablePlatformDensity,
        cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
      ).copyWith(
        checkboxTheme: CheckboxThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),

          side: WidgetStateBorderSide.resolveWith((states) {
            return const BorderSide(
              color: verticalDivider, // always light grey
              width: 1.5,
            );
          }),

          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white; // background stays white
            }
            return Colors.white;
          }),

          checkColor: WidgetStateProperty.all(
            tertiary700, // purple checkmark
          ),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
        ),
      );

  // The FlexColorScheme defined dark mode ThemeData.
  static ThemeData dark = FlexThemeData.dark(
    // User defined custom colors made with FlexSchemeColor() API.
    colors: const FlexSchemeColor(
      primary: Color(0xFF9FC9FF),
      primaryContainer: Color(0xFF00325B),
      primaryLightRef: Color(0xFF133442), // The color of light mode primary
      secondary: Color(0xFFFFB59D),
      secondaryContainer: Color(0xFF872100),
      secondaryLightRef: Color(0xFF5B42F1), // The color of light mode secondary
      tertiary: Color(0xFF86D2E1),
      tertiaryContainer: Color(0xFF004E59),
      tertiaryLightRef: Color(0xFFB5D94F), // The color of light mode tertiary
      appBarColor: Color(0xFFFFDBCF),
      error: Color(0xFFFFB4AB),
      errorContainer: Color(0xFF93000A),
    ),
    // Component theme configurations for dark mode.
    subThemesData: const FlexSubThemesData(
      blendOnColors: true,
      filledButtonRadius: 32.0,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 32.0,
      alignedDropdown: true,
      tooltipRadius: 4,
      tooltipSchemeColor: SchemeColor.inverseSurface,
      tooltipOpacity: 0.9,
      snackBarElevation: 6,
      snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
      searchBarBackgroundSchemeColor: SchemeColor.onPrimary,
      searchViewBackgroundSchemeColor: SchemeColor.onPrimary,
      navigationRailUseIndicator: true,
    ),
    // ColorScheme seed configuration setup for dark mode.
    keyColors: const FlexKeyColors(useSecondary: true, useTertiary: true),
    // Direct ThemeData properties.
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
  );
}
