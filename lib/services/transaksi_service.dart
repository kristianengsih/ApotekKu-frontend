import '../models/transaksi.dart';
import '../state/cart.dart';
import 'api_client.dart';

class TransaksiService {
  TransaksiService._();

  /// Checkout: server menghitung harga & total dari data obat di database.
  static Future<Transaksi> checkout({
    required String metodePembayaran,
    required List<CartItem> items,
  }) async {
    final res = ApiClient.data(
      await ApiClient.post(
        '/api/transaksi',
        body: {
          'metode_pembayaran': metodePembayaran,
          'items': items
              .map((i) => {'id_obat': i.obat.idObat, 'jumlah': i.jumlah})
              .toList(),
        },
      ),
    );
    return Transaksi.fromJson(Map<String, dynamic>.from(res as Map));
  }

  /// Hapus satu transaksi dari riwayat (permanen).
  static Future<void> hapus(int idTransaksi) async {
    await ApiClient.delete('/api/transaksi/$idTransaksi');
  }

  static Future<List<Transaksi>> getRiwayat() async {
    final res = ApiClient.data(await ApiClient.get('/api/transaksi'));
    if (res is! List) return const [];
    return res
        .whereType<Map>()
        .map((e) => Transaksi.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
