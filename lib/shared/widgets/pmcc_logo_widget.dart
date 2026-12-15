import 'package:flutter/material.dart';
import '../../core/theme/pmcc_colors.dart';

/// Reusable PMCC Official Church Logo Widget.
/// Displays asset logo (`assets/images/logo.png`) with a custom vector fallback
/// representing the official PMCC 4th Watch logo elements (flames, globe, dove, Bible, ISAIAH 45:6 banner).
class PMCCLogoWidget extends StatelessWidget {
  final double size;
  final BoxFit fit;
  final bool showText;
  final bool showBackgroundAura;
  final String assetPath;
  final Color? textColor;

  const PMCCLogoWidget({
    super.key,
    this.size = 48.0,
    this.fit = BoxFit.contain,
    this.showText = false,
    this.showBackgroundAura = true,
    this.assetPath = 'assets/images/logo.png',
    this.textColor,
  });

  /// Factory for App Bar / Header small logo
  factory PMCCLogoWidget.appBar({
    Key? key,
    double size = 36.0,
    bool showText = false,
    Color? textColor,
  }) {
    return PMCCLogoWidget(
      key: key,
      size: size,
      showText: showText,
      showBackgroundAura: false,
      textColor: textColor,
    );
  }

  /// Factory for Hero Banner / Prominent logo
  factory PMCCLogoWidget.hero({
    Key? key,
    double size = 80.0,
    bool showText = true,
    Color? textColor,
  }) {
    return PMCCLogoWidget(
      key: key,
      size: size,
      showText: showText,
      showBackgroundAura: true,
      textColor: textColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final logoImage = Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return CustomPaint(
          size: Size(size, size),
          painter: _PMCCLogoVectorPainter(
            showAura: showBackgroundAura,
          ),
        );
      },
    );

    if (!showText) {
      return SizedBox(
        width: size,
        height: size,
        child: logoImage,
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: logoImage,
        ),
        const SizedBox(height: 6),
        Text(
          'PMCC',
          style: TextStyle(
            fontFamily: 'Serif',
            fontWeight: FontWeight.w900,
            fontSize: (size * 0.3).clamp(14.0, 26.0),
            letterSpacing: 2.0,
            color: textColor ?? PMCCColors.white,
          ),
        ),
        Text(
          '4th WATCH',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: (size * 0.16).clamp(10.0, 16.0),
            letterSpacing: 1.5,
            color: PMCCColors.gold,
          ),
        ),
      ],
    );
  }
}

/// Official PMCC Vector Logo Custom Painter fallback.
/// Renders:
/// 1. Holy Spirit Flames (Red, Orange, Gold)
/// 2. Blue Globe with Gold Continents
/// 3. White Dove with Olive Branch
/// 4. Open Bible with Gold Edges
/// 5. ISAIAH 45:6 Gold & Blue Banner
class _PMCCLogoVectorPainter extends CustomPainter {
  final bool showAura;

  _PMCCLogoVectorPainter({this.showAura = true});

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final center = Offset(width / 2, height / 2);
    final scale = width / 100.0;

    // 0. Background Aura
    if (showAura) {
      final auraPaint = Paint()
        ..shader = RadialGradient(
            colors: [
              PMCCColors.gold.withValues(alpha: 0.35),
              PMCCColors.royalBlue.withValues(alpha: 0.15),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: center, radius: width * 0.48));
      canvas.drawCircle(center, width * 0.48, auraPaint);
    }

    // 1. Holy Spirit Flames
    final flameY = center.dy - (4 * scale);

    // Outer Red Flame
    final redFlamePath = Path()
      ..moveTo(center.dx, flameY - (38 * scale))
      ..cubicTo(
        center.dx + (12 * scale), flameY - (28 * scale),
        center.dx + (18 * scale), flameY - (12 * scale),
        center.dx + (15 * scale), flameY,
      )
      ..cubicTo(
        center.dx + (10 * scale), flameY + (8 * scale),
        center.dx - (10 * scale), flameY + (8 * scale),
        center.dx - (15 * scale), flameY,
      )
      ..cubicTo(
        center.dx - (18 * scale), flameY - (12 * scale),
        center.dx - (12 * scale), flameY - (28 * scale),
        center.dx, flameY - (38 * scale),
      )
      ..close();

    final redFlamePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [PMCCColors.red, PMCCColors.orange],
      ).createShader(Rect.fromLTWH(0, flameY - (38 * scale), width, 40 * scale));
    canvas.drawPath(redFlamePath, redFlamePaint);

    // Middle Orange Flame
    final orangeFlamePath = Path()
      ..moveTo(center.dx, flameY - (32 * scale))
      ..cubicTo(
        center.dx + (8 * scale), flameY - (22 * scale),
        center.dx + (12 * scale), flameY - (8 * scale),
        center.dx + (10 * scale), flameY - (2 * scale),
      )
      ..cubicTo(
        center.dx + (6 * scale), flameY + (4 * scale),
        center.dx - (6 * scale), flameY + (4 * scale),
        center.dx - (10 * scale), flameY - (2 * scale),
      )
      ..cubicTo(
        center.dx - (12 * scale), flameY - (8 * scale),
        center.dx - (8 * scale), flameY - (22 * scale),
        center.dx, flameY - (32 * scale),
      )
      ..close();

    final orangeFlamePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [PMCCColors.orange, PMCCColors.gold],
      ).createShader(Rect.fromLTWH(0, flameY - (32 * scale), width, 34 * scale));
    canvas.drawPath(orangeFlamePath, orangeFlamePaint);

    // Inner Gold Flame Core
    final innerFlamePath = Path()
      ..moveTo(center.dx, flameY - (25 * scale))
      ..cubicTo(
        center.dx + (5 * scale), flameY - (16 * scale),
        center.dx + (7 * scale), flameY - (6 * scale),
        center.dx + (4 * scale), flameY - (2 * scale),
      )
      ..cubicTo(
        center.dx + (2 * scale), flameY + (2 * scale),
        center.dx - (2 * scale), flameY + (2 * scale),
        center.dx - (4 * scale), flameY - (2 * scale),
      )
      ..cubicTo(
        center.dx - (7 * scale), flameY - (6 * scale),
        center.dx - (5 * scale), flameY - (16 * scale),
        center.dx, flameY - (25 * scale),
      )
      ..close();

    canvas.drawPath(innerFlamePath, Paint()..color = PMCCColors.gold);

    // 2. Blue Globe with Gold Continents
    final globeRadius = 22 * scale;
    final globeCenter = Offset(center.dx, center.dy + (2 * scale));

    // Globe Base
    final globePaint = Paint()
      ..shader = RadialGradient(
        colors: [PMCCColors.royalBlue, PMCCColors.deepBlue],
        center: const Alignment(-0.3, -0.3),
      ).createShader(Rect.fromCircle(center: globeCenter, radius: globeRadius));
    canvas.drawCircle(globeCenter, globeRadius, globePaint);

    // Gold Outer Rim Ring
    final globeRimPaint = Paint()
      ..color = PMCCColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * scale;
    canvas.drawCircle(globeCenter, globeRadius, globeRimPaint);

    // Grid lines
    final gridPaint = Paint()
      ..color = PMCCColors.gold.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6 * scale;
    canvas.drawLine(
      Offset(globeCenter.dx - globeRadius + (2 * scale), globeCenter.dy),
      Offset(globeCenter.dx + globeRadius - (2 * scale), globeCenter.dy),
      gridPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: globeCenter, width: globeRadius * 1.6, height: globeRadius * 0.8),
      gridPaint,
    );

    // Gold Landmass (Continents)
    final continentPaint = Paint()..color = PMCCColors.gold;
    canvas.drawCircle(Offset(globeCenter.dx - (8 * scale), globeCenter.dy - (6 * scale)), 4 * scale, continentPaint);
    canvas.drawCircle(Offset(globeCenter.dx + (6 * scale), globeCenter.dy - (4 * scale)), 5 * scale, continentPaint);
    canvas.drawCircle(Offset(globeCenter.dx + (10 * scale), globeCenter.dy + (6 * scale)), 3 * scale, continentPaint);

    // 3. White Dove
    final doveY = center.dy - (14 * scale);
    final dovePath = Path()
      ..moveTo(center.dx, doveY - (6 * scale))
      ..cubicTo(
        center.dx - (8 * scale), doveY - (12 * scale),
        center.dx - (18 * scale), doveY - (10 * scale),
        center.dx - (14 * scale), doveY,
      )
      ..cubicTo(
        center.dx - (10 * scale), doveY + (4 * scale),
        center.dx - (4 * scale), doveY + (6 * scale),
        center.dx, doveY + (8 * scale),
      )
      ..cubicTo(
        center.dx + (4 * scale), doveY + (6 * scale),
        center.dx + (10 * scale), doveY + (4 * scale),
        center.dx + (14 * scale), doveY,
      )
      ..cubicTo(
        center.dx + (18 * scale), doveY - (10 * scale),
        center.dx + (8 * scale), doveY - (12 * scale),
        center.dx, doveY - (6 * scale),
      )
      ..close();

    canvas.drawPath(dovePath, Paint()..color = PMCCColors.white);
    canvas.drawPath(
      dovePath,
      Paint()
        ..color = PMCCColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8 * scale,
    );

    // 4. Open Bible with Gold Edges
    final bibleY = center.dy + (10 * scale);
    final bibleWidth = 40 * scale;
    final bibleHeight = 16 * scale;

    // Gold Cover Backing
    final coverRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, bibleY + (6 * scale)), width: bibleWidth + (2 * scale), height: bibleHeight + (2 * scale)),
      Radius.zero,
    );
    canvas.drawRRect(coverRect, Paint()..color = PMCCColors.gold);

    // Left Page
    final leftPagePath = Path()
      ..moveTo(center.dx, bibleY)
      ..quadraticBezierTo(center.dx - (bibleWidth / 4), bibleY - (2 * scale), center.dx - (bibleWidth / 2), bibleY)
      ..lineTo(center.dx - (bibleWidth / 2), bibleY + bibleHeight)
      ..quadraticBezierTo(center.dx - (bibleWidth / 4), bibleY + bibleHeight - (2 * scale), center.dx, bibleY + bibleHeight)
      ..close();
    canvas.drawPath(leftPagePath, Paint()..color = PMCCColors.white);

    // Right Page
    final rightPagePath = Path()
      ..moveTo(center.dx, bibleY)
      ..quadraticBezierTo(center.dx + (bibleWidth / 4), bibleY - (2 * scale), center.dx + (bibleWidth / 2), bibleY)
      ..lineTo(center.dx + (bibleWidth / 2), bibleY + bibleHeight)
      ..quadraticBezierTo(center.dx + (bibleWidth / 4), bibleY + bibleHeight - (2 * scale), center.dx, bibleY + bibleHeight)
      ..close();
    canvas.drawPath(rightPagePath, Paint()..color = PMCCColors.white);

    // Spine Line
    canvas.drawLine(
      Offset(center.dx, bibleY),
      Offset(center.dx, bibleY + bibleHeight),
      Paint()
        ..color = PMCCColors.deepPurple
        ..strokeWidth = 1.2 * scale,
    );

    // Red Ribbon Bookmark
    final ribbonPath = Path()
      ..moveTo(center.dx - (scale), bibleY)
      ..lineTo(center.dx - (scale), bibleY + bibleHeight + (6 * scale))
      ..lineTo(center.dx, bibleY + bibleHeight + (4 * scale))
      ..lineTo(center.dx + (scale), bibleY + bibleHeight + (6 * scale))
      ..lineTo(center.dx + (scale), bibleY)
      ..close();
    canvas.drawPath(ribbonPath, Paint()..color = PMCCColors.red);

    // 5. ISAIAH 45:6 Banner
    final bannerY = center.dy + (28 * scale);
    final bannerWidth = 46 * scale;
    final bannerHeight = 10 * scale;

    final bannerRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, bannerY), width: bannerWidth, height: bannerHeight),
      Radius.zero,
    );
    canvas.drawRRect(bannerRRect, Paint()..color = PMCCColors.gold);
    canvas.drawRRect(
      bannerRRect,
      Paint()
        ..color = PMCCColors.deepPurple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8 * scale,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'ISAIAH 45:6',
        style: TextStyle(
          color: PMCCColors.deepPurple,
          fontSize: 5.5 * scale,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(center.dx - (textPainter.width / 2), bannerY - (textPainter.height / 2)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
