import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GlobalStyles {
  static const primaryColorOne = Color(0xFFDF2C62);
  static const lightPrimaryColor = Color(0xFFFFF0F0);
  static const primaryColorTwo = Color(0xE77817FF);
  static const lightGreyColor = Color(0xFFABABAB);
  static const primaryLightGreyColor = Color(0xFFECEAF1);
  static const primaryLinearGradientColor = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFE77817),
        Color(0xFFDD137B),
      ]);
  static TextStyle h1 = GoogleFonts.merriweather(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h25 = GoogleFonts.merriweather(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h16 = GoogleFonts.merriweather(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h3 = GoogleFonts.merriweather(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h4 = GoogleFonts.merriweather(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  static TextStyle pSize20 = GoogleFonts.manrope(
    fontSize: 20,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize18 = GoogleFonts.manrope(
    fontSize: 18,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize16 = GoogleFonts.manrope(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle pSize14 = GoogleFonts.manrope(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize12 = GoogleFonts.manrope(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize10 = GoogleFonts.manrope(
    fontSize: 10,
    fontWeight: FontWeight.normal,
  );
}
