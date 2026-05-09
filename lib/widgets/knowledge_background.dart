import 'package:flutter/material.dart';

class KnowledgeBackground extends StatelessWidget {
  final Widget child;

  const KnowledgeBackground({super.key, required this.child});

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
                      Color(0xFF041A13),
                      Color(0xFF0B2F23),
                      Color(0xFF12503B),
                    ]
                  : const [
                      Color(0xFFF8FFFC),
                      Color(0xFFE6F8F0),
                      Color(0xFFD5F0E3),
                    ],
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _NodePatternPainter(isDark: isDark)),
          ),
        ),
        Positioned(
          top: -80,
          right: -40,
          child: _glow(
            isDark ? const Color(0x4D00FFB2) : const Color(0x3345D5A4),
            200,
          ),
        ),
        Positioned(
          bottom: -80,
          left: -60,
          child: _glow(
            isDark ? const Color(0x4D6CFFB7) : const Color(0x3358C79B),
            210,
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

class _NodePatternPainter extends CustomPainter {
  final bool isDark;

  const _NodePatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = isDark ? const Color(0x3356F2BE) : const Color(0x337AB89B)
      ..strokeWidth = 1;
    final dotPaint = Paint()
      ..color = isDark ? const Color(0x668EF5D2) : const Color(0x6695C9B5);

    const spaceX = 54.0;
    const spaceY = 52.0;

    for (double y = 22; y < size.height; y += spaceY) {
      for (double x = 18; x < size.width; x += spaceX) {
        final nextX = (x + 34).clamp(0, size.width).toDouble();
        final nextY = (y + 22).clamp(0, size.height).toDouble();
        canvas.drawLine(Offset(x, y), Offset(nextX, y), linePaint);
        if (((x + y) ~/ 52) % 3 == 0) {
          canvas.drawLine(Offset(x, y), Offset(x, nextY), linePaint);
        }
        canvas.drawCircle(Offset(x, y), 1.8, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NodePatternPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
