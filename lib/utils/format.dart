// Pemformat tampilan (tanpa dependensi, jadi mudah diuji).

/// 8000 -> "Rp 8.000", 12345678 -> "Rp 12.345.678", 8500.5 -> "Rp 8.500,50"
String formatRupiah(num value) {
  final cents = (value.abs() * 100).round();
  final whole = cents ~/ 100;
  final frac = cents % 100;

  final digits = whole.toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }

  final sign = value < 0 ? '-' : '';
  final fracStr = frac == 0 ? '' : ',${frac.toString().padLeft(2, '0')}';
  return '${sign}Rp $buf$fracStr';
}

const List<String> _bulan = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

/// "09 Des 2026, 15:30"
String formatTanggal(DateTime d) {
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${dua(d.day)} ${_bulan[d.month - 1]} ${d.year}, ${dua(d.hour)}:${dua(d.minute)}';
}

/// "12 Des 2026 · 14.05"
String formatTanggalPendek(DateTime d) {
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${d.day} ${_bulan[d.month - 1]} ${d.year} · ${dua(d.hour)}.${dua(d.minute)}';
}

/// "Strip, 10 tablet" -> "per strip (10 tablet)"; "1 set" -> "per 1 set".
String formatKemasan(String? kemasan) {
  final k = (kemasan ?? '').trim();
  if (k.isEmpty) return '';
  final i = k.indexOf(',');
  if (i < 0) return 'per $k';
  final satuan = k.substring(0, i).trim().toLowerCase();
  final isi = k.substring(i + 1).trim();
  return isi.isEmpty ? 'per $satuan' : 'per $satuan ($isi)';
}

/// Nama depan dari nama lengkap.
String namaDepan(String nama) {
  final bagian = nama.trim().split(RegExp(r'\s+'));
  return bagian.isEmpty || bagian.first.isEmpty ? nama : bagian.first;
}
