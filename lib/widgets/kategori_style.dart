import 'package:flutter/material.dart';

import 'art.dart';

String _hex(int rgb) =>
    '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// Warna & gambar tiap kategori (sesuai desain). Dipilih dari NAMA kategori,
/// jadi kategori baru di database otomatis memakai gaya "Lainnya".
class KategoriStyle {
  final String key;
  final int _tile; // kotak kategori
  final int _shadow; // bayangan 3D kotak kategori
  final int _border; // garis tepi kartu produk
  final int _thumb; // latar gambar produk
  final int _hero; // latar header halaman detail
  final String deepHex; // aksen gelap untuk gambar

  const KategoriStyle._(
    this.key,
    this._tile,
    this._shadow,
    this._border,
    this._thumb,
    this._hero,
    this.deepHex,
  );

  Color get tile => Color(0xFF000000 | _tile);
  Color get tileShadow => Color(0xFF000000 | _shadow);
  Color get cardBorder => Color(0xFF000000 | _border);
  Color get thumb => Color(0xFF000000 | _thumb);
  Color get hero => Color(0xFF000000 | _hero);

  /// Warna bayangan dalam format "#RRGGBB" (untuk gambar SVG).
  String get shadowHex => _hex(_shadow);
  String get borderHex => _hex(_border);

  static const KategoriStyle obat = KategoriStyle._(
    'obat',
    0xBFDBFE,
    0x60A5FA,
    0xBFDBFE,
    0xDBEAFE,
    0xBFE3FF,
    '#2563EB',
  );
  static const KategoriStyle vitamin = KategoriStyle._(
    'vitamin',
    0xFEF08A,
    0xFACC15,
    0xFDE68A,
    0xFEF3C7,
    0xFEF08A,
    '#CA8A04',
  );
  static const KategoriStyle ibuBayi = KategoriStyle._(
    'ibu_bayi',
    0xFBCFE8,
    0xF472B6,
    0xFBCFE8,
    0xFCE7F3,
    0xFBCFE8,
    '#DB2777',
  );
  static const KategoriStyle alatMedis = KategoriStyle._(
    'alat_medis',
    0xDDD6FE,
    0xA78BFA,
    0xDDD6FE,
    0xEDE9FE,
    0xDDD6FE,
    '#7C3AED',
  );
  static const KategoriStyle herbal = KategoriStyle._(
    'herbal',
    0xBBF7D0,
    0x4ADE80,
    0xBBF7D0,
    0xDCFCE7,
    0xBBF7D0,
    '#16A34A',
  );
  static const KategoriStyle perawatan = KategoriStyle._(
    'perawatan',
    0xA5F3FC,
    0x22D3EE,
    0xA5F3FC,
    0xCFFAFE,
    0xA5F3FC,
    '#0891B2',
  );
  static const KategoriStyle p3k = KategoriStyle._(
    'p3k',
    0xFECACA,
    0xF87171,
    0xFECACA,
    0xFEE2E2,
    0xFECACA,
    '#DC2626',
  );
  static const KategoriStyle lainnya = KategoriStyle._(
    'lainnya',
    0xFED7AA,
    0xFB923C,
    0xFED7AA,
    0xFFEDD5,
    0xFED7AA,
    '#EA580C',
  );

  static KategoriStyle of(String? nama) {
    final n = (nama ?? '').toLowerCase();
    if (n.contains('vitamin') || n.contains('suplemen')) return vitamin;
    if (n.contains('bayi') || n.contains('ibu')) return ibuBayi;
    if (n.contains('alat')) return alatMedis;
    if (n.contains('herbal') || n.contains('jamu')) return herbal;
    if (n.contains('rawat') || n.contains('kecantikan')) return perawatan;
    if (n.contains('p3k') || n.contains('pertolongan')) return p3k;
    if (n.contains('obat')) return obat;
    return lainnya;
  }

  /// Gambar ikon kategori (kotak 40x40). [obatTop] mengganti warna tutup kapsul.
  String ikonSvg({String? obatTop}) {
    switch (key) {
      case 'vitamin':
        return Art.kategoriVitamin();
      case 'ibu_bayi':
        return Art.kategoriIbuBayi();
      case 'alat_medis':
        return Art.kategoriAlatMedis();
      case 'herbal':
        return Art.kategoriHerbal();
      case 'perawatan':
        return Art.kategoriPerawatan();
      case 'p3k':
        return Art.kategoriP3k();
      case 'lainnya':
        return Art.kategoriLainnya();
      default:
        return obatTop == null
            ? Art.kategoriObat()
            : Art.kategoriObat(top: obatTop);
    }
  }

  /// Gambar produk: kotak/botol untuk obat & vitamin, masker, atau ikon kategori.
  String produkSvg(String namaObat) {
    final n = namaObat.toLowerCase();
    if (n.contains('masker')) return Art.masker();
    if (key == 'obat') return Art.produkKotak(top: shadowHex, aksen: deepHex);
    if (key == 'vitamin') return Art.produkBotol();
    return ikonSvg();
  }

  /// Adegan besar di halaman detail.
  String adeganSvg() => Art.adeganDetail(
    top: shadowHex,
    lantai: shadowHex,
    garis: borderHex,
    aksen: deepHex,
  );
}
