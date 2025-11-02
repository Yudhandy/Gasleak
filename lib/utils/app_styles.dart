// lib/utils/app_styles.dart
import 'package:flutter/material.dart';

class AppStyles {
  // Font family constants
  static const String primaryFont = 'Serif';

  // Color constants
  static const Color primaryGreen = Color(0xFF00BF63);
  static const Color warningOrange = Colors.orange;
  static const Color dangerRed = Colors.red;
  static const Color textGrey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);

  // Get Ancizar style text
  static TextStyle getAncizarStyle({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: primaryFont,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // Container decorations
  static BoxDecoration getCardDecoration({
    Color? color,
    double borderRadius = 16,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: boxShadow ?? [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 4),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ],
    );
  }

  // 3D Status Indicator Decoration
  static BoxDecoration getStatusIndicator3DDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        // Main shadow
        BoxShadow(
          color: Colors.black.withOpacity(0.12),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: -2,
        ),
        // Inner shadow effect
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 2),
          blurRadius: 6,
          spreadRadius: -1,
        ),
        // Highlight
        BoxShadow(
          color: Colors.white.withOpacity(0.8),
          offset: const Offset(0, -1),
          blurRadius: 2,
          spreadRadius: 0,
        ),
      ],
      border: Border.all(
        color: Colors.grey.withOpacity(0.1),
        width: 0.5,
      ),
    );
  }

  // Sensor Item Decoration
  static BoxDecoration getSensorItemDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: -1,
        ),
      ],
      border: Border.all(
        color: Colors.grey.withOpacity(0.1),
        width: 0.5,
      ),
    );
  }

  // Button styles
  static ButtonStyle getPrimaryButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: primaryGreen,
      foregroundColor: Colors.white,
      elevation: 4,
      shadowColor: primaryGreen.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    );
  }

  // Gradient backgrounds
  static LinearGradient getBackgroundGradient() {
    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFF8F9FA),
        Color(0xFFE9ECEF),
      ],
    );
  }
  // Metode BARU untuk font digital
  static TextStyle getDigitalClockStyle({
    double fontSize = 14, // Sesuaikan ukuran default jika perlu
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black54, // Sesuaikan warna default jika perlu
  }) {
    return TextStyle(
      fontFamily: 'DigitalClock', // Nama family yang didefinisikan di pubspec.yaml
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  // Status colors
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'normal':
        return primaryGreen;
      case 'warning':
        return warningOrange;
      case 'bahaya':
      case 'danger':
        return dangerRed;
      default:
        return primaryGreen;
    }
  }

  // Theme data
  static ThemeData getAppTheme() {
    return ThemeData(
      primaryColor: primaryGreen,
      fontFamily: primaryFont,
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: primaryGreen,
        secondary: primaryGreen,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: getAncizarStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: getPrimaryButtonStyle(),
      ),
    );
  }
}