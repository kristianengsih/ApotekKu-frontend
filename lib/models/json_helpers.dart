// Fungsi bantu untuk membaca JSON dari server dengan toleran terhadap tipe
// (angka bisa datang sebagai int, double, atau String).

int asInt(dynamic v) {
  if (v is int) return v;
  if (v is num) return v.toInt();
  return int.tryParse('$v') ?? 0;
}

double asDouble(dynamic v) {
  if (v is num) return v.toDouble();
  return double.tryParse('$v') ?? 0;
}

String asString(dynamic v) => v == null ? '' : v.toString();

/// null atau string kosong -> null.
String? asNullableString(dynamic v) {
  if (v == null) return null;
  final s = v.toString();
  return s.isEmpty ? null : s;
}
