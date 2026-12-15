import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import '../widgets/common.dart';
import '../widgets/server_settings_dialog.dart';
import 'app_router.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  /// Diisi otomatis setelah registrasi berhasil.
  final String? initialEmail;

  const LoginScreen({super.key, this.initialEmail});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _email;
  final _password = TextEditingController();

  bool _lihatPassword = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_loading) return;

    final email = _email.text.trim().toLowerCase();
    final password = _password.text;

    if (email.isEmpty || password.isEmpty) {
      tampilkanSnack(context, 'Email dan password harus diisi');
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    try {
      await AuthService.login(email, password);
      if (!mounted) return;
      bukaHalamanUtama(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      tampilkanSnack(context, pesanError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CandyHeader(
              color: AppColors.teal,
              radius: 40,
              padding: const EdgeInsets.fromLTRB(24, 8, 16, 22),
              background: ArtView(Art.hiasanHeader(), width: 390, height: 90),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: CandyCircleButton(
                      size: 40,
                      color: AppColors.yellow,
                      shadow: AppColors.yellowDark,
                      onTap: () => showServerSettingsDialog(context),
                      child: ArtView(Art.server(), width: 22, height: 22),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Halo, selamat datang!',
                              style: AppText.nunito(
                                14,
                                color: AppColors.tealSoft,
                              ),
                            ),
                            Text(
                              'ApotekKu',
                              style: AppText.fredoka(
                                36,
                                weight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Masuk untuk mulai belanja sehat',
                              style: AppText.nunito(
                                13,
                                weight: FontWeight.w600,
                                color: AppColors.tealSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Bobbing(
                        child: ArtView(
                          Art.maskotKapsul(),
                          width: 104,
                          height: 112,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
              child: FadeSlideIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Masuk',
                      style: AppText.fredoka(24, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 16),
                    CandyField(
                      controller: _email,
                      label: 'Email',
                      hint: 'contoh@email.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 14),
                    CandyField(
                      controller: _password,
                      label: 'Password',
                      hint: 'Masukkan password',
                      obscure: !_lihatPassword,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _login(),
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
                    const SizedBox(height: 26),
                    CandyButton(
                      label: 'Masuk',
                      loading: _loading,
                      onPressed: _login,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Belum punya akun?',
                          style: AppText.nunito(
                            14,
                            weight: FontWeight.w600,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: _loading
                              ? null
                              : () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterScreen(),
                                  ),
                                ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              'Daftar',
                              style: AppText.nunito(
                                14,
                                weight: FontWeight.w800,
                                color: AppColors.pinkDark,
                              ),
                            ),
                          ),
                        ),
                      ],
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
