import 'package:flutter/material.dart';
import 'package:newsly_app_online_sat/core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light = ThemeData();
  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorsManager.black
  );
}