import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import 'art.dart';

class _NavSpec {
  final String label;
  final String Function(String isi, String garis, String tebal) svg;
  final String warna; // "#RRGGBB" untuk garis ikon
  final Color warnaTeks;
  final Color lembut; // latar pil aktif & isi ikon tidak aktif
  final String lembutHex;

  const _NavSpec(
    this.label,
    this.svg,
    this.warna,
    this.warnaTeks,
    this.lembut,
    this.lembutHex,
  );
}

String _beranda(String i, String g, String t) =>
    Art.navBeranda(isi: i, garis: g, tebal: t);
String _keranjang(String i, String g, String t) =>
    Art.navKeranjang(isi: i, garis: g, tebal: t);
String _transaksi(String i, String g, String t) =>
    Art.navTransaksi(isi: i, garis: g, tebal: t);
String _profil(String i, String g, String t) =>
    Art.navProfil(isi: i, garis: g, tebal: t);

/// Navigasi bawah sesuai desain: pil berwarna pada menu aktif, tiap menu
/// punya warna sendiri (tosca, pink, biru, oranye).
class CandyNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  final int cartCount;

  const CandyNavBar({
    super.key,
    required this.index,
    required this.onTap,
    this.cartCount = 0,
  });

  static const List<_NavSpec> _items = [
    _NavSpec(
      'Beranda',
      _beranda,
      '#0F766E',
      AppColors.teal,
      AppColors.tealLight,
      '#99F6E4',
    ),
    _NavSpec(
      'Keranjang',
      _keranjang,
      '#BE185D',
      AppColors.pinkDark,
      AppColors.pinkHeader,
      '#FBCFE8',
    ),
    _NavSpec(
      'Transaksi',
      _transaksi,
      '#1D4ED8',
      AppColors.blueDark,
      AppColors.blueCard,
      '#BFDBFE',
    ),
    _NavSpec(
      'Profil',
      _profil,
      '#C2410C',
      AppColors.orangeDark,
      AppColors.orangeHeader,
      '#FED7AA',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Garis atas pink dibuat dengan lapisan luar (border + sudut bulat tidak
    // bisa dipakai bersamaan pada border yang tidak seragam).
    return Container(
      padding: const EdgeInsets.only(top: 2),
      decoration: const BoxDecoration(
        color: AppColors.pinkHeader,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: Row(
              children: [
                for (var i = 0; i < _items.length; i++)
                  Expanded(
                    child: _NavItem(
                      spec: _items[i],
                      selected: i == index,
                      badge: i == 1 ? cartCount : 0,
                      onTap: () => onTap(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final _NavSpec spec;
  final bool selected;
  final int badge;
  final VoidCallback onTap;

  const _NavItem({
    required this.spec,
    required this.selected,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final svg = selected
        ? spec.svg('#FFFFFF', spec.warna, '2.2')
        : spec.svg(spec.lembutHex, spec.warna, '2');

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                width: selected ? 48 : 30,
                height: 30,
                decoration: BoxDecoration(
                  color: selected ? spec.lembut : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
                alignment: Alignment.center,
                child: AnimatedScale(
                  scale: selected ? 1.0 : 1.08,
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutBack,
                  child: ArtView(
                    svg,
                    width: selected ? 22 : 24,
                    height: selected ? 22 : 24,
                  ),
                ),
              ),
              if (badge > 0)
                Positioned(
                  right: selected ? -2 : -6,
                  top: -4,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 18),
                    height: 18,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.pink,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Text(
                      badge > 99 ? '99+' : '$badge',
                      style: AppText.nunito(
                        10,
                        weight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: AppText.nunito(
              11,
              weight: selected ? FontWeight.w800 : FontWeight.w700,
              color: selected ? spec.warnaTeks : AppColors.muted,
            ),
            child: Text(spec.label),
          ),
        ],
      ),
    );
  }
}
