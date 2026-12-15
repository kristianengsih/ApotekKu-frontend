import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../models/kategori.dart';
import '../models/obat.dart';
import '../services/product_service.dart';
import '../services/session.dart';
import '../state/cart.dart';
import '../state/home_tabs.dart';
import '../utils/format.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import '../widgets/kategori_style.dart';
import 'produk_detail_screen.dart';

class BerandaTab extends StatefulWidget {
  const BerandaTab({super.key});

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  final TextEditingController _searchController = TextEditingController();

  List<Kategori> _kategori = [];
  List<Obat> _obat = [];
  int? _kategoriTerpilih;
  String _query = '';

  bool _loading = true;
  String? _error;
  Timer? _debounce;

  // Mengabaikan respons lama bila pengguna mengetik cepat.
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _muatSemua();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _muatSemua() async {
    final id = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final hasil = await Future.wait<Object>([
        ProductService.getKategori(),
        ProductService.getObat(q: _query, idKategori: _kategoriTerpilih),
      ]);
      if (!mounted || id != _requestId) return;

      final kategori = hasil[0] as List<Kategori>;
      setState(() {
        _kategori = kategori;
        if (_kategoriTerpilih != null &&
            !kategori.any((k) => k.idKategori == _kategoriTerpilih)) {
          _kategoriTerpilih = null;
        }
        _obat = hasil[1] as List<Obat>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || id != _requestId) return;
      setState(() {
        _error = pesanError(e);
        _loading = false;
      });
    }
  }

  Future<void> _muatObat() async {
    final id = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final obat = await ProductService.getObat(
        q: _query,
        idKategori: _kategoriTerpilih,
      );
      if (!mounted || id != _requestId) return;
      setState(() {
        _obat = obat;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || id != _requestId) return;
      setState(() {
        _error = pesanError(e);
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _query = value.trim();
      _muatObat();
    });
  }

  void _cariSekarang() {
    _debounce?.cancel();
    FocusScope.of(context).unfocus();
    _query = _searchController.text.trim();
    _muatObat();
  }

  void _pilihKategori(int id) {
    HapticFeedback.selectionClick();
    // Menekan kategori yang sama lagi = membatalkan filter.
    _kategoriTerpilih = _kategoriTerpilih == id ? null : id;
    _muatObat();
  }

  void _lihatSemua() {
    _searchController.clear();
    _query = '';
    _kategoriTerpilih = null;
    _muatObat();
  }

  void _tambah(Obat obat) {
    HapticFeedback.lightImpact();
    CartController.instance.tambah(obat);
  }

  void _bukaDetail(Obat obat) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProdukDetailScreen(obat: obat)),
    );
  }

  void _dialogChat() {
    showDialog<void>(
      context: context,
      builder: (ctx) => dialogForm(
        judul: 'Tanya apoteker',
        isi: [
          Bobbing(child: ArtView(Art.maskotKapsul(), width: 96, height: 104)),
          const SizedBox(height: 10),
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

  String get _judulProduk {
    if (_query.isNotEmpty) return 'Hasil pencarian';
    if (_kategoriTerpilih != null) {
      for (final k in _kategori) {
        if (k.idKategori == _kategoriTerpilih) return k.namaKategori;
      }
    }
    return 'Paling disukai';
  }

  @override
  Widget build(BuildContext context) {
    final nama = Session.user?.nama ?? 'Pengguna';

    return Column(
      children: [
        _header(nama),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.teal,
            onRefresh: _muatSemua,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              children: [
                _pintasan(),
                const SizedBox(height: 12),
                _banner(),
                const SizedBox(height: 16),
                Text('Kategori', style: AppText.fredoka(18)),
                const SizedBox(height: 10),
                _kategoriGrid(),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(_judulProduk, style: AppText.fredoka(18)),
                    ),
                    GestureDetector(
                      onTap: _lihatSemua,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 4,
                        ),
                        child: Text(
                          'Lihat semua',
                          style: AppText.nunito(
                            13,
                            weight: FontWeight.w800,
                            color: AppColors.pinkDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                _produk(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _header(String nama) {
    return CandyHeader(
      color: AppColors.teal,
      radius: 36,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
      background: ArtView(Art.hiasanHeader(), width: 390, height: 90),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, ${namaDepan(nama)}! Semoga sehat selalu',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.nunito(14, color: AppColors.tealSoft),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'ApotekKu',
                      style: AppText.fredoka(
                        26,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              CandyCircleButton(
                size: 46,
                color: AppColors.yellow,
                shadow: AppColors.yellowDark,
                onTap: () =>
                    tampilkanSnack(context, 'Belum ada notifikasi baru 🔔'),
                child: ArtView(Art.lonceng(), width: 24, height: 24),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            height: 48,
            padding: const EdgeInsets.only(left: 18, right: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    onSubmitted: (_) => _cariSekarang(),
                    textInputAction: TextInputAction.search,
                    cursorColor: AppColors.pink,
                    style: AppText.nunito(14),
                    decoration: InputDecoration(
                      hintText: 'Cari obat atau vitamin...',
                      hintStyle: AppText.nunito(
                        14,
                        weight: FontWeight.w600,
                        color: const Color(0xFF9A8CB0),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                Pressable(
                  onTap: _cariSekarang,
                  scale: 0.9,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.pink,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: ArtView(Art.cari(), width: 20, height: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pintasan() {
    return ListenableBuilder(
      listenable: CartController.instance,
      builder: (context, _) {
        final n = CartController.instance.totalBarang;
        return Row(
          children: [
            Expanded(
              child: _PintasanTile(
                svg: Art.keranjangMini(),
                judul: 'Keranjang',
                sub: n == 0 ? 'Masih kosong' : '$n produk',
                subColor: AppColors.pinkDeep,
                bg: AppColors.pinkSoft,
                border: AppColors.pinkBorder,
                onTap: () => HomeTabs.pindah(HomeTabs.keranjang),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _PintasanTile(
                svg: Art.struk(),
                judul: 'Transaksi',
                sub: 'Lihat riwayat',
                subColor: AppColors.blueDeep,
                bg: AppColors.blueSoft,
                border: AppColors.blueBorder,
                onTap: () => HomeTabs.pindah(HomeTabs.transaksi),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _banner() {
    return Container(
      height: 104,
      padding: const EdgeInsets.fromLTRB(16, 0, 12, 0),
      decoration: BoxDecoration(
        color: AppColors.orangeBanner,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.orangeBorder, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ada keluhan?\nTanya apoteker!',
                style: AppText.fredoka(
                  19,
                  weight: FontWeight.w700,
                  color: AppColors.orangeDeep,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 6),
              CandyButton(
                label: 'Chat sekarang',
                height: 34,
                fontSize: 13,
                expand: false,
                color: AppColors.orangeDark,
                shadow: AppColors.orangeDeep,
                onPressed: _dialogChat,
              ),
            ],
          ),
          Bobbing(
            amplitude: 4,
            child: ArtView(Art.maskotKapsul(), width: 100, height: 96),
          ),
        ],
      ),
    );
  }

  Widget _kategoriGrid() {
    if (_kategori.isEmpty) {
      if (_loading) {
        return Row(
          children: [
            for (var i = 0; i < 4; i++)
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Skeleton(height: 74, radius: 22),
                ),
              ),
          ],
        );
      }
      return Text(
        'Belum ada kategori',
        style: AppText.nunito(13, color: AppColors.muted),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _kategori.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        mainAxisExtent: 92,
      ),
      itemBuilder: (context, i) {
        final k = _kategori[i];
        final gaya = KategoriStyle.of(k.namaKategori);
        final aktif = _kategoriTerpilih == k.idKategori;

        return FadeSlideIn(
          index: i,
          child: Pressable(
            onTap: () => _pilihKategori(k.idKategori),
            scale: 0.92,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  width: 58,
                  height: 58,
                  transform: Matrix4.translationValues(0, aktif ? 3 : 0, 0),
                  decoration: BoxDecoration(
                    color: gaya.tile,
                    borderRadius: BorderRadius.circular(22),
                    border: aktif
                        ? Border.all(color: AppColors.ink, width: 2.5)
                        : null,
                    boxShadow: flatShadow(gaya.tileShadow, dy: aktif ? 1 : 4),
                  ),
                  alignment: Alignment.center,
                  child: ArtView(gaya.ikonSvg(), width: 44, height: 44),
                ),
                const SizedBox(height: 7),
                Text(
                  k.namaKategori,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppText.nunito(
                    12,
                    weight: FontWeight.w800,
                    color: aktif ? AppColors.pinkDark : AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _produk() {
    if (_loading) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 4,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          mainAxisExtent: 186,
        ),
        itemBuilder: (_, _) => const Skeleton(height: 186, radius: 24),
      );
    }

    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _muatSemua);
    }

    if (_obat.isEmpty) {
      return EmptyView(
        svg: Art.cariKosong(isi: 'none', garis: '#2E1A47'),
        title: _query.isEmpty ? 'Belum ada produk' : 'Obat tidak ditemukan',
        subtitle: _query.isEmpty
            ? 'Produk akan segera tersedia. Tarik layar ke bawah untuk memuat ulang.'
            : 'Coba kata kunci atau kategori lain.',
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _obat.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 186,
      ),
      itemBuilder: (context, i) {
        final o = _obat[i];
        return FadeSlideIn(
          key: ValueKey('obat-${o.idObat}'),
          index: i,
          child: _ProdukCard(
            obat: o,
            onTap: () => _bukaDetail(o),
            onTambah: () => _tambah(o),
          ),
        );
      },
    );
  }
}

class _PintasanTile extends StatelessWidget {
  final String svg;
  final String judul;
  final String sub;
  final Color subColor;
  final Color bg;
  final Color border;
  final VoidCallback onTap;

  const _PintasanTile({
    required this.svg,
    required this.judul,
    required this.sub,
    required this.subColor,
    required this.bg,
    required this.border,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border, width: 2),
        ),
        child: Row(
          children: [
            ArtView(svg, width: 32, height: 32),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    judul,
                    style: AppText.nunito(
                      13,
                      weight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.nunito(11, color: subColor, height: 1.2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProdukCard extends StatelessWidget {
  final Obat obat;
  final VoidCallback onTap;
  final VoidCallback onTambah;

  const _ProdukCard({
    required this.obat,
    required this.onTap,
    required this.onTambah,
  });

  @override
  Widget build(BuildContext context) {
    final gaya = KategoriStyle.of(obat.namaKategori);

    return CandyCard(
      border: gaya.cardBorder,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 66,
            width: double.infinity,
            decoration: BoxDecoration(
              color: gaya.thumb,
              borderRadius: BorderRadius.circular(18),
            ),
            alignment: Alignment.center,
            child: ArtView(gaya.produkSvg(obat.namaObat), height: 56),
          ),
          const SizedBox(height: 4),
          Text(
            obat.namaObat,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppText.nunito(13, weight: FontWeight.w800, height: 1.25),
          ),
          Text(
            obat.kemasan ?? obat.namaKategori ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.nunito(
              12,
              weight: FontWeight.w600,
              color: AppColors.muted,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  formatRupiah(obat.harga),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.fredoka(
                    16,
                    weight: FontWeight.w700,
                    color: AppColors.teal,
                  ),
                ),
              ),
              _TombolTambah(idObat: obat.idObat, onTap: onTambah),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tombol "+" pink; berubah jadi centang sesaat & menampilkan jumlah di keranjang.
class _TombolTambah extends StatefulWidget {
  final int idObat;
  final VoidCallback onTap;

  const _TombolTambah({required this.idObat, required this.onTap});

  @override
  State<_TombolTambah> createState() => _TombolTambahState();
}

class _TombolTambahState extends State<_TombolTambah> {
  bool _baru = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _tekan() {
    widget.onTap();
    setState(() => _baru = true);
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _baru = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartController.instance,
      builder: (context, _) {
        final n = CartController.instance.jumlahDi(widget.idObat);
        return Pressable(
          onTap: _tekan,
          scale: 0.88,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _baru ? AppColors.teal : AppColors.pink,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: ArtView(
                    _baru
                        ? Art.centang(isi: 'none', garis: '#FFFFFF')
                        : Art.tambah(),
                    key: ValueKey(_baru),
                    width: 22,
                    height: 22,
                  ),
                ),
              ),
              if (n > 0)
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 20),
                    height: 20,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.ink, width: 1.5),
                    ),
                    child: Text(
                      '$n',
                      style: AppText.nunito(11, weight: FontWeight.w800),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
