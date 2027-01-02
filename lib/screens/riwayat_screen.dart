import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../models/transaksi.dart';
import '../services/product_service.dart';
import '../services/transaksi_service.dart';
import '../state/cart.dart';
import '../state/home_tabs.dart';
import '../utils/format.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import 'transaksi_detail_screen.dart';

class _Nada {
  final Color border;
  final Color tombol;
  final bool terisi;
  final Color teksTombol;

  const _Nada(this.border, this.tombol, this.terisi, this.teksTombol);
}

/// Halaman "Riwayat Transaksi" sesuai desain.
class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  // Warna kartu bergantian seperti pada desain.
  static const List<_Nada> _nada = [
    _Nada(AppColors.blueBorder, AppColors.teal, true, Colors.white),
    _Nada(AppColors.greenSoft, AppColors.teal, false, AppColors.teal),
    _Nada(
      AppColors.purpleBorder,
      AppColors.purple,
      false,
      AppColors.purpleDark,
    ),
  ];

  List<Transaksi> _data = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await TransaksiService.getRiwayat();
      if (!mounted) return;
      setState(() {
        _data = data;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = pesanError(e);
        _loading = false;
      });
    }
  }

  // Hapus: minta konfirmasi dulu, lalu buang kartu dari daftar.
  Future<void> _hapus(Transaksi t) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_forever, color: Colors.red, size: 48),
        title: const Text('Hapus transaksi?'),
        content: Text(
          'Transaksi #${t.idTransaksi} akan dihapus permanen dari riwayat.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton.icon(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;

    try {
      await TransaksiService.hapus(t.idTransaksi);
      if (!mounted) return;
      setState(() {
        _data.removeWhere((x) => x.idTransaksi == t.idTransaksi);
      });
      tampilkanSnack(context, 'Transaksi berhasil dihapus');
    } catch (e) {
      if (!mounted) return;
      tampilkanSnack(context, pesanError(e));
    }
  }

  // "Beli lagi": masukkan semua barang transaksi ini ke keranjang.
  Future<void> _beliLagi(Transaksi t) async {
    try {
      final katalog = await ProductService.getObat();
      var masuk = 0;
      for (final item in t.items) {
        for (final o in katalog) {
          if (o.idObat == item.idObat) {
            CartController.instance.tambah(o, jumlah: item.jumlah);
            masuk++;
            break;
          }
        }
      }
      if (!mounted) return;
      if (masuk == 0) {
        tampilkanSnack(
          context,
          'Produk pada transaksi ini sudah tidak tersedia',
        );
        return;
      }
      if (masuk < t.items.length) {
        tampilkanSnack(context, 'Sebagian produk sudah tidak tersedia');
      }
      HomeTabs.pindah(HomeTabs.keranjang);
    } catch (e) {
      if (!mounted) return;
      tampilkanSnack(context, pesanError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CandyHeader(
          color: AppColors.orangeHeader,
          child: Row(
            children: [
              CandyCircleButton(
                shadow: AppColors.orangeBorder,
                onTap: () => HomeTabs.pindah(HomeTabs.beranda),
                child: ArtView(Art.kembali(), width: 22, height: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Riwayat Transaksi',
                      style: AppText.fredoka(22, weight: FontWeight.w700),
                    ),
                    Text(
                      'Semua belanja sehatmu',
                      style: AppText.nunito(13, color: AppColors.orangeDeep),
                    ),
                  ],
                ),
              ),
              Bobbing(
                amplitude: 4,
                child: ArtView(Art.maskotStruk(), width: 64, height: 64),
              ),
            ],
          ),
        ),
        Expanded(child: _body()),
      ],
    );
  }

  Widget _body() {
    if (_loading) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
        children: [
          for (var i = 0; i < 3; i++)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Skeleton(height: 138, radius: 24),
            ),
        ],
      );
    }
    if (_error != null) return ErrorView(message: _error!, onRetry: _muat);

    if (_data.isEmpty) {
      return EmptyView(
        svg: Art.maskotStruk(),
        title: 'Belum ada transaksi',
        subtitle: 'Pesanan yang sudah dibayar akan muncul di sini.',
        action: SizedBox(
          width: 220,
          child: CandyButton(
            label: 'Mulai belanja',
            onPressed: () => HomeTabs.pindah(HomeTabs.beranda),
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.teal,
      onRefresh: _muat,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
        itemCount: _data.length,
        itemBuilder: (context, i) {
          final t = _data[i];
          final n = _nada[i % _nada.length];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            // key: supaya state animasi tidak tertukar setelah ada yang dihapus.
            key: ValueKey(t.idTransaksi),
            child: FadeSlideIn(index: i, child: _kartu(t, n)),
          );
        },
      ),
    );
  }

  Widget _kartu(Transaksi t, _Nada n) {
    final pertama = t.items.isEmpty
        ? 'Transaksi #${t.idTransaksi}'
        : t.items.first.namaObat;
    final sisa = t.items.length > 1
        ? '+${t.items.length - 1} produk lainnya'
        : '${t.items.length} produk';

    return CandyCard(
      border: n.border,
      padding: const EdgeInsets.all(14),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => TransaksiDetailScreen(transaksi: t)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatTanggalPendek(t.tanggal),
                style: AppText.nunito(12, color: AppColors.muted),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  t.status,
                  style: AppText.nunito(
                    12,
                    weight: FontWeight.w800,
                    color: AppColors.greenDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            pertama,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.nunito(14, weight: FontWeight.w800),
          ),
          Text(sisa, style: AppText.nunito(12, color: AppColors.muted)),
          const SizedBox(height: 10),
          DotLine(color: n.border),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatRupiah(t.totalHarga),
                style: AppText.fredoka(17, weight: FontWeight.w700),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Hapus transaksi',
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _hapus(t),
                  ),
                  const SizedBox(width: 4),
                  PillButton(
                    label: 'Beli lagi',
                    color: n.tombol,
                    filled: n.terisi,
                    textColor: n.teksTombol,
                    onPressed: () => _beliLagi(t),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
