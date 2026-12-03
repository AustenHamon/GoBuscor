import 'app_theme.dart';
import 'package:flutter/material.dart';

class ThemeHelper{ 
  static Color getBackgroundPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppTheme.surface
        : AppTheme.lightSurface;
  }

  static  Color getTextPrimary(BuildContext context){
    return Theme.of(context).brightness == Brightness.dark 
        ? AppTheme.textPrimary
        : AppTheme.lightTextPrimary;
  }
}