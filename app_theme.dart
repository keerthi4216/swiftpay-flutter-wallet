import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF4A3AFF);
  static const Color secondary = Color(0xFF00C896);
  static const Color bg = Color(0xFFF4F6FB);
  static const Color cardDark = Color(0xFF1E1B4B);

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: bg,
      );
}