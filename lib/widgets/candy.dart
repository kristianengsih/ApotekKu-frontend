import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_text.dart';

// =============================================================================
// KOMPONEN GAYA "PERMEN" (candy) sesuai desain: tombol 3D, kartu bergaris
// warna-warni, animasi muncul, maskot melayang. Semua layar memakai ini.
// =============================================================================

/// Bayangan "keras" di bawah tombol yang memberi kesan 3D.
List<BoxShadow> flatShadow(Color color, {double dy = 4}) => [
  BoxShadow(color: color, offset: Offset(0, dy), blurRadius: 0),
];

/// Efek mengecil sedikit saat disentuh.
class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;

  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.scale = 0.96,
  });

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool v) {
    if (widget.onTap == null) return;
    setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? widget.scale : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Tombol pil 3D: bayangan tegas di bawah, "tenggelam" saat ditekan.
class CandyButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color shadow;
  final Color textColor;
  final double height;
  final double fontSize;
  final bool loading;
  final bool expand;
  final Widget? leading;

  const CandyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = AppColors.teal,
    this.shadow = AppColors.tealDark,
    this.textColor = Colors.white,
    this.height = 54,
    this.fontSize = 17,
    this.loading = false,
    this.expand = true,
    this.leading,
  });

  @override
  State<CandyButton> createState() => _CandyButtonState();
}

class _CandyButtonState extends State<CandyButton> {
  bool _down = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;

  void _set(bool v) {
    if (!_enabled) return;
    setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final isi = widget.loading
        ? SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: widget.textColor,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.fredoka(
                    widget.fontSize,
                    weight: FontWeight.w600,
                    color: widget.textColor,
                  ),
                ),
              ),
            ],
          );

    return Opacity(
      opacity: (widget.onPressed == null && !widget.loading) ? 0.5 : 1,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: _enabled ? widget.onPressed : null,
        child: SizedBox(
          height: widget.height + 4,
          child: Align(
            alignment: Alignment.topCenter,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              width: widget.expand ? double.infinity : null,
              height: widget.height,
              padding: widget.expand
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(horizontal: 18),
              transform: Matrix4.translationValues(0, _down ? 3 : 0, 0),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(999),
                boxShadow: flatShadow(widget.shadow, dy: _down ? 1 : 4),
              ),
              child: isi,
            ),
          ),
        ),
      ),
    );
  }
}

/// Tombol bulat 3D (kembali, lonceng, favorit, chat).
class CandyCircleButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color color;
  final Color shadow;
  final double size;

  const CandyCircleButton({
    super.key,
    required this.child,
    required this.onTap,
    this.color = Colors.white,
    this.shadow = AppColors.blueMid,
    this.size = 44,
  });

  @override
  State<CandyCircleButton> createState() => _CandyCircleButtonState();
}

class _CandyCircleButtonState extends State<CandyCircleButton> {
  bool _down = false;

  void _set(bool v) {
    if (widget.onTap == null) return;
    setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap,
      child: SizedBox(
        width: widget.size,
        height: widget.size + 4,
        child: Align(
          alignment: Alignment.topCenter,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 90),
            width: widget.size,
            height: widget.size,
            transform: Matrix4.translationValues(0, _down ? 3 : 0, 0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
              boxShadow: flatShadow(widget.shadow, dy: _down ? 1 : 4),
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Tombol pil datar (tanpa 3D): terisi atau hanya garis tepi.
class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color? textColor;
  final bool filled;
  final double height;

  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = AppColors.teal,
    this.textColor,
    this.filled = true,
    this.height = 44,
  });

  @override
  Widget build(BuildContext context) {
    final teks = textColor ?? (filled ? Colors.white : color);
    return Pressable(
      onTap: onPressed,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? color : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: filled ? null : Border.all(color: color, width: 2),
        ),
        child: Text(
          label,
          style: AppText.nunito(13, weight: FontWeight.w800, color: teks),
        ),
      ),
    );
  }
}

/// Kartu putih bergaris tepi berwarna.
class CandyCard extends StatelessWidget {
  final Widget child;
  final Color border;
  final Color color;
  final double radius;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const CandyCard({
    super.key,
    required this.child,
    this.border = AppColors.blueCard,
    this.color = Colors.white,
    this.radius = 24,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final kartu = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border, width: 2),
      ),
      child: child,
    );
    if (onTap == null) return kartu;
    return Pressable(onTap: onTap, scale: 0.975, child: kartu);
  }
}

/// Header berwarna dengan sudut bawah membulat.
class CandyHeader extends StatelessWidget {
  final Color color;
  final double radius;
  final EdgeInsetsGeometry padding;
  final Widget child;
  final Widget? background;

  const CandyHeader({
    super.key,
    required this.color,
    required this.child,
    this.radius = 32,
    this.padding = const EdgeInsets.fromLTRB(20, 14, 20, 14),
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(radius)),
      ),
      child: Stack(
        children: [
          if (background != null)
            Positioned(left: 0, top: 0, child: background!),
          SafeArea(
            bottom: false,
            child: Padding(padding: padding, child: child),
          ),
        ],
      ),
    );
  }
}

/// Kotak bergaris putus-putus (mis. "+ Tambah produk lain", total).
class DashedBox extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color background;
  final double radius;
  final EdgeInsetsGeometry padding;

  const DashedBox({
    super.key,
    required this.child,
    required this.color,
    this.background = Colors.transparent,
    this.radius = 22,
    this.padding = const EdgeInsets.all(12),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedPainter(
        color: color,
        background: background,
        radius: radius,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class _DashedPainter extends CustomPainter {
  final Color color;
  final Color background;
  final double radius;

  _DashedPainter({
    required this.color,
    required this.background,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      Radius.circular(radius),
    );
    canvas.drawRRect(rrect, Paint()..color = background);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(
          metric.extractPath(d, math.min(d + 6, metric.length)),
          paint,
        );
        d += 11;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedPainter old) =>
      old.color != color ||
      old.background != background ||
      old.radius != radius;
}

/// Garis titik-titik (pemisah di kartu transaksi).
class DotLine extends StatelessWidget {
  final Color color;

  const DotLine({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final n = (c.maxWidth / 6).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            n,
            (_) => Container(
              width: 2.5,
              height: 2.5,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
        );
      },
    );
  }
}

/// Muncul dengan fade + geser naik; beri [index] agar berurutan.
class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final int index;

  const FadeSlideIn({super.key, required this.child, this.index = 0});

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 480),
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final delay = (widget.index > 10 ? 10 : widget.index) * 55;
    _timer = Timer(Duration(milliseconds: delay), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: _c, curve: Curves.easeOutBack);
    final fade = CurvedAnimation(parent: _c, curve: Curves.easeOut);
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(curve),
        child: widget.child,
      ),
    );
  }
}

/// Melayang naik-turun perlahan (untuk maskot).
class Bobbing extends StatefulWidget {
  final Widget child;
  final double amplitude;

  const Bobbing({super.key, required this.child, this.amplitude = 6});

  @override
  State<Bobbing> createState() => _BobbingState();
}

class _BobbingState extends State<Bobbing> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) => Transform.translate(
        offset: Offset(
          0,
          -Curves.easeInOut.transform(_c.value) * widget.amplitude,
        ),
        child: child,
      ),
    );
  }
}

/// Kotak berkilau pengganti spinner saat memuat.
class Skeleton extends StatefulWidget {
  final double? width;
  final double height;
  final double radius;

  const Skeleton({
    super.key,
    this.width,
    required this.height,
    this.radius = 20,
  });

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-2 + 4 * t, 0),
              end: Alignment(-1 + 4 * t, 0),
              colors: const [
                Color(0xFFF6E3F0),
                Color(0xFFFFF0F8),
                Color(0xFFF6E3F0),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Angka yang "berlari" naik (total belanja).
class CountUpText extends StatelessWidget {
  final double value;
  final String Function(double) formatter;
  final TextStyle? style;

  const CountUpText({
    super.key,
    required this.value,
    required this.formatter,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Text(formatter(v), style: style),
    );
  }
}
