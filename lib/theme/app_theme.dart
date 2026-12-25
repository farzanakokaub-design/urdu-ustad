import 'package:material_ui/material_ui.dart';

/// Vibrant, joyful, Pakistani-storybook-inspired palette for Urdu Ustad.
class AppColors {
  static const Color canvas = Color(0xFFFFFBF2);
  static const Color card = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1E293B);
  static const Color mutedInk = Color(0xFF475569);
  static const Color softBorder = Color(0xFFE7DFCF);

  // Core brand colors
  static const Color emerald = Color(0xFF0F766E);
  static const Color emeraldDark = Color(0xFF115E59);
  static const Color emeraldLight = Color(0xFFCCFBF1);
  static const Color saffron = Color(0xFFF59E0B);
  static const Color saffronLight = Color(0xFFFEF3C7);
  static const Color coral = Color(0xFFE11D48);
  static const Color coralLight = Color(0xFFFFE4E6);
  static const Color sky = Color(0xFF0284C7);
  static const Color skyLight = Color(0xFFE0F2FE);
  static const Color plum = Color(0xFF7C3AED);
  static const Color plumLight = Color(0xFFEDE9FE);
  static const Color mango = Color(0xFFEA580C);
  static const Color mangoLight = Color(0xFFFFEDD5);
  static const Color berry = Color(0xFFDB2777);
  static const Color berryLight = Color(0xFFFCE7F3);
  static const Color leaf = Color(0xFF16A34A);
  static const Color leafLight = Color(0xFFDCFCE7);
  static const Color indigo = Color(0xFF4338CA);
  static const Color indigoLight = Color(0xFFE0E7FF);
}

enum UrduFontChoice {
  mehr(
    family: 'MehrNastaliq',
    urduName: 'مہر نستعلیق (نوری انداز)',
    subtitle: 'لاہوری خطِ نستعلیق — ہلکا، تیز اور خوبصورت',
    licenseTag: 'CC BY-SA 4.0',
  ),
  noto(
    family: 'NotoNastaliqUrdu',
    urduName: 'نوٹو نستعلیق اردو',
    subtitle: 'گوگل فانٹس کا معیاری نستعلیق (Regular & Bold)',
    licenseTag: 'SIL OFL 1.1',
  );

  final String family;
  final String urduName;
  final String subtitle;
  final String licenseTag;

  const UrduFontChoice({
    required this.family,
    required this.urduName,
    required this.subtitle,
    required this.licenseTag,
  });
}

ThemeData buildUrduTheme(UrduFontChoice fontChoice, double textScale) {
  final fontFamily = fontChoice.family;
  // Nastaliq script needs generous line height to avoid diagonal ascender/descender clipping.
  const double baseHeight = 1.95;

  final baseTextTheme = TextTheme(
    displaySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 28 * textScale,
      height: 2.0,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 23 * textScale,
      height: 1.95,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20 * textScale,
      height: baseHeight,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 17 * textScale,
      height: baseHeight,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16.5 * textScale,
      height: 2.05,
      color: AppColors.ink,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.5 * textScale,
      height: baseHeight,
      color: AppColors.mutedInk,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 15.5 * textScale,
      height: 1.75,
      fontWeight: FontWeight.w700,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: AppColors.canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.emerald,
      primary: AppColors.emerald,
      secondary: AppColors.saffron,
      surface: AppColors.card,
      error: AppColors.coral,
    ),
    textTheme: baseTextTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.canvas,
      foregroundColor: AppColors.ink,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: fontFamily,
        fontSize: 20 * textScale,
        height: 1.85,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.softBorder, width: 1.2),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 16 * textScale,
          height: 1.7,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
