
import 'package:flutter/material.dart';


class AppTheme {
  //in a class the const must be static

    static const background = Color(0xFFFCF7F0);
   // static const textPrimary = Color(0xFF1F1E1A);
  //  static const textSecondary = Color(0xFF6F6A60);
    static const button = Color(0xFF7D7C55);
  //  static const card = Color(0xFFFFFFFF);
    static const border =  Color.fromARGB(255, 225, 213, 193);

}


ThemeData buildTheme(Brightness brightness){
  //make a pallete fromm this color
  final colorScheme = ColorScheme.fromSeed(seedColor: AppTheme.button, brightness: brightness,);

  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: brightness == Brightness.light ? AppTheme.background : null,
    //text and button styles here
    inputDecorationTheme: InputDecorationTheme(
      
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.border),
          borderRadius: BorderRadius.circular(20),

        ),

        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.button, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
    ),



    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.button,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppTheme.button,
      ),
    ),

  );
}