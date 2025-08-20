import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme{
    return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: Colors.black,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16)
        )
      )
    )
    );
  }
}