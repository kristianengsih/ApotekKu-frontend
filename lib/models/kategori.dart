import 'json_helpers.dart';

class Kategori {
  final int idKategori;
  final String namaKategori;
  final String? deskripsi;

  const Kategori({
    required this.idKategori,
    required this.namaKategori,
    this.deskripsi,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      idKategori: asInt(json['id_kategori']),
      namaKategori: asString(json['nama_kategori']),
      deskripsi: asNullableString(json['deskripsi']),
    );
  }
}
