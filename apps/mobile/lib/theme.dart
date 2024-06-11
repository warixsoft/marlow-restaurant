import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const wine = Color(0xFF6B2D3C);
const cream = Color(0xFFFBF6EF);
const sage = Color(0xFF4A6B5C);
const ink = Color(0xFF2A211C);

ThemeData marlowTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: wine,
      secondary: sage,
      surface: cream,
      onPrimary: cream,
      onSecondary: Colors.white,
      onSurface: ink,
    ),
    scaffoldBackgroundColor: cream,
  );
  return base.copyWith(
    textTheme: GoogleFonts.karlaTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: wine, elevation: 0),
  );
}
