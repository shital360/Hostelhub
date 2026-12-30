import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const primaryGreen = Color(0xFF13703E);
const lightGreen = Color(0xFFE8F4EC);
const background = Color(0xFFF4FAF6);
const textColor = Color(0xFF1F1F1F);
const errorRed = Color(0xFFD32F2F);

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryGreen,
    primary: primaryGreen,
    secondaryContainer: lightGreen,
    surface: Colors.white,
    onSurface: textColor,
    error: errorRed,
  ),
  scaffoldBackgroundColor: background,
  textTheme: GoogleFonts.poppinsTextTheme().apply(
    bodyColor: textColor,
    displayColor: textColor,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: primaryGreen,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
);