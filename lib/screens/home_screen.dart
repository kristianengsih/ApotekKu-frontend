import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../state/cart.dart';
import '../state/home_tabs.dart';
import '../widgets/candy_nav.dart';
import 'beranda_tab.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'riwayat_screen.dart';

/// Halaman utama: Beranda - Keranjang - Transaksi - Profil.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  // Dinaikkan agar tab Transaksi memuat ulang setiap dibuka.
  int _riwayatVersion = 0;

  @override
  void initState() {
    super.initState();
    HomeTabs.request.addListener(_onTabRequest);
  }

  @override
  void dispose() {
    HomeTabs.request.removeListener(_onTabRequest);
    super.dispose();
  }

  void _onTabRequest() => _pilih(HomeTabs.request.value.index);

  void _pilih(int i) {
    setState(() {
      _index = i;
      if (i == HomeTabs.transaksi) _riwayatVersion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // IndexedStack menjaga state tiap tab (mis. teks pencarian di Beranda).
    final halaman = <Widget>[
      const BerandaTab(),
      const CartScreen(),
      RiwayatScreen(key: ValueKey(_riwayatVersion)),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: IndexedStack(index: _index, children: halaman),
      bottomNavigationBar: ListenableBuilder(
        listenable: CartController.instance,
        builder: (context, _) => CandyNavBar(
          index: _index,
          onTap: _pilih,
          cartCount: CartController.instance.totalBarang,
        ),
      ),
    );
  }
}
