import 'json_helpers.dart';

class Obat {
  final int idObat;
  final int idKategori;
  final String? namaKategori;
  final String namaObat;
  final String? deskripsi;
  final String? kemasan;
  final double harga;

  const Obat({
    required this.idObat,
    required this.idKategori,
    required this.namaObat,
    required this.harga,
    this.namaKategori,
    this.deskripsi,
    this.kemasan,
  });

  factory Obat.fromJson(Map<String, dynamic> json) {
    return Obat(
      idObat: asInt(json['id_obat']),
      idKategori: asInt(json['id_kategori']),
      namaKategori: asNullableString(json['nama_kategori']),
      namaObat: asString(json['nama_obat']),
      deskripsi: asNullableString(json['deskripsi']),
      kemasan: asNullableString(json['kemasan']),
      harga: asDouble(json['harga']),
    );
  }
}
