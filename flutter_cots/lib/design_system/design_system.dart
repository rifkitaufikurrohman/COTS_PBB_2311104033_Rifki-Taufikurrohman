import 'package:flutter/material.dart';

class DesignSystem {
  static const Color primaryColor = Color(0xFF2F6BFF);
  static const Color backgroundColor = Color(0xFFF7F8FA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color textColor = Color(0xff0F172A);
  static const Color mutedColor = Color(0xff64748B);
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color dangerColor = Color(0xFFEF4444);

  static const TextStyle titleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: primaryColor,
  );
  static const TextStyle sectionStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textColor,
  );
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textColor,
  );
  static const TextStyle captionStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: mutedColor,
  );

  static const TextStyle buttonStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: surfaceColor,
  );

  static const double gridColumns = 8;
  static const double borderRadius = 12;
  static const double cardPadding = 16;
  static const double buttonHeight = 48;
  static const double inputHeight = 48;

  // Theme Data
  static ThemeData get theme => ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      surface: surfaceColor,
      error: dangerColor,
    ),
    textTheme: TextTheme(
      titleLarge: titleStyle,
      titleMedium: sectionStyle,
      bodyMedium: bodyStyle,
      bodySmall: captionStyle,
      labelLarge: buttonStyle,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: surfaceColor,
        minimumSize: Size(double.infinity, buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        textStyle: buttonStyle,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: borderColor),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: cardPadding,
        vertical: 12,
      ),
    ),
    cardTheme: CardThemeData(
      color: surfaceColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: BorderSide(color: borderColor),
      ),
    ),
  );
}
