import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../models/transaksi.dart';
import '../services/transaksi_service.dart';
import '../state/cart.dart';
import '../state/home_tabs.dart';
import '../utils/format.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import '../widgets/kategori_style.dart';
import 'transaksi_detail_screen.dart';

/// Halaman "Keranjang" sesuai desain.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const List<String> _metode = ['QRIS', 'Transfer bank', 'E-wallet'];

  final cart = CartController.instance;
  String _metodeTerpilih = _metode.first;
  bool _loading = false;

  Future<void> _checkout() async {
    if (_loading || cart.isEmpty) return;

    final ok = await konfirmasi(
      context,
      judul: 'Konfirmasi pesanan',
      isi: 'Bayar ${formatRupiah(cart.totalHarga)} dengan $_metodeTerpilih?',
      yaLabel: 'Bayar',
    );
    if (!ok || !mounted) return;

    setState(() => _loading = true);

    try {
      final Transaksi trx = await TransaksiService.checkout(
        metodePembayaran: _metodeTerpilih,
        items: cart.items,
      );
      HapticFeedback.mediumImpact();
      cart.kosongkan();
      if (!mounted) return;
      setState(() => _loading = false);
      await _dialogBerhasil(trx);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      tampilkanSnack(context, pesanError(e));
    }
  }

  Future<void> _dialogBerhasil(Transaksi trx) async {
    final lihat = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: const BorderSide(color: AppColors.greenSoft, width: 2),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 800),
              curve: Curves.elasticOut,
              builder: (context, v, child) =>
                  Transform.scale(scale: v.clamp(0.0, 1.2), child: child),
              child: Bobbing(
                child: ArtView(Art.maskotKapsul(), width: 110, height: 118),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Yeay, berhasil!',
              style: AppText.fredoka(
                24,
                weight: FontWeight.w700,
                color: AppColors.teal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Transaksi #${trx.idTransaksi} · ${trx.metodePembayaran}',
              style: AppText.nunito(13, color: AppColors.muted),
            ),
            const SizedBox(height: 10),
            Text(
              formatRupiah(trx.totalHarga),
              style: AppText.fredoka(
                28,
                weight: FontWeight.w700,
                color: AppColors.pinkDark,
              ),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
        actions: [
          PillButton(
            label: 'Tutup',
            filled: false,
            color: AppColors.muted,
            onPressed: () => Navigator.pop(ctx, false),
          ),
          PillButton(
            label: 'Lihat struk',
            color: AppColors.teal,
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );

    if (!mounted) return;
    if (lihat == true) {
      HomeTabs.pindah(HomeTabs.transaksi);
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TransaksiDetailScreen(transaksi: trx),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final items = cart.items;
        return Column(
          children: [
            _header(),
            Expanded(child: items.isEmpty ? _kosong() : _isi(items)),
            if (items.isNotEmpty) _tombolCheckout(),
          ],
        );
      },
    );
  }

  Widget _header() {
    return CandyHeader(
      color: AppColors.pinkHeader,
      child: Row(
        children: [
          CandyCircleButton(
            shadow: AppColors.pinkMid,
            onTap: () => HomeTabs.pindah(HomeTabs.beranda),
            child: ArtView(Art.kembali(), width: 22, height: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cart.isEmpty
                      ? 'Keranjang'
                      : 'Keranjang (${cart.items.length})',
                  style: AppText.fredoka(22, weight: FontWeight.w700),
                ),
                Text(
                  'Cek lalu checkout, ya!',
                  style: AppText.nunito(13, color: AppColors.pinkDeep),
                ),
              ],
            ),
          ),
          Bobbing(
            amplitude: 4,
            child: ArtView(Art.maskotKeranjang(), width: 76, height: 72),
          ),
        ],
      ),
    );
  }

  Widget _kosong() {
    return EmptyView(
      svg: Art.maskotKeranjang(),
      title: 'Keranjangmu masih kosong',
      subtitle: 'Yuk, pilih obat dan kebutuhan sehatmu dulu!',
      action: SizedBox(
        width: 220,
        child: CandyButton(
          label: 'Belanja sekarang',
          onPressed: () => HomeTabs.pindah(HomeTabs.beranda),
        ),
      ),
    );
  }

  Widget _isi(List<CartItem> items) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: FadeSlideIn(
              key: ValueKey('cart-${items[i].obat.idObat}'),
              index: i,
              child: _itemTile(items[i]),
            ),
          ),
        const SizedBox(height: 4),
        Pressable(
          onTap: () => HomeTabs.pindah(HomeTabs.beranda),
          child: DashedBox(
            color: AppColors.teal,
            radius: 999,
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Center(
              child: Text(
                '+ Tambah produk lain',
                style: AppText.nunito(
                  13,
                  weight: FontWeight.w800,
                  color: AppColors.teal,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text('Metode pembayaran', style: AppText.fredoka(16)),
        const SizedBox(height: 8),
        for (final m in _metode)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _opsiBayar(m),
          ),
        const SizedBox(height: 8),
        DashedBox(
          color: AppColors.pinkBorder,
          background: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppText.fredoka(18, weight: FontWeight.w700),
              ),
              CountUpText(
                value: cart.totalHarga,
                formatter: formatRupiah,
                style: AppText.fredoka(
                  18,
                  weight: FontWeight.w700,
                  color: AppColors.pinkDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _itemTile(CartItem item) {
    final gaya = KategoriStyle.of(item.obat.namaKategori);
    final svg = item.obat.namaObat.toLowerCase().contains('masker')
        ? Art.masker()
        : gaya.ikonSvg(obatTop: gaya.shadowHex);

    return Dismissible(
      key: ValueKey('dismiss-${item.obat.idObat}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        decoration: BoxDecoration(
          color: AppColors.danger,
          borderRadius: BorderRadius.circular(22),
        ),
        child: ArtView(
          Art.sampah(isi: 'none', garis: '#FFFFFF'),
          width: 28,
          height: 28,
        ),
      ),
      onDismissed: (_) {
        final obat = item.obat;
        final jumlah = item.jumlah;
        cart.hapus(obat.idObat);
        tampilkanSnack(
          context,
          '${obat.namaObat} dihapus',
          aksi: SnackBarAction(
            label: 'URUNGKAN',
            textColor: AppColors.yellow,
            onPressed: () => cart.tambah(obat, jumlah: jumlah),
          ),
        );
      },
      child: CandyCard(
        border: gaya.cardBorder,
        radius: 22,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: gaya.thumb,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: ArtView(svg, width: 42, height: 42),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.obat.namaObat,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.nunito(14, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatRupiah(item.obat.harga),
                    style: AppText.fredoka(15, color: AppColors.teal),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: gaya.thumb,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _mini(
                    item.jumlah <= 1 ? Art.sampah(isi: 'none') : Art.kurang(),
                    () => cart.ubahJumlah(item.obat.idObat, item.jumlah - 1),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    transitionBuilder: (c, a) =>
                        ScaleTransition(scale: a, child: c),
                    child: Text(
                      '${item.jumlah}×',
                      key: ValueKey(item.jumlah),
                      style: AppText.nunito(13, weight: FontWeight.w800),
                    ),
                  ),
                  _mini(
                    Art.tambahGelap(),
                    () => cart.ubahJumlah(item.obat.idObat, item.jumlah + 1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mini(String svg, VoidCallback onTap) {
    return Pressable(
      onTap: onTap,
      scale: 0.8,
      child: SizedBox(
        width: 32,
        height: 34,
        child: Center(child: ArtView(svg, width: 15, height: 15)),
      ),
    );
  }

  Widget _opsiBayar(String nama) {
    final aktif = _metodeTerpilih == nama;
    return Pressable(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _metodeTerpilih = nama);
      },
      scale: 0.98,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: aktif ? AppColors.purpleSoft : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: aktif ? AppColors.purple : AppColors.purpleBorder,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: aktif ? AppColors.purple : AppColors.purpleBorder,
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: aktif ? 8 : 0,
                height: aktif ? 8 : 0,
                decoration: const BoxDecoration(
                  color: AppColors.purple,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(nama, style: AppText.nunito(13, weight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  Widget _tombolCheckout() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: CandyButton(
          label: 'Checkout · ${formatRupiah(cart.totalHarga)}',
          color: AppColors.pinkDark,
          shadow: AppColors.pinkDeep,
          loading: _loading,
          onPressed: _checkout,
        ),
      ),
    );
  }
}
