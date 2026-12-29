import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _hp = TextEditingController();
  final _password = TextEditingController();
  final _konfirmasi = TextEditingController();

  bool _lihatPassword = false;
  bool _loading = false;

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _hp.dispose();
    _password.dispose();
    _konfirmasi.dispose();
    super.dispose();
  }

  // Kekuatan password 0..1 untuk indikator.
  double get _kekuatan {
    final p = _password.text;
    if (p.isEmpty) return 0;
    var skor = 0.0;
    if (p.length >= 6) skor += 0.34;
    if (p.length >= 9) skor += 0.22;
    if (RegExp(r'[0-9]').hasMatch(p) && RegExp(r'[A-Za-z]').hasMatch(p)) {
      skor += 0.22;
    }
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p) || RegExp(r'[A-Z]').hasMatch(p)) {
      skor += 0.22;
    }
    return skor.clamp(0.1, 1.0);
  }

  Future<void> _daftar() async {
    if (_loading) return;

    final nama = _nama.text.trim();
    final email = _email.text.trim().toLowerCase();
    final hp = _hp.text.trim();
    final password = _password.text;

    if (nama.isEmpty || email.isEmpty || hp.isEmpty || password.isEmpty) {
      tampilkanSnack(context, 'Semua kolom harus diisi');
      return;
    }
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      tampilkanSnack(context, 'Format email tidak valid');
      return;
    }
    if (!RegExp(r'^[0-9+\-\s]{8,20}$').hasMatch(hp)) {
      tampilkanSnack(context, 'Nomor HP tidak valid (8-20 digit)');
      return;
    }
    if (password.length < 6) {
      tampilkanSnack(context, 'Password minimal 6 karakter');
      return;
    }
    if (password != _konfirmasi.text) {
      tampilkanSnack(context, 'Konfirmasi password tidak sama');
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    try {
      await AuthService.register(
        nama: nama,
        email: email,
        noHp: hp,
        password: password,
      );
      if (!mounted) return;

      tampilkanSnack(context, 'Registrasi berhasil! Silakan masuk.');
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen(initialEmail: email)),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      tampilkanSnack(context, pesanError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final kekuatan = _kekuatan;
    final warna = kekuatan < 0.4
        ? AppColors.danger
        : (kekuatan < 0.75 ? AppColors.yellowDark : AppColors.teal);
    final label = kekuatan == 0
        ? ''
        : (kekuatan < 0.4 ? 'Lemah' : (kekuatan < 0.75 ? 'Cukup' : 'Kuat'));

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CandyHeader(
              color: AppColors.pinkHeader,
              child: Row(
                children: [
                  CandyCircleButton(
                    shadow: AppColors.pinkMid,
                    onTap: () => Navigator.pop(context),
                    child: ArtView(Art.kembali(), width: 22, height: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Buat akun baru',
                          style: AppText.fredoka(22, weight: FontWeight.w700),
                        ),
                        Text(
                          'Gratis & hanya semenit',
                          style: AppText.nunito(13, color: AppColors.pinkDeep),
                        ),
                      ],
                    ),
                  ),
                  Bobbing(
                    child: ArtView(
                      Art.maskotKeranjang(),
                      width: 76,
                      height: 72,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
              child: FadeSlideIn(
                child: Column(
                  children: [
                    CandyField(
                      controller: _nama,
                      label: 'Nama lengkap',
                      hint: 'Nama kamu',
                      textInputAction: TextInputAction.next,
                      capitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 12),
                    CandyField(
                      controller: _email,
                      label: 'Email',
                      hint: 'contoh@email.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    CandyField(
                      controller: _hp,
                      label: 'Nomor HP',
                      hint: '08xxxxxxxxxx',
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    CandyField(
                      controller: _password,
                      label: 'Password',
                      hint: 'Minimal 6 karakter',
                      obscure: !_lihatPassword,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      suffix: IconButton(
                        icon: ArtView(
                          _lihatPassword
                              ? Art.mataCoret(isi: 'none')
                              : Art.mata(isi: 'none'),
                          width: 22,
                          height: 22,
                        ),
                        onPressed: () =>
                            setState(() => _lihatPassword = !_lihatPassword),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: kekuatan),
                              duration: const Duration(milliseconds: 300),
                              builder: (context, v, _) =>
                                  LinearProgressIndicator(
                                    value: v,
                                    minHeight: 8,
                                    color: warna,
                                    backgroundColor: AppColors.purpleBorder,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 46,
                          child: Text(
                            label,
                            style: AppText.nunito(
                              12,
                              weight: FontWeight.w800,
                              color: warna,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    CandyField(
                      controller: _konfirmasi,
                      label: 'Ulangi password',
                      hint: 'Ketik ulang password',
                      obscure: !_lihatPassword,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _daftar(),
                    ),
                    const SizedBox(height: 26),
                    CandyButton(
                      label: 'Daftar sekarang',
                      color: AppColors.pinkDark,
                      shadow: AppColors.pinkDeep,
                      loading: _loading,
                      onPressed: _daftar,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
