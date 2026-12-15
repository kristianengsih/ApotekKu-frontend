import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../models/transaksi.dart';
import '../utils/format.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';

/// Struk transaksi (satu transaksi), bergaya kuitansi.
class TransaksiDetailScreen extends StatelessWidget {
  final Transaksi transaksi;

  const TransaksiDetailScreen({super.key, required this.transaksi});

  @override
  Widget build(BuildContext context) {
    final t = transaksi;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          CandyHeader(
            color: AppColors.orangeHeader,
            child: Row(
              children: [
                CandyCircleButton(
                  shadow: AppColors.orangeBorder,
                  onTap: () => Navigator.pop(context),
                  child: ArtView(Art.kembali(), width: 22, height: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Transaksi #${t.idTransaksi}',
                        style: AppText.fredoka(22, weight: FontWeight.w700),
                      ),
                      Text(
                        formatTanggalPendek(t.tanggal),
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
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              children: [
                FadeSlideIn(
                  child: CandyCard(
                    border: AppColors.blueBorder,
                    radius: 26,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        _baris('Status', t.status, warna: AppColors.teal),
                        _baris('Metode bayar', t.metodePembayaran),
                        _baris('Jumlah barang', '${t.totalBarang}'),
                        const SizedBox(height: 10),
                        const DotLine(color: AppColors.blueBorder),
                        const SizedBox(height: 12),
                        for (final item in t.items)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.namaObat,
                                        style: AppText.nunito(
                                          14,
                                          weight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        '${item.jumlah} × ${formatRupiah(item.hargaSatuan)}',
                                        style: AppText.nunito(
                                          12,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  formatRupiah(item.subtotal),
                                  style: AppText.nunito(
                                    14,
                                    weight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 8),
                        const DotLine(color: AppColors.blueBorder),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total',
                              style: AppText.fredoka(
                                18,
                                weight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              formatRupiah(t.totalHarga),
                              style: AppText.fredoka(
                                20,
                                weight: FontWeight.w700,
                                color: AppColors.pinkDark,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    'Terima kasih sudah berbelanja di ApotekKu 💚',
                    style: AppText.nunito(
                      12.5,
                      weight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _baris(String label, String nilai, {Color? warna}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppText.nunito(
              13,
              weight: FontWeight.w600,
              color: AppColors.muted,
            ),
          ),
          Flexible(
            child: Text(
              nilai,
              textAlign: TextAlign.right,
              style: AppText.nunito(
                13.5,
                weight: FontWeight.w800,
                color: warna ?? AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
