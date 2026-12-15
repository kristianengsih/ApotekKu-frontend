import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../models/obat.dart';
import '../services/favorit_service.dart';
import '../state/cart.dart';
import '../state/home_tabs.dart';
import '../utils/format.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import '../widgets/kategori_style.dart';

/// Halaman "Detail Produk" sesuai desain.
class ProdukDetailScreen extends StatefulWidget {
  final Obat obat;

  const ProdukDetailScreen({super.key, required this.obat});

  @override
  State<ProdukDetailScreen> createState() => _ProdukDetailScreenState();
}

class _ProdukDetailScreenState extends State<ProdukDetailScreen> {
  bool _favorit = false;
  bool _baruDitambah = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    FavoritService.muat().then((set) {
      if (mounted) setState(() => _favorit = set.contains(widget.obat.idObat));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _ubahFavorit() async {
    HapticFeedback.selectionClick();
    final status = await FavoritService.ubah(widget.obat.idObat);
    if (!mounted) return;
    setState(() => _favorit = status);
    tampilkanSnack(
      context,
      status ? 'Disimpan ke favorit 💖' : 'Dihapus dari favorit',
    );
  }

  void _tambah() {
    HapticFeedback.mediumImpact();
    CartController.instance.tambah(widget.obat);
    setState(() => _baruDitambah = true);
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 1300), () {
      if (mounted) setState(() => _baruDitambah = false);
    });
    tampilkanSnack(
      context,
      '${widget.obat.namaObat} masuk keranjang',
      aksi: SnackBarAction(
        label: 'LIHAT',
        textColor: AppColors.yellow,
        onPressed: () {
          HomeTabs.pindah(HomeTabs.keranjang);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _dialogChat() {
    showDialog<void>(
      context: context,
      builder: (ctx) => dialogForm(
        judul: 'Tanya apoteker',
        isi: [
          Text(
            'Fitur chat dengan apoteker segera hadir. Untuk keluhan mendesak, '
            'silakan hubungi apotek atau dokter terdekat.',
            textAlign: TextAlign.center,
            style: AppText.nunito(
              14,
              weight: FontWeight.w600,
              color: AppColors.muted,
              height: 1.45,
            ),
          ),
        ],
        aksi: [
          PillButton(label: 'Mengerti', onPressed: () => Navigator.pop(ctx)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.obat;
    final gaya = KategoriStyle.of(o.namaKategori);
    final kemasan = formatKemasan(o.kemasan);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          CandyHeader(
            color: gaya.hero,
            radius: 48,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CandyCircleButton(
                      shadow: gaya.tileShadow,
                      onTap: () => Navigator.pop(context),
                      child: ArtView(Art.kembali(), width: 22, height: 22),
                    ),
                    Text('Detail Produk', style: AppText.fredoka(18)),
                    CandyCircleButton(
                      shadow: gaya.tileShadow,
                      onTap: _ubahFavorit,
                      child: AnimatedScale(
                        scale: _favorit ? 1.15 : 1,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutBack,
                        child: ArtView(
                          Art.hati(isi: _favorit ? '#FB7185' : '#FFFFFF'),
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Bobbing(
                  amplitude: 5,
                  child: ArtView(gaya.adeganSvg(), width: 330, height: 188),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: FadeSlideIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.greenSoft,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${o.namaKategori ?? 'Produk'} · Stok tersedia',
                        style: AppText.nunito(
                          12,
                          weight: FontWeight.w800,
                          color: AppColors.greenDark,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      o.namaObat,
                      style: AppText.fredoka(
                        26,
                        weight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          formatRupiah(o.harga),
                          style: AppText.fredoka(
                            24,
                            weight: FontWeight.w700,
                            color: AppColors.pinkDark,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            kemasan,
                            style: AppText.nunito(13, color: AppColors.muted),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _Fitur(
                            label: 'Terverifikasi',
                            bg: AppColors.tealSoft,
                            border: AppColors.tealMid,
                            ikon: Art.perisai(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _Fitur(
                            label: 'Bayar mudah',
                            bg: const Color(0xFFFFEDD5),
                            border: AppColors.orangeBorder,
                            ikon: Art.kartu(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _Fitur(
                            label: 'Tanya apoteker',
                            bg: AppColors.purpleSoft,
                            border: const Color(0xFFC4B5FD),
                            ikon: Art.obrolan(),
                            onTap: _dialogChat,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Deskripsi', style: AppText.fredoka(18)),
                    const SizedBox(height: 4),
                    Text(
                      o.deskripsi ?? 'Belum ada deskripsi untuk produk ini.',
                      style: AppText.nunito(
                        14,
                        weight: FontWeight.w600,
                        color: AppColors.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.yellowSoft,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppColors.yellowBorder,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          ArtView(Art.peringatan(), width: 34, height: 34),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Baca aturan pakai pada kemasan. Konsultasikan dengan apoteker atau dokter bila keluhan berlanjut.',
                              style: AppText.nunito(
                                13,
                                color: const Color(0xFF713F12),
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
              child: Row(
                children: [
                  CandyCircleButton(
                    size: 54,
                    color: AppColors.purpleBorder,
                    shadow: AppColors.purpleMid,
                    onTap: _dialogChat,
                    child: ArtView(Art.obrolan(), width: 26, height: 26),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CandyButton(
                      label: _baruDitambah
                          ? 'Ditambahkan! ✓'
                          : 'Tambah ke Keranjang',
                      color: _baruDitambah
                          ? AppColors.pinkDark
                          : AppColors.teal,
                      shadow: _baruDitambah
                          ? AppColors.pinkDeep
                          : AppColors.tealDark,
                      onPressed: _tambah,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Fitur extends StatelessWidget {
  final String label;
  final Color bg;
  final Color border;
  final String ikon;
  final VoidCallback? onTap;

  const _Fitur({
    required this.label,
    required this.bg,
    required this.border,
    required this.ikon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: border, width: 2),
        ),
        child: Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: ArtView(ikon, width: 24, height: 24),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.nunito(12, weight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
