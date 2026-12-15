import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';
import '../services/session.dart';
import '../widgets/art.dart';
import '../widgets/candy.dart';
import 'app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _mulai();
  }

  Future<void> _mulai() async {
    await Future.delayed(const Duration(milliseconds: 2400));

    // Validasi token ke server. Jika server mati, tetap masuk memakai data
    // tersimpan (halaman akan menampilkan tombol "Coba lagi").
    if (Session.isLoggedIn && Session.user != null) {
      try {
        await AuthService.getProfile(silent: true);
      } on ApiException catch (e) {
        if (e.statusCode == 401) await Session.clear();
      } catch (_) {}
    }

    if (!mounted) return;
    Navigator.pushReplacement(context, fadeRoute(halamanUtamaSesi()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.teal,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: ArtView(Art.hiasanHeader(), width: 390, height: 90),
          ),
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 1300),
                    builder: (context, v, _) {
                      final skala = Curves.elasticOut.transform(
                        v.clamp(0.0, 1.0),
                      );
                      final teks = const Interval(
                        0.5,
                        1,
                        curve: Curves.easeOut,
                      ).transform(v);
                      return Column(
                        children: [
                          Transform.scale(
                            scale: skala,
                            child: Bobbing(
                              amplitude: 8,
                              child: ArtView(
                                Art.maskotKapsul(),
                                width: 170,
                                height: 182,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Opacity(
                            opacity: teks,
                            child: Transform.translate(
                              offset: Offset(0, 14 * (1 - teks)),
                              child: Column(
                                children: [
                                  Text(
                                    'ApotekKu',
                                    style: AppText.fredoka(
                                      40,
                                      weight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Solusi sehat dalam genggaman',
                                    style: AppText.nunito(
                                      14,
                                      weight: FontWeight.w700,
                                      color: AppColors.tealSoft,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const Spacer(flex: 3),
                  const SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.5,
                      color: AppColors.yellow,
                    ),
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
