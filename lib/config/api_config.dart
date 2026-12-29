import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Alamat server backend (api-apotekku).
///
/// Urutan prioritas:
///  1. Alamat yang disimpan lewat menu "Pengaturan Server" di aplikasi.
///  2. `--dart-define=API_BASE_URL=http://...` saat `flutter run`.
///  3. Bawaan sesuai platform:
///     - Emulator Android : http://10.0.2.2:8080  (10.0.2.2 = komputer host)
///     - Web / Windows / macOS / Linux / iOS Simulator : http://localhost:8080
///
/// HP asli harus memakai alamat IP komputer di jaringan yang sama,
/// contoh: http://192.168.1.10:8080
class ApiConfig {
  ApiConfig._();

  static const String _fromEnv = String.fromEnvironment('API_BASE_URL');
  static const String _prefKey = 'api_base_url';

  static String _baseUrl = defaultBaseUrl;

  static String get baseUrl => _baseUrl;

  static String get defaultBaseUrl {
    if (_fromEnv.isNotEmpty) return normalize(_fromEnv);
    if (kIsWeb) return 'http://localhost:8080';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.112.57.55:8080';
    }
    return 'http://localhost:8080';
  }

  /// Dipanggil sekali saat aplikasi mulai.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefKey);
      if (saved != null && saved.isNotEmpty) {
        _baseUrl = normalize(saved);
      }
    } catch (_) {
      // Kalau penyimpanan gagal dibaca, pakai alamat bawaan.
    }
  }

  static Future<void> setBaseUrl(String input) async {
    final url = normalize(input);
    _baseUrl = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, url);
  }

  static Future<void> reset() async {
    _baseUrl = defaultBaseUrl;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);
  }

  /// Merapikan input: tambah "http://" bila lupa, buang "/" di akhir.
  static String normalize(String input) {
    var url = input.trim();
    if (url.isEmpty) return defaultBaseUrl;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'http://$url';
    }
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    return url;
  }

  /// True kalau [input] terlihat seperti alamat server yang masuk akal.
  static bool isValid(String input) {
    final uri = Uri.tryParse(normalize(input));
    return uri != null && uri.hasAuthority && uri.host.isNotEmpty;
  }
}
