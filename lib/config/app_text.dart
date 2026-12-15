import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Gaya teks sesuai desain:
///  - Fredoka : judul, harga, tombol (bulat & ceria)
///  - Nunito  : teks biasa
/// Font ada di assets/fonts (didaftarkan di pubspec.yaml).
class AppText {
  AppText._();

  static TextStyle fredoka(
    double size, {
    FontWeight weight = FontWeight.w600,
    Color color = AppColors.ink,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Fredoka',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
    );
  }

  static TextStyle nunito(
    double size, {
    FontWeight weight = FontWeight.w700,
    Color color = AppColors.ink,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Nunito',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
    );
  }
}
