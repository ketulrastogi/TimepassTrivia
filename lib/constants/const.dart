import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html_unescape/html_unescape.dart';

class AppConstants {
  static final HtmlUnescape unescape = HtmlUnescape();

  static final themeData = ThemeData(
    useMaterial3: false,
    primaryColor: Color(0xFF28284E),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFF28284E),
      primary: Color(0xFF28284E),
      secondary: Colors.pinkAccent,
      brightness: Brightness.dark,
    ),
    // accentColor: Colors.pinkAccent,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xFF1F1F41),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF1F1F41),
    ),
    // textTheme: TextTheme(
    //   headline1: GoogleFonts.poppins(
    //       fontSize: 93, fontWeight: FontWeight.w300, letterSpacing: -1.5),
    //   headline2: GoogleFonts.poppins(
    //       fontSize: 58, fontWeight: FontWeight.w300, letterSpacing: -0.5),
    //   headline3: GoogleFonts.poppins(fontSize: 46, fontWeight: FontWeight.w400),
    //   displayMedium: GoogleFonts.poppins(
    //     fontSize: 33,
    //     fontWeight: FontWeight.w400,
    //     letterSpacing: 0.25,
    //   ),
    //   titleLarge: GoogleFonts.poppins(fontSize: 23, fontWeight: FontWeight.w400),
    //   titleMedium: GoogleFonts.poppins(
    //       fontSize: 19, fontWeight: FontWeight.w500, letterSpacing: 0.15),
    //   bodyLarge: GoogleFonts.poppins(
    //       fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: 0.15),
    //   subtitle2: GoogleFonts.poppins(
    //       fontSize: 13, fontWeight: FontWeight.w500, letterSpacing: 0.1),
    //   bodyText1: GoogleFonts.roboto(
    //       fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5),
    //   bodyText2: GoogleFonts.roboto(
    //       fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25),
    //   button: GoogleFonts.roboto(
    //       fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1.25),
    //   caption: GoogleFonts.roboto(
    //       fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4),
    //   overline: GoogleFonts.roboto(
    //       fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 1.5),
    // ),
  );
}
