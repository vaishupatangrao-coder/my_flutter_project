import 'dart:math' as math;

import 'package:flutter/material.dart';

class ResultsBackground extends StatelessWidget {
  final Widget child;

  const ResultsBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      Color(0xFF201006),
                      Color(0xFF3D1E0D),
                      Color(0xFF5E2A12),
                    ]
                  : const [
                      Color(0xFFFFFAF2),
                      Color(0xFFFFF0D7),
                      Color(0xFFFFE4BC),
                    ],
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _HexPatternPainter(isDark: isDark)),
          ),
        ),
        Positioned(
          top: -70,
          left: -50,
          child: _glow(
            isDark ? const Color(0x80FFB347) : const Color(0x55FFB347),
            180,
          ),
        ),
        Positioned(
          bottom: -90,
          right: -70,
          child: _glow(
            isDark ? const Color(0x66FF7043) : const Color(0x44FF926D),
            220,
          ),
        ),
        child,
      ],
    );
  }

  static Widget _glow(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
          stops: const [0, 1],
        ),
      ),
    );
  }
}

class _HexPatternPainter extends CustomPainter {
  final bool isDark;

  const _HexPatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isDark ? const Color(0x40FFCF92) : const Color(0x33C48C43)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    const hexRadius = 20.0;
    const horizontalGap = 36.0;
    const verticalGap = 32.0;

    for (double y = 30; y < size.height + 40; y += verticalGap) {
      final rowOffset = ((y ~/ verticalGap) % 2 == 0) ? 0.0 : 18.0;
      for (double x = -20 + rowOffset; x < size.width + 20; x += horizontalGap) {
        final path = Path();
        for (int i = 0; i < 6; i++) {
          final angle = (60 * i - 30) * 3.1415926535 / 180;
          final px = x + hexRadius * math.cos(angle);
          final py = y + hexRadius * math.sin(angle);
          if (i == 0) {
            path.moveTo(px, py);
          } else {
            path.lineTo(px, py);
          }
        }
        path.close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HexPatternPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
