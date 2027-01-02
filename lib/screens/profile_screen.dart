import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/auth_service.dart';
import '../services/session.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import '../widgets/server_settings_dialog.dart';
import 'login_screen.dart';

/// Halaman profil: data akun, edit profil, ubah password, pengaturan, keluar.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    _segarkan();
  }

  // Ambil data terbaru dari server; kalau gagal pakai data tersimpan.
  Future<void> _segarkan() async {
    try {
      await AuthService.getProfile();
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _editProfil() async {
    final berhasil = await showDialog<bool>(
      context: context,
      builder: (_) => const _EditProfilDialog(),
    );
    if (berhasil == true && mounted) {
      setState(() {});
      tampilkanSnack(context, 'Profil berhasil diperbarui');
    }
  }

  Future<void> _ubahPassword() async {
    final berhasil = await showDialog<bool>(
      context: context,
      builder: (_) => const _UbahPasswordDialog(),
    );
    if (berhasil == true && mounted) {
      tampilkanSnack(context, 'Password berhasil diperbarui');
    }
  }

  Future<void> _logout() async {
    final ya = await konfirmasi(
      context,
      judul: 'Keluar dari akun?',
      isi: 'Kamu perlu masuk lagi untuk berbelanja.',
      yaLabel: 'Keluar',
    );
    if (!ya) return;

    await AuthService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Future<void> _hapusAkun() async {
    final berhasil = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _HapusAkunDialog(),
    );
    if (berhasil != true || !mounted) return;
    tampilkanSnack(context, 'Akun berhasil dihapus');
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Session.user;
    final nama = user?.nama ?? '-';

    return Column(
      children: [
        CandyHeader(
          color: AppColors.yellowHeader,
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                Container(
                  width: 84,
                  height: 84,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.ink, width: 3),
                    boxShadow: flatShadow(AppColors.yellowBorder, dy: 5),
                  ),
                  child: Text(
                    nama.trim().isEmpty ? '?' : nama.trim()[0].toUpperCase(),
                    style: AppText.fredoka(
                      38,
                      weight: FontWeight.w700,
                      color: AppColors.pinkDark,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(nama, style: AppText.fredoka(22, weight: FontWeight.w700)),
                Text(
                  user?.email ?? '-',
                  style: AppText.nunito(13, color: AppColors.muted),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.pinkSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Member ApotekKu',
                    style: AppText.nunito(
                      12,
                      weight: FontWeight.w800,
                      color: AppColors.pinkDeep,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            children: [
              FadeSlideIn(
                child: CandyCard(
                  border: AppColors.yellowHeader,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Column(
                    children: [
                      _info('Nama', nama),
                      _info('Email', user?.email ?? '-'),
                      _info('Nomor HP', user?.noHp ?? '-'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FadeSlideIn(
                index: 1,
                child: _menu(
                  Art.pensil(isi: '#FBCFE8'),
                  AppColors.pinkSoft,
                  AppColors.pinkBorder,
                  'Edit Profil',
                  'Ubah nama, email, dan nomor HP',
                  _editProfil,
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                index: 2,
                child: _menu(
                  Art.gembok(isi: '#BFDBFE'),
                  AppColors.blueSoft,
                  AppColors.blueBorder,
                  'Ubah Password',
                  'Perbarui password akunmu',
                  _ubahPassword,
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                index: 3,
                child: _menu(
                  Art.server(isi: '#DDD6FE'),
                  AppColors.purpleSoft,
                  AppColors.purpleBorder,
                  'Pengaturan Server',
                  'Alamat backend aplikasi',
                  () => showServerSettingsDialog(context),
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                index: 4,
                child: _menu(
                  Art.info(isi: '#99F6E4'),
                  AppColors.tealSoft,
                  AppColors.tealMid,
                  'Tentang Aplikasi',
                  'ApotekKu versi 1.0.0',
                  () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'ApotekKu',
                      applicationVersion: '1.0.0',
                      children: [
                        Text(
                          'Aplikasi apotek digital: belanja obat, vitamin, dan alat kesehatan.',
                          style: AppText.nunito(13, weight: FontWeight.w600),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                index: 5,
                child: CandyButton(
                  label: 'Keluar',
                  color: AppColors.pinkDark,
                  shadow: AppColors.pinkDeep,
                  leading: ArtView(
                    Art.keluar(isi: 'none', garis: '#FFFFFF'),
                    width: 22,
                    height: 22,
                  ),
                  onPressed: _logout,
                ),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: _hapusAkun,
                style: TextButton.styleFrom(foregroundColor: AppColors.danger),
                icon: const Icon(Icons.delete_forever),
                label: Text(
                  'Hapus Akun',
                  style: AppText.nunito(
                    14,
                    weight: FontWeight.w800,
                    color: AppColors.danger,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _info(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              nilai,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: AppText.nunito(13.5, weight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menu(
    String ikon,
    Color bg,
    Color border,
    String judul,
    String sub,
    VoidCallback onTap,
  ) {
    return CandyCard(
      border: border,
      color: bg,
      radius: 22,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: ArtView(ikon, width: 22, height: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: AppText.nunito(14, weight: FontWeight.w800)),
                Text(
                  sub,
                  style: AppText.nunito(
                    12,
                    weight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Transform.rotate(
            angle: 3.1416,
            child: ArtView(Art.kembali(), width: 18, height: 18),
          ),
        ],
      ),
    );
  }
}

/// Dialog edit profil (nama, email, no. HP) yang menyimpan ke server.
class _EditProfilDialog extends StatefulWidget {
  const _EditProfilDialog();

  @override
  State<_EditProfilDialog> createState() => _EditProfilDialogState();
}

class _EditProfilDialogState extends State<_EditProfilDialog> {
  late final TextEditingController _nama;
  late final TextEditingController _email;
  late final TextEditingController _hp;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final u = Session.user;
    _nama = TextEditingController(text: u?.nama ?? '');
    _email = TextEditingController(text: u?.email ?? '');
    _hp = TextEditingController(text: u?.noHp ?? '');
  }

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _hp.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final nama = _nama.text.trim();
    final email = _email.text.trim();
    final hp = _hp.text.trim();

    if (nama.isEmpty || email.isEmpty) {
      setState(() => _error = 'Nama dan email harus diisi');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await AuthService.updateProfile(nama: nama, email: email, noHp: hp);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = pesanError(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return dialogForm(
      judul: 'Edit Profil',
      isi: [
        CandyField(
          controller: _nama,
          label: 'Nama lengkap',
          capitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 12),
        CandyField(
          controller: _email,
          label: 'Email',
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        CandyField(
          controller: _hp,
          label: 'Nomor HP',
          keyboardType: TextInputType.phone,
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: AppText.nunito(13, color: AppColors.danger)),
        ],
      ],
      aksi: [
        PillButton(
          label: 'Batal',
          filled: false,
          color: AppColors.muted,
          onPressed: _loading ? null : () => Navigator.pop(context, false),
        ),
        PillButton(
          label: _loading ? 'Menyimpan...' : 'Simpan',
          onPressed: _loading ? null : _simpan,
        ),
      ],
    );
  }
}

/// Dialog ubah password.
class _UbahPasswordDialog extends StatefulWidget {
  const _UbahPasswordDialog();

  @override
  State<_UbahPasswordDialog> createState() => _UbahPasswordDialogState();
}

class _UbahPasswordDialogState extends State<_UbahPasswordDialog> {
  final _lama = TextEditingController();
  final _baru = TextEditingController();
  final _konfirmasi = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _lama.dispose();
    _baru.dispose();
    _konfirmasi.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_lama.text.isEmpty || _baru.text.isEmpty || _konfirmasi.text.isEmpty) {
      setState(() => _error = 'Semua kolom harus diisi');
      return;
    }
    if (_baru.text.length < 6) {
      setState(() => _error = 'Password baru minimal 6 karakter');
      return;
    }
    if (_baru.text != _konfirmasi.text) {
      setState(() => _error = 'Konfirmasi password tidak sama');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await AuthService.updatePassword(_lama.text, _baru.text);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = pesanError(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return dialogForm(
      judul: 'Ubah Password',
      isi: [
        CandyField(controller: _lama, label: 'Password lama', obscure: true),
        const SizedBox(height: 12),
        CandyField(controller: _baru, label: 'Password baru', obscure: true),
        const SizedBox(height: 12),
        CandyField(
          controller: _konfirmasi,
          label: 'Ulangi password baru',
          obscure: true,
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: AppText.nunito(13, color: AppColors.danger)),
        ],
      ],
      aksi: [
        PillButton(
          label: 'Batal',
          filled: false,
          color: AppColors.muted,
          onPressed: _loading ? null : () => Navigator.pop(context, false),
        ),
        PillButton(
          label: _loading ? 'Menyimpan...' : 'Simpan',
          onPressed: _loading ? null : _simpan,
        ),
      ],
    );
  }
}

/// Konfirmasi hapus akun dengan password.
class _HapusAkunDialog extends StatefulWidget {
  const _HapusAkunDialog();

  @override
  State<_HapusAkunDialog> createState() => _HapusAkunDialogState();
}

class _HapusAkunDialogState extends State<_HapusAkunDialog> {
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _hapus() async {
    if (_password.text.isEmpty) {
      setState(() => _error = 'Password harus diisi');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await AuthService.hapusAkun(_password.text);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = pesanError(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return dialogForm(
      judul: 'Hapus Akun',
      isi: [
        const Icon(Icons.delete_forever, color: AppColors.danger, size: 56),
        const SizedBox(height: 8),
        Text(
          'Akun dan seluruh riwayat transaksimu akan dihapus permanen. '
          'Masukkan password untuk melanjutkan.',
          textAlign: TextAlign.center,
          style: AppText.nunito(13, color: AppColors.muted),
        ),
        const SizedBox(height: 12),
        CandyField(controller: _password, label: 'Password', obscure: true),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: AppText.nunito(13, color: AppColors.danger)),
        ],
      ],
      aksi: [
        PillButton(
          label: 'Batal',
          filled: false,
          color: AppColors.muted,
          onPressed: _loading ? null : () => Navigator.pop(context, false),
        ),
        PillButton(
          label: _loading ? 'Menghapus...' : 'Hapus',
          color: AppColors.danger,
          onPressed: _loading ? null : _hapus,
        ),
      ],
    );
  }
}
