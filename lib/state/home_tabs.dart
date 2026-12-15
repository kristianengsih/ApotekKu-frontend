import 'package:flutter/foundation.dart';

/// Permintaan pindah tab dari layar mana pun (mis. tombol "Beli lagi" atau
/// tombol kembali di Keranjang). Setiap permintaan dibuat sebagai objek baru
/// supaya selalu terdeteksi sebagai perubahan.
class TabRequest {
  final int index;
  TabRequest(this.index);
}

class HomeTabs {
  HomeTabs._();

  static const int beranda = 0;
  static const int keranjang = 1;
  static const int transaksi = 2;
  static const int profil = 3;

  static final ValueNotifier<TabRequest> request = ValueNotifier<TabRequest>(
    TabRequest(0),
  );

  static void pindah(int index) => request.value = TabRequest(index);
}
