import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// APA: status tema observable + persistensi pilihan user.
// KENAPA: rubrik Bonus C mensyaratkan pilihan bertahan setelah app ditutup paksa.
// DARI MANA: GetxService + SharedPreferences (key-value lokal di perangkat).
class ThemeService extends GetxService {
  static ThemeService get to => Get.find<ThemeService>();

  static const _key = 'theme_mode';
  final isDark = false.obs;

  // Dipanggil sebelum runApp supaya frame pertama tidak "kedip" tema salah.
  Future<ThemeService> init() async {
    final prefs = await SharedPreferences.getInstance();
    isDark.value = prefs.getBool(_key) ?? false;
    return this;
  }

  Future<void> toggle() async {
    isDark.value = !isDark.value;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isDark.value);
  }
}