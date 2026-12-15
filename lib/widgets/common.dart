import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';
import '../services/api_client.dart';
import 'art.dart';
import 'candy.dart';

/// Pesan yang ramah untuk error apa pun.
String pesanError(Object e) {
  if (e is ApiException) return e.message;
  return 'Terjadi kesalahan: $e';
}

void tampilkanSnack(
  BuildContext context,
  String pesan, {
  SnackBarAction? aksi,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          pesan,
          style: AppText.nunito(
            13.5,
            weight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.ink,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        action: aksi,
      ),
    );
}

/// Kolom isian berbentuk pil dengan label di atasnya.
class CandyField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final Widget? suffix;
  final TextCapitalization capitalization;

  const CandyField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.onChanged,
    this.suffix,
    this.capitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder garis(Color warna) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(999),
      borderSide: BorderSide(color: warna, width: 2),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 6),
          child: Text(
            label,
            style: AppText.nunito(13, weight: FontWeight.w800),
          ),
        ),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          onChanged: onChanged,
          textCapitalization: capitalization,
          cursorColor: AppColors.teal,
          style: AppText.nunito(14.5, weight: FontWeight.w700),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.nunito(
              14,
              weight: FontWeight.w600,
              color: const Color(0xFF9A8CB0),
            ),
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 15,
            ),
            suffixIcon: suffix,
            border: garis(AppColors.purpleBorder),
            enabledBorder: garis(AppColors.purpleBorder),
            focusedBorder: garis(AppColors.teal),
          ),
        ),
      ],
    );
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: CircularProgressIndicator(color: AppColors.teal),
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: FadeSlideIn(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Bobbing(
                child: ArtView(Art.maskotKapsul(), width: 110, height: 118),
              ),
              const SizedBox(height: 14),
              Text(
                'Ups, ada kendala',
                style: AppText.fredoka(20, weight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppText.nunito(
                  13.5,
                  weight: FontWeight.w600,
                  color: AppColors.muted,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: 190,
                child: CandyButton(
                  label: 'Coba lagi',
                  height: 50,
                  fontSize: 16,
                  color: AppColors.pinkDark,
                  shadow: AppColors.pinkDeep,
                  onPressed: onRetry,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyView extends StatelessWidget {
  final String svg;
  final String title;
  final String? subtitle;
  final Widget? action;

  const EmptyView({
    super.key,
    required this.svg,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: FadeSlideIn(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Bobbing(child: ArtView(svg, width: 128, height: 128)),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppText.fredoka(20, weight: FontWeight.w700),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: AppText.nunito(
                    13.5,
                    weight: FontWeight.w600,
                    color: AppColors.muted,
                    height: 1.4,
                  ),
                ),
              ],
              if (action != null) ...[const SizedBox(height: 18), action!],
            ],
          ),
        ),
      ),
    );
  }
}

/// Dialog konfirmasi bergaya desain.
Future<bool> konfirmasi(
  BuildContext context, {
  required String judul,
  required String isi,
  String yaLabel = 'Ya',
  Color warnaYa = AppColors.pinkDark,
}) async {
  final hasil = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: const BorderSide(color: AppColors.pinkHeader, width: 2),
      ),
      title: Text(judul, style: AppText.fredoka(20, weight: FontWeight.w700)),
      content: Text(
        isi,
        style: AppText.nunito(
          14,
          weight: FontWeight.w600,
          color: AppColors.muted,
          height: 1.4,
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        PillButton(
          label: 'Batal',
          filled: false,
          color: AppColors.muted,
          onPressed: () => Navigator.pop(ctx, false),
        ),
        PillButton(
          label: yaLabel,
          color: warnaYa,
          onPressed: () => Navigator.pop(ctx, true),
        ),
      ],
    ),
  );
  return hasil ?? false;
}

/// Kerangka dialog formulir bergaya desain.
AlertDialog dialogForm({
  required String judul,
  required List<Widget> isi,
  required List<Widget> aksi,
}) {
  return AlertDialog(
    backgroundColor: AppColors.bg,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(28),
      side: const BorderSide(color: AppColors.pinkHeader, width: 2),
    ),
    title: Text(judul, style: AppText.fredoka(21, weight: FontWeight.w700)),
    content: SingleChildScrollView(
      child: Column(mainAxisSize: MainAxisSize.min, children: isi),
    ),
    actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    actions: aksi,
  );
}
