import 'package:flutter/material.dart';

class TechBackground extends StatelessWidget {
  final Widget child;

  const TechBackground({super.key, required this.child});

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
                      Color(0xFF040B1B),
                      Color(0xFF0A1F3A),
                      Color(0xFF0F3459),
                    ]
                  : const [
                      Color(0xFFF8FCFF),
                      Color(0xFFEAF5FF),
                      Color(0xFFD8EBFF),
                    ],
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _CircuitPatternPainter(isDark: isDark)),
          ),
        ),
        Positioned(
          top: -70,
          right: -40,
          child: _glow(
            isDark ? const Color(0x4D14E7FF) : const Color(0x3D6ED8FF),
            190,
          ),
        ),
        Positioned(
          bottom: -80,
          left: -50,
          child: _glow(
            isDark ? const Color(0x4D49A5FF) : const Color(0x3396C9FF),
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

class _CircuitPatternPainter extends CustomPainter {
  final bool isDark;

  const _CircuitPatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = isDark ? const Color(0x3344D8FF) : const Color(0x33699ED0)
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke;

    final nodePaint = Paint()
      ..color = isDark ? const Color(0x6690EFFF) : const Color(0x6698BFE1)
      ..style = PaintingStyle.fill;

    const spacing = 68.0;
    for (double y = 52; y < size.height; y += spacing) {
      for (double x = 24; x < size.width; x += spacing) {
        final right = (x + 40).clamp(0, size.width).toDouble();
        final down = (y + 34).clamp(0, size.height).toDouble();

        canvas.drawLine(Offset(x, y), Offset(right, y), linePaint);
        if (((x + y) ~/ spacing) % 2 == 0) {
          canvas.drawLine(Offset(x, y), Offset(x, down), linePaint);
        }
        canvas.drawCircle(Offset(x, y), 1.8, nodePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CircuitPatternPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
