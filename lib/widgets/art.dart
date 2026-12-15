// GENERATED-LIKE FILE: gambar & ikon ApotekKu dalam bentuk SVG (dipindahkan dari
// file desain Desain_Aplikasi_Apotek.html). Dirender oleh paket flutter_svg.
//
// Mau mengubah gambar/maskot/ikon? Ubah string SVG di file ini.
// Warna bisa diatur lewat parameter fungsi (mis. Art.kategoriObat(top: '#60A5FA')).
// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Widget untuk menampilkan salah satu gambar SVG di bawah.
class ArtView extends StatelessWidget {
  final String svg;
  final double? width;
  final double? height;
  final String? label;

  const ArtView(this.svg, {super.key, this.width, this.height, this.label});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      svg,
      width: width,
      height: height,
      semanticsLabel: label,
      excludeFromSemantics: label == null,
    );
  }
}

class Art {
  Art._();

  static String _svg(String viewBox, String g, String inner) =>
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="$viewBox"><g $g>$inner</g></svg>';

  static String kategoriObat({String top = '#FB7185'}) => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<g transform="rotate(35 20 20)"><rect x="10" y="3" width="20" height="34" rx="10" fill="#FFFFFF"></rect><path d="M10 18v-5a10 10 0 0 1 20 0v5Z" fill="${top}"></path></g><circle cx="13" cy="24" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="21" cy="27" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M14 29q2 3 5 1" fill="none"></path>',
  );

  static String kategoriVitamin() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<circle cx="20" cy="22" r="14" fill="#FB923C"></circle><path d="M20 8q2-6 9-5-1 7-9 5Z" fill="#4ADE80"></path><circle cx="15" cy="21" r="2" fill="#2E1A47" stroke="none"></circle><circle cx="25" cy="21" r="2" fill="#2E1A47" stroke="none"></circle><path d="M16 26q4 4 8 0" fill="none"></path>',
  );

  static String kategoriIbuBayi() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M16 9q0-7 4-7t4 7Z" fill="#FDBA74"></path><rect x="11" y="13" width="18" height="24" rx="7" fill="#FFFFFF"></rect><rect x="10" y="9" width="20" height="6" rx="3" fill="#60A5FA"></rect><circle cx="16" cy="24" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="24" cy="24" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M17 29q3 3 6 0" fill="none"></path>',
  );

  static String kategoriAlatMedis() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M14 23V8a6 6 0 0 1 12 0v15a10 10 0 1 1-12 0Z" fill="#FFFFFF"></path><path d="M26 9h-4M26 14h-4" fill="none"></path><circle cx="20" cy="31" r="7" fill="#FB7185" stroke="none"></circle><circle cx="17" cy="30" r="1.600" fill="#2E1A47" stroke="none"></circle><circle cx="23" cy="30" r="1.600" fill="#2E1A47" stroke="none"></circle><path d="M18 34q2 2 4 0" fill="none" stroke-width="1.500"></path>',
  );

  static String kategoriHerbal() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M7 34C3 16 15 6 35 5c1 21-11 33-28 29Z" fill="#4ADE80"></path><path d="M5 37l7-7" fill="none"></path><circle cx="16" cy="19" r="2" fill="#2E1A47" stroke="none"></circle><circle cx="26" cy="19" r="2" fill="#2E1A47" stroke="none"></circle><path d="M17 24q4 4 8 0" fill="none"></path>',
  );

  static String kategoriPerawatan() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M20 3s13 14 13 22a13 12 0 0 1-26 0C7 17 20 3 20 3Z" fill="#FFFFFF"></path><circle cx="15" cy="24" r="2" fill="#2E1A47" stroke="none"></circle><circle cx="25" cy="24" r="2" fill="#2E1A47" stroke="none"></circle><ellipse cx="12" cy="29" rx="2.500" ry="1.500" fill="#FDA4AF" stroke="none"></ellipse><ellipse cx="28" cy="29" rx="2.500" ry="1.500" fill="#FDA4AF" stroke="none"></ellipse><path d="M17 29q3 3 6 0" fill="none"></path>',
  );

  static String kategoriP3k() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M14 11V7a3 3 0 0 1 3-3h6a3 3 0 0 1 3 3v4" fill="none"></path><rect x="4" y="11" width="32" height="25" rx="8" fill="#FFFFFF"></rect><path d="M17 14h6v3h3v5h-3v3h-6v-3h-3v-5h3Z" fill="#EF4444" stroke="none"></path><circle cx="13" cy="28" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="27" cy="28" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M17 29q3 3 6 0" fill="none"></path>',
  );

  static String kategoriLainnya() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linejoin="round"',
    '<rect x="5" y="5" width="13" height="13" rx="5" fill="#F472B6"></rect><rect x="22" y="5" width="13" height="13" rx="5" fill="#60A5FA"></rect><rect x="5" y="22" width="13" height="13" rx="5" fill="#4ADE80"></rect><circle cx="28.500" cy="28.500" r="6.500" fill="#FDE047"></circle>',
  );

  static String masker() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M9 17C2 14 2 27 9 25M31 17c7-3 7 10 0 8" fill="none"></path><path d="M9 14q11-6 22 0v15q-11 9-22 0Z" fill="#5EEAD4"></path><circle cx="15" cy="20" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="25" cy="20" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M16 26q4 3 8 0" fill="none"></path>',
  );

  static String keranjangMini() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2.200" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M7 13h26l-3 24H10Z" fill="#F472B6"></path><path d="M14 17v-8a6 6 0 0 1 12 0v8" fill="none"></path><circle cx="16" cy="24" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="24" cy="24" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M17 29q3 3 6 0" fill="none"></path>',
  );

  static String struk() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="2.200" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M9 4h22v33l-5.500-3-5.500 3-5.500-3-5.500 3Z" fill="#FFFFFF"></path><path d="M15 11h10M15 16h10" stroke="#60A5FA"></path><circle cx="16" cy="23" r="1.800" fill="#2E1A47" stroke="none"></circle><circle cx="24" cy="23" r="1.800" fill="#2E1A47" stroke="none"></circle><path d="M17 27q3 3 6 0" fill="none"></path>',
  );

  static String produkKotak({
    String top = '#60A5FA',
    String aksen = '#2563EB',
  }) => _svg(
    '0 0 90 72',
    'stroke="#2E1A47" stroke-width="2.500" stroke-linecap="round" stroke-linejoin="round"',
    '<rect x="17" y="10" width="56" height="54" rx="12" fill="#FFFFFF"></rect><path d="M17 26V22a12 12 0 0 1 12-12h32a12 12 0 0 1 12 12v4Z" fill="${top}"></path><circle cx="35" cy="42" r="3" fill="#2E1A47" stroke="none"></circle><circle cx="55" cy="42" r="3" fill="#2E1A47" stroke="none"></circle><path d="M39 49q6 6 12 0" fill="none"></path><ellipse cx="28" cy="50" rx="4" ry="2.500" fill="#FDA4AF" stroke="none"></ellipse><ellipse cx="62" cy="50" rx="4" ry="2.500" fill="#FDA4AF" stroke="none"></ellipse><path d="M8 20v8M4 24h8M81 46v8M77 50h8" stroke="${aksen}"></path>',
  );

  static String produkBotol() => _svg(
    '0 0 90 76',
    'stroke="#2E1A47" stroke-width="2.500" stroke-linecap="round" stroke-linejoin="round"',
    '<rect x="31" y="4" width="28" height="13" rx="5" fill="#4ADE80"></rect><rect x="23" y="17" width="44" height="55" rx="13" fill="#FB923C"></rect><rect x="23" y="32" width="44" height="27" fill="#FFFFFF"></rect><circle cx="37" cy="43" r="3" fill="#2E1A47" stroke="none"></circle><circle cx="53" cy="43" r="3" fill="#2E1A47" stroke="none"></circle><path d="M40 49q5 5 10 0" fill="none"></path><path d="m11 24 3 6 6 3-6 3-3 6-3-6-6-3 6-3Z" fill="#FDE047" stroke-width="2"></path><circle cx="79" cy="54" r="7" fill="#FDE047"></circle>',
  );

  static String maskotKapsul() => _svg(
    '0 0 112 120',
    '',
    '<circle cx="56" cy="62" r="50" fill="#FFFFFF" opacity="0.6"></circle><path d="M33 68Q18 62 16 46M79 72q14 4 16 16M46 106v9M66 106v9" fill="none" stroke="#2E1A47" stroke-width="4" stroke-linecap="round"></path><rect x="31" y="10" width="50" height="97" rx="25" fill="#FFFFFF"></rect><path d="M31 58V35a25 25 0 0 1 50 0v23Z" fill="#FB7185"></path><rect x="31" y="10" width="50" height="97" rx="25" fill="none" stroke="#2E1A47" stroke-width="3"></rect><path d="M31 58h50" stroke="#2E1A47" stroke-width="3"></path><path d="M40 33q2-11 12-14" fill="none" stroke="#FFFFFF" stroke-width="4" stroke-linecap="round"></path><circle cx="46" cy="72" r="4.500" fill="#2E1A47"></circle><circle cx="66" cy="72" r="4.500" fill="#2E1A47"></circle><circle cx="47.500" cy="70.500" r="1.500" fill="#FFFFFF"></circle><circle cx="67.500" cy="70.500" r="1.500" fill="#FFFFFF"></circle><ellipse cx="39" cy="81" rx="5" ry="3" fill="#FDA4AF"></ellipse><ellipse cx="73" cy="81" rx="5" ry="3" fill="#FDA4AF"></ellipse><path d="M49 80q7 10 14 0Z" fill="#9F1239" stroke="#2E1A47" stroke-width="2" stroke-linejoin="round"></path>',
  );

  static String maskotKeranjang() => _svg(
    '0 0 76 72',
    'stroke="#2E1A47" stroke-width="2.500" stroke-linecap="round" stroke-linejoin="round"',
    '<g transform="rotate(-18 28 18)"><rect x="20" y="4" width="16" height="30" rx="8" fill="#FFFFFF"></rect><path d="M20 18v-6a8 8 0 0 1 16 0v6Z" fill="#FB7185"></path></g><rect x="42" y="10" width="16" height="24" rx="5" fill="#4ADE80"></rect><path d="M12 28h52l-5 40H17Z" fill="#FDE047"></path><circle cx="29" cy="45" r="3" fill="#2E1A47" stroke="none"></circle><circle cx="47" cy="45" r="3" fill="#2E1A47" stroke="none"></circle><path d="M32 52q6 7 12 0" fill="none"></path><ellipse cx="23" cy="53" rx="4" ry="2.500" fill="#FB923C" stroke="none"></ellipse><ellipse cx="53" cy="53" rx="4" ry="2.500" fill="#FB923C" stroke="none"></ellipse>',
  );

  static String maskotStruk() => _svg(
    '0 0 40 40',
    'stroke="#2E1A47" stroke-width="1.600" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M9 4h22v33l-5.500-3-5.500 3-5.500-3-5.500 3Z" fill="#FFFFFF"></path><path d="M15 11h10M15 16h10" stroke="#FB923C"></path><circle cx="16" cy="23" r="1.600" fill="#2E1A47" stroke="none"></circle><circle cx="24" cy="23" r="1.600" fill="#2E1A47" stroke="none"></circle><ellipse cx="13" cy="26" rx="2" ry="1.200" fill="#FDA4AF" stroke="none"></ellipse><ellipse cx="27" cy="26" rx="2" ry="1.200" fill="#FDA4AF" stroke="none"></ellipse><path d="M17 27q3 3 6 0" fill="none"></path>',
  );

  static String hiasanHeader() => _svg(
    '0 0 390 90',
    '',
    '<circle cx="232" cy="20" r="5" fill="#FDE047"></circle><circle cx="290" cy="66" r="4" fill="#F9A8D4"></circle><path d="M262 34v14M255 41h14" stroke="#5EEAD4" stroke-width="4" stroke-linecap="round"></path><path d="m306 14 3 7 7 3-7 3-3 7-3-7-7-3 7-3Z" fill="#FDE047"></path><circle cx="8" cy="8" r="22" fill="#14847A"></circle>',
  );

  static String adeganDetail({
    String top = '#60A5FA',
    String lantai = '#7DBDF0',
    String garis = '#93C5FD',
    String aksen = '#2563EB',
  }) => _svg(
    '0 0 350 200',
    'stroke="#2E1A47" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"',
    '<circle cx="175" cy="105" r="88" fill="#FFFFFF" opacity="0.65" stroke="none"></circle> <ellipse cx="175" cy="188" rx="105" ry="9" fill="${lantai}" stroke="none"></ellipse> <path d="M118 104q-22-2-26-24M232 112q18 4 22 22M148 174v12M202 174v12" fill="none" stroke-width="4"></path> <rect x="118" y="36" width="114" height="140" rx="22" fill="#FFFFFF"></rect> <path d="M118 80V58a22 22 0 0 1 22-22h70a22 22 0 0 1 22 22v22Z" fill="${top}"></path> <path d="M175 46v24M163 58h24" stroke="#FFFFFF" stroke-width="9"></path> <circle cx="154" cy="112" r="7" fill="#2E1A47" stroke="none"></circle><circle cx="196" cy="112" r="7" fill="#2E1A47" stroke="none"></circle> <circle cx="156.500" cy="109.500" r="2.500" fill="#FFFFFF" stroke="none"></circle><circle cx="198.500" cy="109.500" r="2.500" fill="#FFFFFF" stroke="none"></circle> <ellipse cx="141" cy="128" rx="9" ry="5" fill="#FDA4AF" stroke="none"></ellipse><ellipse cx="209" cy="128" rx="9" ry="5" fill="#FDA4AF" stroke="none"></ellipse> <path d="M162 126q13 18 26 0Z" fill="#9F1239"></path> <path d="M146 154h58M156 164h38" stroke="${garis}" stroke-width="5"></path> <g transform="rotate(18 290 140)"><rect x="272" y="104" width="36" height="72" rx="18" fill="#FFFFFF"></rect><path d="M272 138v-16a18 18 0 0 1 36 0v16Z" fill="#FB7185"></path><circle cx="283" cy="150" r="3" fill="#2E1A47" stroke="none"></circle><circle cx="297" cy="150" r="3" fill="#2E1A47" stroke="none"></circle><path d="M285 158q5 5 10 0" fill="none" stroke-width="2.500"></path></g> <path d="m62 120 5 11 11 5-11 5-5 11-5-11-11-5 11-5Z" fill="#FDE047" stroke-width="2.500"></path> <circle cx="80" cy="50" r="9" fill="#FB7185"></circle><circle cx="278" cy="56" r="7" fill="#4ADE80"></circle> <path d="M40 70v16M32 78h16M316 80v12M310 86h12" stroke="${aksen}" stroke-width="4"></path>',
  );

  static String lonceng() => _svg(
    '0 0 24 24',
    'fill="#FFFFFF" stroke="#2E1A47" stroke-width="1.800" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"></path><path d="M10 21h4" fill="none"></path>',
  );

  static String cari() => _svg(
    '0 0 24 24',
    'fill="none" stroke="#FFFFFF" stroke-width="2.800" stroke-linecap="round"',
    '<circle cx="11" cy="11" r="7"></circle><path d="m20 20-3.5-3.5"></path>',
  );

  static String tambah() => _svg(
    '0 0 24 24',
    'fill="none" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round"',
    '<path d="M12 5v14M5 12h14"></path>',
  );

  static String kembali() => _svg(
    '0 0 24 24',
    'fill="none" stroke="#2E1A47" stroke-width="2.600" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="m15 5-7 7 7 7"></path>',
  );

  static String hati({String isi = '#FB7185'}) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="#2E1A47" stroke-width="1.800" stroke-linejoin="round"',
    '<path d="M12 20S3 15 3 8.500A4.500 4.500 0 0 1 12 7a4.500 4.500 0 0 1 9 1.500C21 15 12 20 12 20Z"></path>',
  );

  static String perisai() => _svg(
    '0 0 24 24',
    'fill="#5EEAD4" stroke="#2E1A47" stroke-width="1.800" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M12 3 5 6v6c0 5 3.500 7.500 7 9 3.500-1.500 7-4 7-9V6Z"></path><path d="m9 12 2 2 4-4" fill="none"></path>',
  );

  static String kartu() => _svg(
    '0 0 24 24',
    'fill="#FDBA74" stroke="#2E1A47" stroke-width="1.800" stroke-linecap="round" stroke-linejoin="round"',
    '<rect x="3" y="6" width="18" height="13" rx="3"></rect><path d="M3 10h18M16 15h2" fill="none"></path>',
  );

  static String obrolan() => _svg(
    '0 0 24 24',
    'fill="#C4B5FD" stroke="#2E1A47" stroke-width="1.800" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M4 5h16v11H9l-5 4Z"></path><path d="M9 9v.500M15 9v.500M9.500 12q2.500 2 5 0" fill="none"></path>',
  );

  static String peringatan() => _svg(
    '0 0 24 24',
    'fill="#FFFFFF" stroke="#713F12" stroke-width="1.800" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M12 3 2 20h20Z"></path><path d="M12 9v5M12 17h.01"></path>',
  );

  static String navBeranda({
    String isi = '#FFFFFF',
    String garis = '#0F766E',
    String tebal = '2',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="${tebal}" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M3 11 12 3l9 8v10h-6v-6H9v6H3Z"></path>',
  );

  static String navKeranjang({
    String isi = '#FFFFFF',
    String garis = '#0F766E',
    String tebal = '2',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="${tebal}" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M5 8h14l-1.500 13h-11Z"></path><path d="M9 10V6a3 3 0 0 1 6 0v4" fill="none"></path>',
  );

  static String navTransaksi({
    String isi = '#FFFFFF',
    String garis = '#0F766E',
    String tebal = '2',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="${tebal}" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M5 3h14v18l-3.500-2-3.500 2-3.500-2L5 21Z"></path><path d="M9 8h6M9 12h6" fill="none"></path>',
  );

  static String navProfil({
    String isi = '#FFFFFF',
    String garis = '#0F766E',
    String tebal = '2',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="${tebal}" stroke-linecap="round" stroke-linejoin="round"',
    '<circle cx="12" cy="8" r="4"></circle><path d="M4 21c1-4 4.500-6 8-6s7 2 8 6"></path>',
  );

  static String kurang({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M5 12h14" fill="none"></path>',
  );

  static String tutup({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M6 6l12 12M18 6 6 18" fill="none"></path>',
  );

  static String centang({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="m5 12.5 4.5 4.5L19 7.5" fill="none"></path>',
  );

  static String mata({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M2 12s4-7 10-7 10 7 10 7-4 7-10 7S2 12 2 12Z"></path><circle cx="12" cy="12" r="3" fill="none"></circle>',
  );

  static String mataCoret({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M2 12s4-7 10-7 10 7 10 7-4 7-10 7S2 12 2 12Z"></path><circle cx="12" cy="12" r="3" fill="none"></circle><path d="M4 4l16 16" fill="none"></path>',
  );

  static String pensil({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M4 20h4L19 9l-4-4L4 16Z"></path><path d="m13.5 6.5 4 4" fill="none"></path>',
  );

  static String gembok({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<rect x="5" y="11" width="14" height="10" rx="3"></rect><path d="M8 11V8a4 4 0 0 1 8 0v3" fill="none"></path>',
  );

  static String server({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<rect x="3" y="4" width="18" height="7" rx="3"></rect><rect x="3" y="13" width="18" height="7" rx="3"></rect><path d="M7 7.500h.01M7 16.500h.01" fill="none"></path>',
  );

  static String info({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<circle cx="12" cy="12" r="9"></circle><path d="M12 11v5M12 8h.01" fill="none"></path>',
  );

  static String keluar({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M9 4H5a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h4" fill="none"></path><path d="m16 8 4 4-4 4M20 12H9" fill="none"></path>',
  );

  static String sampah({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3" fill="none"></path>',
  );

  static String wifiMati({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M2 9a15 15 0 0 1 20 0M5 13a10 10 0 0 1 14 0M8.500 17a5 5 0 0 1 7 0M4 4l16 16" fill="none"></path>',
  );

  static String cariKosong({
    String isi = '#FFFFFF',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="${isi}" stroke="${garis}" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"',
    '<circle cx="11" cy="11" r="7"></circle><path d="m20 20-3.500-3.500M8.500 9h.01M13.500 9h.01M9 14q2-2 4 0" fill="none"></path>',
  );

  static String tambahGelap({
    String isi = 'none',
    String garis = '#2E1A47',
  }) => _svg(
    '0 0 24 24',
    'fill="$isi" stroke="$garis" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"',
    '<path d="M12 5v14M5 12h14" fill="none"></path>',
  );
}
