import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const MaterialColor primarySwatch =
      MaterialColor(_primarySwatchPrimaryValue, <int, Color>{
        50: Color(0xFFE8EEFB),
        100: Color(0xFFCAD7E7),
        200: Color(0xFFADBBCF),
        300: Color(0xFF8FA0B8),
        400: Color(0xFF788CA6),
        500: Color(_primarySwatchPrimaryValue),
        600: Color(0xFF536A84),
        700: Color(0xFF43566D),
        800: Color(0xFF344457),
        900: Color(0xFF222F3F),
      });

  static const int _primarySwatchPrimaryValue = 0xFF617895;

  static const MaterialColor secondarySwatch =
      MaterialColor(_secondarySwatchPrimaryValue, <int, Color>{
        50: Color(0xFFE4E7EE),
        100: Color(0xFFBBC2D6),
        200: Color(0xFF909BB9),
        300: Color(0xFF67759E),
        400: Color(0xFF485A8C),
        500: Color(_secondarySwatchPrimaryValue),
        600: Color(0xFF213973),
        700: Color(0xFF183068),
        800: Color(0xFF11275C),
        900: Color(0xFF061845),
      });
  static const int _secondarySwatchPrimaryValue = 0xFF273F7B;

  static final ColorScheme _lightScheme = ColorScheme.fromSwatch(
    brightness: Brightness.light,
    primarySwatch: primarySwatch,
    backgroundColor: AppColors.background,
  ).copyWith(
    primary: primarySwatch[900],
    secondary: primarySwatch[500],
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: Colors.black87,
    error: Colors.red.shade700,
    onError: Colors.white,
  );

  static final TextTheme _textTheme = GoogleFonts.leagueSpartanTextTheme()
      .copyWith(
        headlineLarge: GoogleFonts.leagueSpartan(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: _lightScheme.onPrimary,
        ),
        titleLarge: GoogleFonts.leagueSpartan(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: _lightScheme.onSurface,
        ),
        labelLarge: GoogleFonts.leagueSpartan(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: _lightScheme.onPrimary,
        ),
        bodyMedium: GoogleFonts.leagueSpartan(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: _lightScheme.onSurface,
        ),
      );

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: _lightScheme,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: GoogleFonts.leagueSpartan().fontFamily,

    appBarTheme: AppBarTheme(
      backgroundColor: AppTheme.primarySwatch[900],
      elevation: 0,
      centerTitle: true,
      foregroundColor: Colors.white,
      toolbarHeight: 56,
    ),

    iconTheme: IconThemeData(color: _lightScheme.onPrimary),

    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      shadowColor: AppColors.cardShadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: EdgeInsets.zero,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primarySwatch[100]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primarySwatch),
      ),
      hintStyle: TextStyle(color: Colors.grey.shade600),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primarySwatch[700],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),

    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      tileColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      horizontalTitleGap: 12,
    ),

    shadowColor: AppColors.cardShadow,

    textTheme: _textTheme,
  );

  static final ColorScheme _darkScheme = ColorScheme.fromSwatch(
    brightness: Brightness.dark,
    primarySwatch: primarySwatch,
    backgroundColor: const Color(0xFF121212),
  ).copyWith(
    primary: primarySwatch[400],
    secondary: primarySwatch[200],
    onPrimary: Colors.black,
    onSecondary: Colors.black,
    surface: const Color(0xFF1E1E1E),
    onSurface: Colors.white.withValues(alpha: .87),
    error: Colors.red.shade400,
    onError: Colors.black,
  );

  static final TextTheme _darkTextTheme = GoogleFonts.leagueSpartanTextTheme()
      .copyWith(
        headlineLarge: GoogleFonts.leagueSpartan(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: _darkScheme.onPrimary,
        ),
        titleLarge: GoogleFonts.leagueSpartan(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: _darkScheme.onSurface,
        ),
        labelLarge: GoogleFonts.leagueSpartan(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: _darkScheme.onPrimary,
        ),
        bodyMedium: GoogleFonts.leagueSpartan(
          fontSize: 14,
          color: _darkScheme.onSurface,
        ),
      );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: _darkScheme,
    scaffoldBackgroundColor: _darkScheme.onPrimary,
    fontFamily: GoogleFonts.leagueSpartan().fontFamily,

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: Colors.white,
    ),

    iconTheme: IconThemeData(color: _darkScheme.onSurface),

    cardTheme: CardThemeData(
      color: _darkScheme.surface,
      elevation: 2,
      shadowColor: Colors.black45,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: EdgeInsets.zero,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2A2A2A),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primarySwatch[400]!),
      ),
      hintStyle: TextStyle(color: Colors.white60),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primarySwatch[400],
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),

    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      tileColor: _darkScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      horizontalTitleGap: 12,
    ),

    shadowColor: Colors.black45,
    textTheme: _darkTextTheme,
  );
}

class AppColors {
  AppColors._();

  static const background = Color(0xFFF5F7FA);
  static const Color cardShadow = Colors.black12;
  static const blur = Color(0xFFe1ecff);
  static var splash = const Color(0xFF063455);
  static var redColor = const Color.fromARGB(255, 175, 12, 0);
  static var green = Colors.green.shade800;
  static const white = Colors.white;
  static const darkColor = Color.fromRGBO(35, 52, 95, 1);
  static const darkColorLight = Color.fromRGBO(57, 77, 127, 1);
  static const darkIconColor = Color.fromRGBO(72, 113, 196, 1);
  static const greyBlue = Color(0xFF677A8A);
  static const grey = Color(0xFFCDCDCD);
  static const blackGrey = Color(0xFF323738);
}

class AppTextStyle {
  AppTextStyle._();

  static bool get _isEnglish => Get.locale == const Locale('en', 'US');

  static String get _regularFontFamily =>
      _isEnglish ? 'SourceSansPro-Regular' : 'Battambang';

  static String get _boldFontFamily =>
      _isEnglish ? 'SourceSansPro-Bold' : 'Battambang-Bold';

  static TextStyle battamBong({
    required double fontSize,
    Color? color,
    bool bold = false,
  }) {
    return TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: fontSize,
      fontFamily: bold ? 'Battambang-Bold' : 'Battambang',
      color: color ?? AppColors.white,
    );
  }

  static TextStyle regular({
    required double fontSize,
    Color? color,
    double? height,
    bool? underline,
    String? fontFamily,
    FontStyle? fontStyle,
  }) {
    return TextStyle(
      fontWeight: FontWeight.normal,
      height: height,
      fontFamily: fontFamily ?? _regularFontFamily,
      fontStyle: fontStyle ?? FontStyle.normal,
      decoration:
          underline == true ? TextDecoration.underline : TextDecoration.none,
      fontSize: fontSize,
      color: color ?? Colors.black,
    );
  }

  static TextStyle medium({
    required double fontSize,
    Color? color,
  }) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: fontSize,
      color: color ?? AppColors.white,
    );
  }

  static TextStyle bold({
    required double fontSize,
    Color? color,
    double? height,
    String? fontFamily,
  }) {
    return TextStyle(
      height: height,
      fontFamily: fontFamily ?? _boldFontFamily,
      fontWeight: FontWeight.bold,
      fontSize: fontSize,
      color: color ?? AppColors.white,
    );
  }

  // Convenience aliases for call sites that use the old named methods.
  static TextStyle battamBong14({Color? color}) =>
      battamBong(fontSize: 14, color: color);
  static TextStyle battamBong15({Color? color}) =>
      battamBong(fontSize: 15, color: color);
  static TextStyle battamBong16({Color? color}) =>
      battamBong(fontSize: 16, color: color);
  static TextStyle battamBong18({Color? color}) =>
      battamBong(fontSize: 18, color: color);
  static TextStyle battamBong20({Color? color}) =>
      battamBong(fontSize: 20, color: color);
  static TextStyle battamBongBold16({Color? color}) =>
      battamBong(fontSize: 16, bold: true, color: color);
  static TextStyle battamBongBold18({Color? color}) =>
      battamBong(fontSize: 18, bold: true, color: color);
  static TextStyle battamBongBold20({Color? color}) =>
      battamBong(fontSize: 20, bold: true, color: color);

  static TextStyle regular10({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: 10, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular11({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: 11, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular12({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: _isEnglish ? 14 : 12, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular13({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: _isEnglish ? 15 : 13, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular14({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: 14, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular14s({
    double? height, Color? color, bool? underline, String? fontFamily,
  }) => regular(fontSize: 14, height: height, color: color, underline: underline, fontFamily: 'SourceSansPro-Regular');

  static TextStyle regular15({
    Color? color, double? height, bool? underline, String? fontFamily,
  }) => regular(fontSize: 15, height: height, color: color, underline: underline, fontFamily: fontFamily);

  static TextStyle regular16({
    Color? color, double? height, String? fontFamily, bool? underline, FontStyle? fontStyle,
  }) => regular(fontSize: 16, height: height, color: color, underline: underline, fontFamily: fontFamily, fontStyle: fontStyle);

  static TextStyle regular16NoKhmer({
    Color? color, double? height, String? fontFamily,
  }) => regular(fontSize: 16, height: height, color: color, fontFamily: 'SourceSansPro-Regular');

  static TextStyle regular17({
    Color? color, double? height, String? fontFamily, bool? underline, FontStyle? fontStyle,
  }) => regular(fontSize: 17, height: height, color: color, underline: underline, fontFamily: fontFamily, fontStyle: fontStyle);

  static TextStyle regular18({
    Color? color, double? height, String? fontFamily,
  }) => regular(fontSize: 18, height: height, color: color, fontFamily: fontFamily);

  static TextStyle regular19({
    Color? color, double? height, String? fontFamily,
  }) => regular(fontSize: _isEnglish ? 18 : 16, height: height, color: color, fontFamily: fontFamily);

  static TextStyle regular20({
    Color? color, double? height, String? fontFamily,
  }) => regular(fontSize: 20, height: height, color: color, fontFamily: fontFamily);

  static TextStyle regular22({Color? color}) =>
      TextStyle(fontWeight: FontWeight.normal, fontSize: 22, color: color ?? AppColors.white);

  static TextStyle regular24({Color? color, double? height}) =>
      TextStyle(fontWeight: FontWeight.normal, fontSize: 24, color: color ?? AppColors.white, height: height);

  static TextStyle regular28({Color? color}) =>
      TextStyle(fontWeight: FontWeight.normal, fontSize: 28, color: color ?? AppColors.white);

  static TextStyle medium14({Color? color}) => medium(fontSize: 14, color: color);
  static TextStyle medium16({Color? color}) => medium(fontSize: 16, color: color);
  static TextStyle medium18({Color? color}) => medium(fontSize: 18, color: color);
  static TextStyle medium28({Color? color}) => medium(fontSize: 28, color: color);

  static TextStyle bold5({Color? color}) =>
      bold(fontSize: 5, color: color, fontFamily: 'SourceSansPro-Bold');
  static TextStyle bold10({Color? color}) =>
      bold(fontSize: 10, color: color, fontFamily: 'SourceSansPro-Bold');
  static TextStyle bold12({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: 12, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold13({Color? color}) =>
      bold(fontSize: 13, color: color, fontFamily: 'SourceSansPro-Bold');
  static TextStyle bold14({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 14 : 13, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold14NoKh({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: 14, color: color, height: height, fontFamily: fontFamily ?? 'SourceSansPro-Bold');
  static TextStyle bold15({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 15 : 14, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold16({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 16 : 14, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold17({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 17 : 15, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold18({Color? color, double? height, String? fontFamily}) =>
      bold(fontSize: 18, color: color, height: height, fontFamily: fontFamily);
  static TextStyle bold19({Color? color, double? height}) =>
      bold(fontSize: 19, color: color, height: height, fontFamily: 'SourceSansPro-Bold');
  static TextStyle bold20({Color? color, String? fontFamily}) =>
      bold(fontSize: 20, color: color, fontFamily: fontFamily);
  static TextStyle bold22({Color? color, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 22 : 19, color: color, fontFamily: fontFamily);
  static TextStyle bold24({Color? color, String? fontFamily}) =>
      bold(fontSize: 24, color: color, fontFamily: fontFamily ?? 'SourceSansPro-Bold');
  static TextStyle bold25({Color? color, String? fontFamily}) =>
      bold(fontSize: 25, color: color ?? Colors.black, fontFamily: fontFamily);
  static TextStyle bold26({Color? color, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 26 : 20, color: color ?? Colors.black, fontFamily: fontFamily);
  static TextStyle bold28({Color? color, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 28 : 22, color: color ?? Colors.black, fontFamily: fontFamily);
  static TextStyle bold35({Color? color, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 35 : 25, color: color ?? Colors.black, fontFamily: fontFamily);
  static TextStyle bold40({Color? color, String? fontFamily}) =>
      bold(fontSize: _isEnglish ? 40 : 30, color: color ?? Colors.black, fontFamily: fontFamily);
  static TextStyle bold50({Color? color, String? fontFamily}) =>
      bold(fontSize: 50, color: color, fontFamily: fontFamily ?? 'SourceSansPro-Bold');
}
