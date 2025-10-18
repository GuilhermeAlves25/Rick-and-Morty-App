import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.cyan,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
    textTheme: GoogleFonts.montserratTextTheme(),
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.cyan,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    textTheme:
    GoogleFonts.montserratTextTheme(ThemeData(brightness: Brightness.dark).textTheme),
  );
}