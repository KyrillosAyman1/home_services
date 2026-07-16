import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'home_service_illustration.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onBookService,
    required this.onExploreServices,
  });

  final VoidCallback onBookService;
  final VoidCallback onExploreServices;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primaryDark, AppTheme.primary, Color(0xFF2C6B78)],
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: AppTheme.strongShadow(AppTheme.primary),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: Stack(
            children: [
              const Positioned.fill(
                child: CustomPaint(painter: _HeroPainter()),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 560;
                    final copy = _HeroCopy(
                      onBookService: onBookService,
                      onExploreServices: onExploreServices,
                    );
                    const illustration = HomeServiceIllustration(
                      compactBackground: true,
                    );

                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(flex: 6, child: copy),
                          const SizedBox(width: 20),
                          const Expanded(flex: 4, child: illustration),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        copy,
                        const SizedBox(height: 22),
                        const HomeServiceIllustration(compactBackground: true),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onBookService,
    required this.onExploreServices,
  });

  final VoidCallback onBookService;
  final VoidCallback onExploreServices;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_rounded, color: AppTheme.mint, size: 16),
                SizedBox(width: 6),
                Text(
                  'Verified pros near you',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Take care of your home without the stress.',
          style: textTheme.headlineLarge?.copyWith(
            color: Colors.white,
            fontSize: 35,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Book trusted cleaners, technicians, movers, and installers with clear pricing and same-day availability.',
          style: textTheme.bodyLarge?.copyWith(
            color: Colors.white.withValues(alpha: 0.78),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _HeroMetric(
              icon: Icons.star_rounded,
              value: '4.9',
              label: 'rating',
            ),
            _HeroMetric(
              icon: Icons.bolt_rounded,
              value: '60m',
              label: 'arrival',
            ),
            _HeroMetric(
              icon: Icons.shield_rounded,
              value: '100%',
              label: 'insured',
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onBookService,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppTheme.primaryDark,
                shadowColor: Colors.black.withValues(alpha: 0.18),
                elevation: 8,
              ),
              icon: const Icon(Icons.calendar_month_rounded, size: 20),
              label: const Text('Book a Service'),
            ),
            OutlinedButton.icon(
              onPressed: onExploreServices,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                backgroundColor: Colors.white.withValues(alpha: 0.08),
              ),
              icon: const Icon(Icons.grid_view_rounded, size: 20),
              label: const Text('Explore Services'),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppTheme.tertiary, size: 18),
            const SizedBox(width: 7),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.68),
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPainter extends CustomPainter {
  const _HeroPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (var index = 0; index < 5; index++) {
      final top = size.height * (0.12 + index * 0.18);
      final path = Path()
        ..moveTo(size.width * -0.05, top)
        ..cubicTo(
          size.width * 0.24,
          top - 36,
          size.width * 0.55,
          top + 46,
          size.width * 1.06,
          top - 10,
        );
      canvas.drawPath(path, linePaint);
    }

    final highlightPaint = Paint()
      ..shader =
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.secondary.withValues(alpha: 0.16),
              Colors.transparent,
            ],
          ).createShader(
            Offset(size.width * 0.68, 0) & Size(size.width * 0.36, size.height),
          );

    final highlightPath = Path()
      ..moveTo(size.width * 0.7, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.74,
        size.width * 0.72,
        0,
      );
    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
