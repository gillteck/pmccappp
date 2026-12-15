import 'dart:math' as math;
import 'package:flutter/material.dart';

class GlowingStarEffect extends StatefulWidget {
  const GlowingStarEffect({super.key});

  @override
  State<GlowingStarEffect> createState() => _GlowingStarEffectState();
}

class _GlowingStarEffectState extends State<GlowingStarEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _StarPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _StarPainter extends CustomPainter {
  final double animationValue;

  _StarPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3 + 0.4 * animationValue)
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = const Color(0xFFFFC928).withValues(alpha: 0.15 + 0.2 * animationValue)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final stars = [
      Offset(size.width * 0.15, size.height * 0.2),
      Offset(size.width * 0.85, size.height * 0.25),
      Offset(size.width * 0.7, size.height * 0.75),
      Offset(size.width * 0.3, size.height * 0.8),
      Offset(size.width * 0.5, size.height * 0.15),
      Offset(size.width * 0.9, size.height * 0.6),
    ];

    for (int i = 0; i < stars.length; i++) {
      final pos = stars[i];
      final factor = math.sin((animationValue * math.pi) + (i * 1.2));
      final radius = 2.0 + factor * 1.5;

      canvas.drawCircle(pos, radius * 3, glowPaint);
      canvas.drawCircle(pos, radius, paint);

      if (i % 2 == 0) {
        final rayPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.4 * (0.5 + factor * 0.5))
          ..strokeWidth = 1.0;
        canvas.drawLine(
          Offset(pos.dx - 8, pos.dy),
          Offset(pos.dx + 8, pos.dy),
          rayPaint,
        );
        canvas.drawLine(
          Offset(pos.dx, pos.dy - 8),
          Offset(pos.dx, pos.dy + 8),
          rayPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
