import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html_unescape/html_unescape.dart';

class AppConstants {
  static final HtmlUnescape unescape = HtmlUnescape();

  static final themeData = ThemeData(
    useMaterial3: false,
    primaryColor: Color(0xFF28284E),
    scaffoldBackgroundColor: Color(0xFF1F1F41),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF1F1F41),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.poppins(
          fontSize: 93, fontWeight: FontWeight.w300, letterSpacing: -1.5),
      displayMedium: GoogleFonts.poppins(
          fontSize: 58, fontWeight: FontWeight.w300, letterSpacing: -0.5),
      displaySmall: GoogleFonts.poppins(fontSize: 46, fontWeight: FontWeight.w400),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 33,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
      ),
      headlineSmall: GoogleFonts.poppins(fontSize: 23, fontWeight: FontWeight.w400),
      titleLarge: GoogleFonts.poppins(
          fontSize: 19, fontWeight: FontWeight.w500, letterSpacing: 0.15),
      titleMedium: GoogleFonts.poppins(
          fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: 0.15),
      titleSmall: GoogleFonts.poppins(
          fontSize: 13, fontWeight: FontWeight.w500, letterSpacing: 0.1),
      bodyLarge: GoogleFonts.roboto(
          fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5),
      bodyMedium: GoogleFonts.roboto(
          fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25),
      labelLarge: GoogleFonts.roboto(
          fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1.25),
      bodySmall: GoogleFonts.roboto(
          fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4),
      labelSmall: GoogleFonts.roboto(
          fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 1.5),
    ), colorScheme: const ColorScheme.dark(
      primary: Color(0xFF28284E),
      secondary: Colors.pinkAccent,
    ),
  );
}
