import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF123456);
const List<Color> _colorThemes = [
  _customColor,
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.yellow,
  Colors.orange,
];

class AppTheme {
  final int selectedThemeIndex;

  AppTheme({this.selectedThemeIndex = 0})
    : assert(
        selectedThemeIndex >= 0 && selectedThemeIndex < _colorThemes.length,
        'selectedThemeIndex must be between 0 and ${_colorThemes.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedThemeIndex],
    );
  }
}
