import 'package:flutter/material.dart';

ThemeData lightmode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: const Color.fromRGBO(247, 247, 247, 1.0),
    primary: Colors.green,
    secondary: Colors.greenAccent,
    tertiary: Colors.black,
  ),
);
ThemeData darkmode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: Colors.black,
    primary: Colors.green,
    secondary: Colors.greenAccent,
    tertiary: Colors.white,
  ),
);
