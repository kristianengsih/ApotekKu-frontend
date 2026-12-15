import 'package:flutter/material.dart';

import '../services/session.dart';
import 'home_screen.dart';
import 'login_screen.dart';

/// Halaman pertama setelah splash: sudah login -> beranda, belum -> login.
Widget halamanUtamaSesi() {
  if (!Session.isLoggedIn || Session.user == null) return const LoginScreen();
  return const HomeScreen();
}

/// Transisi memudar untuk pindah antar "dunia" (splash/login/beranda).
Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 450),
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

/// Masuk ke beranda dan buang semua halaman sebelumnya.
void bukaHalamanUtama(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    fadeRoute(halamanUtamaSesi()),
    (route) => false,
  );
}
