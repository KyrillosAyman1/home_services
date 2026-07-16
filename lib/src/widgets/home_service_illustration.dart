import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HomeServiceIllustration extends StatelessWidget {
  const HomeServiceIllustration({super.key, this.compactBackground = false});

  final bool compactBackground;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.18,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _HomeServicePainter(
                compactBackground: compactBackground,
              ),
            ),
          ),
          const Positioned(
            left: 8,
            top: 18,
            child: _FloatingBadge(
              icon: Icons.cleaning_services_rounded,
              color: AppTheme.secondary,
            ),
          ),
          const Positioned(
            right: 14,
            top: 10,
            child: _FloatingBadge(
              icon: Icons.electrical_services_rounded,
              color: AppTheme.softBlue,
            ),
          ),
          const Positioned(
            right: 0,
            bottom: 26,
            child: _FloatingBadge(
              icon: Icons.plumbing_rounded,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: AppTheme.softShadow(color),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}

class _HomeServicePainter extends CustomPainter {
  const _HomeServicePainter({required this.compactBackground});

  final bool compactBackground;

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: compactBackground
            ? [
                Colors.white.withValues(alpha: 0.2),
                Colors.white.withValues(alpha: 0.08),
              ]
            : const [Color(0xFFEAF4F1), Color(0xFFFFF1EC)],
      ).createShader(Offset.zero & size);

    final cardRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(28),
    );
    canvas.drawRRect(cardRect, bgPaint);

    final circlePaint = Paint()
      ..color = Colors.white.withValues(alpha: compactBackground ? 0.16 : 0.72)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.78, size.height * 0.22),
      size.width * 0.16,
      circlePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.18, size.height * 0.78),
      size.width * 0.13,
      circlePaint,
    );

    _drawHouse(canvas, size);
    _drawTechnician(canvas, size);
    _drawSparkles(canvas, size);
  }

  void _drawHouse(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final base = Rect.fromLTWH(
      width * 0.22,
      height * 0.43,
      width * 0.56,
      height * 0.34,
    );

    final shadowPaint = Paint()
      ..color = AppTheme.ink.withValues(alpha: compactBackground ? 0.18 : 0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        base.translate(0, height * 0.04),
        const Radius.circular(20),
      ),
      shadowPaint,
    );

    final roofPaint = Paint()
      ..color = compactBackground ? AppTheme.tertiary : AppTheme.secondary;
    final roof = Path()
      ..moveTo(width * 0.18, height * 0.48)
      ..lineTo(width * 0.5, height * 0.2)
      ..lineTo(width * 0.82, height * 0.48)
      ..quadraticBezierTo(
        width * 0.8,
        height * 0.53,
        width * 0.74,
        height * 0.5,
      )
      ..lineTo(width * 0.5, height * 0.3)
      ..lineTo(width * 0.26, height * 0.5)
      ..quadraticBezierTo(
        width * 0.2,
        height * 0.53,
        width * 0.18,
        height * 0.48,
      );
    canvas.drawPath(roof, roofPaint);

    final bodyPaint = Paint()..color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(base, const Radius.circular(20)),
      bodyPaint,
    );

    final doorPaint = Paint()..color = AppTheme.primary;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(width * 0.46, height * 0.58, width * 0.13, height * 0.19),
        const Radius.circular(12),
      ),
      doorPaint,
    );

    final windowPaint = Paint()
      ..color = compactBackground ? AppTheme.blush : const Color(0xFFEAF4F1);
    final trimPaint = Paint()
      ..color = AppTheme.primary.withValues(alpha: 0.3)
      ..strokeWidth = 2;

    for (final x in [0.32, 0.63]) {
      final rect = Rect.fromLTWH(
        width * x,
        height * 0.56,
        width * 0.1,
        height * 0.1,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(10)),
        windowPaint,
      );
      canvas.drawLine(rect.centerLeft, rect.centerRight, trimPaint);
      canvas.drawLine(rect.topCenter, rect.bottomCenter, trimPaint);
    }
  }

  void _drawTechnician(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final skinPaint = Paint()..color = const Color(0xFFF2B28F);
    final shirtPaint = Paint()..color = AppTheme.softBlue;
    final hairPaint = Paint()..color = AppTheme.ink;

    canvas.drawCircle(
      Offset(width * 0.33, height * 0.36),
      width * 0.055,
      skinPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(width * 0.33, height * 0.35),
        radius: width * 0.06,
      ),
      3.2,
      2.8,
      false,
      hairPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(width * 0.27, height * 0.41, width * 0.14, height * 0.16),
        const Radius.circular(14),
      ),
      shirtPaint,
    );

    final armPaint = Paint()
      ..color = const Color(0xFFF2B28F)
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(width * 0.39, height * 0.45),
      Offset(width * 0.49, height * 0.38),
      armPaint,
    );

    final wrenchPaint = Paint()
      ..color = AppTheme.ink
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(width * 0.49, height * 0.37),
      Offset(width * 0.55, height * 0.31),
      wrenchPaint,
    );
    canvas.drawCircle(
      Offset(width * 0.56, height * 0.3),
      width * 0.016,
      wrenchPaint..style = PaintingStyle.stroke,
    );
  }

  void _drawSparkles(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.tertiary
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (final point in [
      Offset(size.width * 0.7, size.height * 0.34),
      Offset(size.width * 0.24, size.height * 0.25),
    ]) {
      canvas.drawLine(point.translate(-6, 0), point.translate(6, 0), paint);
      canvas.drawLine(point.translate(0, -6), point.translate(0, 6), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HomeServicePainter oldDelegate) {
    return oldDelegate.compactBackground != compactBackground;
  }
}
