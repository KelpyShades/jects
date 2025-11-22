import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';

//  colors

abstract class AppColors {
  static const Color white = Color(0xFFF8F8F8);
  static const Color offWhite = Color(0xFFE8E8E8);
  static const Color grey = Color(0xFF898989);
  static const Color success = Color(0xFF008F11);
  static const Color black = Color(0xFF050505);
  static const Color red = Color(0xFFff2d2d);
}

final themeProvider = StateProvider<ThemeData>((ref) {
  return ThemeData(
    fontFamily: GoogleFonts.poppins().fontFamily,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.black,
      secondary: AppColors.offWhite,
      tertiary: AppColors.grey,
      error: AppColors.red,
      surface: AppColors.white,
      onSurface: AppColors.black,
    ),
    scaffoldBackgroundColor: AppColors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      toolbarHeight: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.dark,
        statusBarColor: AppColors.white,
      ),
    ),
  );
});
