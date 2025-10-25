import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/colors_manegar.dart';

class MyTheme {
  static final ThemeData lighttheme = ThemeData(
    primaryColor: ColorsManegar.goldcolor,
    colorScheme: ColorScheme.fromSeed(seedColor: ColorsManegar.goldcolor),
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 30,
        color: Colors.black,
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
        color: Colors.white,
        shadowColor: Colors.grey,
        margin: EdgeInsets.all(24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        )),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFB7935F),
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        size: 35,
      ),
      unselectedIconTheme: IconThemeData(size: 22, color: Colors.white),
    ),
    dividerColor: ColorsManegar.goldcolor,
    textTheme: const TextTheme(
        titleSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
        titleLarge: TextStyle(
            fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black)),
  );
  static final ThemeData darkeheme = ThemeData(
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 30,
        color: Colors.black,
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFB7935F),
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        size: 35,
      ),
      unselectedIconTheme: IconThemeData(size: 22, color: Colors.white),
    ),
  );
}
