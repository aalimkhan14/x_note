
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {

  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

  static Future<void> saveTheme(String theme) async {
    ThemeMode mode;

    mode = theme == 'light' ? ThemeMode.light : theme == 'dark' ? ThemeMode.dark : ThemeMode.system;
    themeNotifier.value = mode;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', theme);

  }

  static Future<ThemeMode> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    String themeState = prefs.getString('theme_mode') ?? 'system';

    return themeState == 'light' ? ThemeMode.light : themeState == 'dark' ? ThemeMode.dark : ThemeMode.system;
  }

  static Future<void> init() async {
    final mode = await loadTheme();
    themeNotifier.value = mode;
  }

}