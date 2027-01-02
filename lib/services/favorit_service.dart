import 'package:shared_preferences/shared_preferences.dart';

/// Daftar obat favorit (tombol hati di halaman detail), disimpan di perangkat.
class FavoritService {
  FavoritService._();

  static const String _key = 'favorit_obat';

  static Future<Set<int>> muat() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_key) ?? const <String>[];
      return list.map(int.tryParse).whereType<int>().toSet();
    } catch (_) {
      return <int>{};
    }
  }

  static Future<void> hapusSemua() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  /// Mengubah status favorit; mengembalikan status terbaru.
  static Future<bool> ubah(int idObat) async {
    final prefs = await SharedPreferences.getInstance();
    final set = await muat();
    final jadiFavorit = !set.contains(idObat);
    if (jadiFavorit) {
      set.add(idObat);
    } else {
      set.remove(idObat);
    }
    await prefs.setStringList(_key, set.map((e) => '$e').toList());
    return jadiFavorit;
  }
}
