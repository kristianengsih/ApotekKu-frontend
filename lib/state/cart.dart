import 'package:flutter/foundation.dart';

import '../models/obat.dart';

class CartItem {
  final Obat obat;
  int jumlah;

  CartItem({required this.obat, required this.jumlah});

  double get subtotal => obat.harga * jumlah;
}

/// Keranjang belanja (satu instance untuk seluruh aplikasi).
class CartController extends ChangeNotifier {
  CartController._();

  static final CartController instance = CartController._();

  static const int maksPerObat = 99;

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  bool get isEmpty => _items.isEmpty;

  /// Jumlah seluruh barang di keranjang.
  int get totalBarang => _items.values.fold(0, (sum, i) => sum + i.jumlah);

  double get totalHarga =>
      _items.values.fold(0.0, (sum, i) => sum + i.subtotal);

  int jumlahDi(int idObat) => _items[idObat]?.jumlah ?? 0;

  void tambah(Obat obat, {int jumlah = 1}) {
    final ada = _items[obat.idObat];
    if (ada == null) {
      _items[obat.idObat] = CartItem(
        obat: obat,
        jumlah: jumlah.clamp(1, maksPerObat),
      );
    } else {
      ada.jumlah = (ada.jumlah + jumlah).clamp(1, maksPerObat);
    }
    notifyListeners();
  }

  /// Mengatur jumlah; jumlah <= 0 menghapus item.
  void ubahJumlah(int idObat, int jumlah) {
    final ada = _items[idObat];
    if (ada == null) return;
    if (jumlah <= 0) {
      _items.remove(idObat);
    } else {
      ada.jumlah = jumlah.clamp(1, maksPerObat);
    }
    notifyListeners();
  }

  void hapus(int idObat) {
    if (_items.remove(idObat) != null) notifyListeners();
  }

  void kosongkan() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
