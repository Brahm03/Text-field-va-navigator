import 'package:flutter/material.dart';
import 'package:kun_uz/colors/app_colors.dart';

class AppThemes {
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.primary),
  );
  static final ThemeData dark = ThemeData(
    colorScheme: ColorScheme.dark(primary: AppColors.primary),
  );
}
