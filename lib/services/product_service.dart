import '../models/kategori.dart';
import '../models/obat.dart';
import 'api_client.dart';

List<Map<String, dynamic>> _asList(dynamic raw) {
  if (raw is! List) return const [];
  return raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
}

/// Katalog produk (hanya-baca): user melihat kategori dan obat dari server.
class ProductService {
  ProductService._();

  static Future<List<Kategori>> getKategori() async {
    final res = ApiClient.data(await ApiClient.get('/api/kategori'));
    return _asList(res).map(Kategori.fromJson).toList();
  }

  static Future<List<Obat>> getObat({String q = '', int? idKategori}) async {
    final query = <String, String>{};
    if (q.trim().isNotEmpty) query['q'] = q.trim();
    if (idKategori != null) query['id_kategori'] = '$idKategori';

    final res = ApiClient.data(await ApiClient.get('/api/obat', query: query));
    return _asList(res).map(Obat.fromJson).toList();
  }
}
