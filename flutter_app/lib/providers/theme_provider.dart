import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

/// Theme Provider for managing app theme
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  Color _accentColor = const Color(0xFF8B5CF6); // Purple

  ThemeProvider() {
    _loadThemePreference();
  }

  // Getters
  ThemeMode get themeMode => _themeMode;
  Color get accentColor => _accentColor;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Load theme preference from storage
  Future<void> _loadThemePreference() async {
    try {
      final box = await Hive.openBox('settings');
      final isDark = box.get('isDarkMode', defaultValue: true) as bool;
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
      
      final colorValue = box.get('accentColor') as int?;
      if (colorValue != null) {
        _accentColor = Color(colorValue);
      }
      
      notifyListeners();
    } catch (e) {
      // Use defaults
    }
  }

  /// Toggle theme mode
  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    
    try {
      final box = await Hive.openBox('settings');
      await box.put('isDarkMode', _themeMode == ThemeMode.dark);
    } catch (e) {
      // Ignore storage errors
    }
    
    notifyListeners();
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    
    try {
      final box = await Hive.openBox('settings');
      await box.put('isDarkMode', mode == ThemeMode.dark);
    } catch (e) {
      // Ignore storage errors
    }
    
    notifyListeners();
  }

  /// Set accent color
  Future<void> setAccentColor(Color color) async {
    _accentColor = color;
    
    try {
      final box = await Hive.openBox('settings');
      await box.put('accentColor', color.value);
    } catch (e) {
      // Ignore storage errors
    }
    
    notifyListeners();
  }
}
