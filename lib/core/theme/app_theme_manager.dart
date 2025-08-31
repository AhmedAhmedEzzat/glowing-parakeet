import 'package:flutter/material.dart';

import 'color_pallete.dart';

abstract class AppThemeManager {

  static ThemeData lightTheme = ThemeData(
    primaryColor: ColorPallete.primaryColor,

    scaffoldBackgroundColor: ColorPallete.lightBackgroundColor,
     colorScheme: ColorScheme.fromSeed(seedColor: ColorPallete.primaryColor,
     primary: ColorPallete.primaryColor,
     secondary: ColorPallete.grayColor,
       onSecondary: ColorPallete.blackColor,
         primaryContainer: ColorPallete.grayColor,
         secondaryFixed: ColorPallete.blackColor,



     ),

     appBarTheme: AppBarTheme(
       backgroundColor: Colors.transparent,
       centerTitle: true,

       titleTextStyle: TextStyle(
         fontSize: 20,
         fontWeight: FontWeight.w500,
         fontFamily: 'Inter',
       )

     ),

     textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: ColorPallete.primaryColor,
        primary: ColorPallete.primaryColor,
        secondary: ColorPallete.whiteColor,
        onSecondary: ColorPallete.whiteColor,
        primaryContainer: ColorPallete.primaryColor,
        secondaryFixed: ColorPallete.primaryColor,),
    primaryColor: ColorPallete.primaryColor,

  scaffoldBackgroundColor: ColorPallete.darkBackgroundColor,
    appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    centerTitle: true,
  ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        fontFamily: 'Inter',
      ),
    ),
  );


}