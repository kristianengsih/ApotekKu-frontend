import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/api_client.dart';
import 'candy.dart';
import 'common.dart';

/// Dialog untuk mengganti alamat server backend tanpa build ulang aplikasi.
/// Berguna saat memakai HP asli (isi dengan IP komputer, mis. 192.168.1.10:8080).
Future<void> showServerSettingsDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _ServerSettingsDialog(),
  );
}

class _ServerSettingsDialog extends StatefulWidget {
  const _ServerSettingsDialog();

  @override
  State<_ServerSettingsDialog> createState() => _ServerSettingsDialogState();
}

class _ServerSettingsDialogState extends State<_ServerSettingsDialog> {
  late final TextEditingController _controller;
  bool _testing = false;
  String? _hasilTes;
  bool? _tesOk;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: ApiConfig.baseUrl);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _tes() async {
    if (!ApiConfig.isValid(_controller.text)) {
      setState(() {
        _tesOk = false;
        _hasilTes = 'Alamat tidak valid';
      });
      return;
    }
    setState(() {
      _testing = true;
      _hasilTes = null;
    });
    final ok = await ApiClient.ping(ApiConfig.normalize(_controller.text));
    if (!mounted) return;
    setState(() {
      _testing = false;
      _tesOk = ok;
      _hasilTes = ok ? 'Terhubung ke server' : 'Server tidak dapat dihubungi';
    });
  }

  Future<void> _simpan() async {
    if (!ApiConfig.isValid(_controller.text)) {
      setState(() {
        _tesOk = false;
        _hasilTes = 'Alamat tidak valid';
      });
      return;
    }
    await ApiConfig.setBaseUrl(_controller.text);
    if (!mounted) return;
    Navigator.pop(context);
    tampilkanSnack(context, 'Alamat server disimpan: ${ApiConfig.baseUrl}');
  }

  Future<void> _reset() async {
    await ApiConfig.reset();
    if (!mounted) return;
    setState(() {
      _controller.text = ApiConfig.baseUrl;
      _tesOk = null;
      _hasilTes = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return dialogForm(
      judul: 'Pengaturan Server',
      isi: [
        Text(
          'Alamat backend ApotekKu.\n'
          '• Emulator Android: http://10.0.2.2:8080\n'
          '• HP asli: http://IP-KOMPUTER:8080',
          style: AppText.nunito(
            12.5,
            weight: FontWeight.w600,
            color: AppColors.muted,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),
        CandyField(
          controller: _controller,
          label: 'Alamat server',
          keyboardType: TextInputType.url,
        ),
        if (_hasilTes != null) ...[
          const SizedBox(height: 10),
          Text(
            _hasilTes!,
            style: AppText.nunito(
              13,
              weight: FontWeight.w800,
              color: _tesOk == true ? AppColors.teal : AppColors.danger,
            ),
          ),
        ],
      ],
      aksi: [
        PillButton(
          label: 'Bawaan',
          filled: false,
          color: AppColors.muted,
          onPressed: _reset,
        ),
        PillButton(
          label: _testing ? 'Menguji...' : 'Tes',
          filled: false,
          color: AppColors.blueDark,
          onPressed: _testing ? null : _tes,
        ),
        PillButton(label: 'Simpan', color: AppColors.teal, onPressed: _simpan),
      ],
    );
  }
}
