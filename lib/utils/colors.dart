import 'package:flutter/material.dart';

class AppColors {
  // Core Colors
  static const Color primary = Color(0xFF4A0404); // Deep red background
  static const Color secondary = Color(0xFFD4AF37); // Gold accent
  static const Color white = Color(0xFFFFFFFF); // White
  static const Color greyDark = Color(0xFF222222); // Dark grey
  static const Color greyLight = Color(0xFF888888); // Light grey

  // Accent Colors
  static const Color aqua = Color(0xFF7A1E1E); // Mid red
  static const Color pink = Color(0xFFB8860B); // Dark gold/amber
  static const Color mint = Color(0xFF8B0000); // Darker red

  // Gradient (main app red gradient)
  static const Gradient gradient = LinearGradient(
    colors: [
      Color(0xFF4A0404),
      Color(0xFF7A1E1E),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // UI Specific
  static const Color cardBackground =
      Color(0x26FFFFFF); // white with opacity over red bg
  static const Color success = Color(0xFF4CAF50); // Green for success
  static const Color warning = Color(0xFFFFC107); // Amber for warning
  static const Color error = Color(0xFFF44336); // Red for error
}
