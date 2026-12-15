import 'package:flutter/material.dart';

import 'config/api_config.dart';
import 'config/app_colors.dart';
import 'config/app_text.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'services/api_client.dart';
import 'services/session.dart';
import 'state/cart.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Muat alamat server & sesi login yang tersimpan sebelum UI tampil.
  await ApiConfig.load();
  await Session.load();

  // Token kedaluwarsa (24 jam) -> kembali ke halaman login.
  ApiClient.onUnauthorized = _sesiBerakhir;

  runApp(const ApotekKuApp());
}

void _sesiBerakhir() {
  final nav = navigatorKey.currentState;
  if (nav == null) return;

  CartController.instance.kosongkan();
  messengerKey.currentState?.showSnackBar(
    const SnackBar(content: Text('Sesi berakhir, silakan login kembali')),
  );
  nav.pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginScreen()),
    (route) => false,
  );
}

class ApotekKuApp extends StatelessWidget {
  const ApotekKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ApotekKu',
      navigatorKey: navigatorKey,
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Nunito',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.teal)
            .copyWith(primary: AppColors.teal),
        scaffoldBackgroundColor: AppColors.bg,
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.ink,
          contentTextStyle: AppText.nunito(
            13.5,
            weight: FontWeight.w700,
            color: Colors.white,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
