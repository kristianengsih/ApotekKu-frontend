import 'json_helpers.dart';

class TransaksiItem {
  final int idObat;
  final String namaObat;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  const TransaksiItem({
    required this.idObat,
    required this.namaObat,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory TransaksiItem.fromJson(Map<String, dynamic> json) {
    return TransaksiItem(
      idObat: asInt(json['id_obat']),
      namaObat: asNullableString(json['nama_obat']) ?? 'Obat dihapus',
      jumlah: asInt(json['jumlah']),
      hargaSatuan: asDouble(json['harga_satuan']),
      subtotal: asDouble(json['subtotal']),
    );
  }
}

class Transaksi {
  final int idTransaksi;
  final DateTime tanggal;
  final double totalHarga;
  final String metodePembayaran;
  final String status;
  final List<TransaksiItem> items;

  const Transaksi({
    required this.idTransaksi,
    required this.tanggal,
    required this.totalHarga,
    required this.metodePembayaran,
    required this.status,
    required this.items,
  });

  /// Jumlah seluruh barang (bukan jumlah jenis obat).
  int get totalBarang => items.fold(0, (sum, item) => sum + item.jumlah);

  factory Transaksi.fromJson(Map<String, dynamic> json) {
    final rawItems = json['detail'];
    final items = <TransaksiItem>[];
    if (rawItems is List) {
      for (final raw in rawItems) {
        if (raw is Map) {
          items.add(TransaksiItem.fromJson(Map<String, dynamic>.from(raw)));
        }
      }
    }

    return Transaksi(
      idTransaksi: asInt(json['id_transaksi']),
      // Server mengirim waktu UTC; tampilkan dalam waktu perangkat.
      tanggal:
          (DateTime.tryParse(asString(json['tanggal_transaksi'])) ??
                  DateTime.fromMillisecondsSinceEpoch(0))
              .toLocal(),
      totalHarga: asDouble(json['total_harga']),
      metodePembayaran: asString(json['metode_pembayaran']),
      status: asString(json['status_transaksi']),
      items: items,
    );
  }
}
