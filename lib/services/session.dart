import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

/// Menyimpan token login & data user di penyimpanan perangkat, supaya
/// pengguna tidak perlu login ulang setiap membuka aplikasi.
class Session {
  Session._();

  static const String _kToken = 'auth_token';
  static const String _kUser = 'auth_user';

  static String? token;
  static User? user;

  static bool get isLoggedIn => token != null && token!.isNotEmpty;

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      token = prefs.getString(_kToken);
      final raw = prefs.getString(_kUser);
      if (raw != null) {
        user = User.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
      }
    } catch (_) {
      token = null;
      user = null;
    }
  }

  static Future<void> save(String newToken, User newUser) async {
    token = newToken;
    user = newUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kToken, newToken);
    await prefs.setString(_kUser, jsonEncode(newUser.toJson()));
  }

  static Future<void> updateUser(User newUser) async {
    user = newUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUser, jsonEncode(newUser.toJson()));
  }

  static Future<void> clear() async {
    token = null;
    user = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_kToken);
      await prefs.remove(_kUser);
    } catch (_) {}
  }
}
