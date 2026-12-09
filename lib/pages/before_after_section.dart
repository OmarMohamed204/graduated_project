import 'package:flutter/material.dart';

class BeforeAfterSection extends StatelessWidget {
  const BeforeAfterSection({super.key});

  Widget buildImage(
    String title,
    Color backgroundColor, {
    required bool isBefore,
  }) {
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(
                height: 200,
                width: double.infinity,
                color: backgroundColor,
                child: CustomPaint(
                  painter: HousePainter(isBefore: isBefore),
                  child: const SizedBox.expand(),
                ),
              ),
            ),

            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: const Text(
            'Before / After',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF858095),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            buildImage('Before', const Color(0xFFD0EAF5), isBefore: true),

            const SizedBox(width: 15),

            buildImage('After', const Color(0xFFD0EAF5), isBefore: false),
          ],
        ),
      ],
    );
  }
}

class HousePainter extends CustomPainter {
  final bool isBefore;

  HousePainter({required this.isBefore});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Ground
    paint.color = const Color(0xFFD2D0C5);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.72, size.width, size.height * 0.28),
      paint,
    );

    // House
    paint.color = const Color(0xFFECC99B);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.12,
        size.height * 0.2,
        size.width * 0.58,
        size.height * 0.52,
      ),
      paint,
    );

    // Roof
    paint.color = const Color(0xFFAC6048);
    final roof = Path()
      ..moveTo(size.width * 0.05, size.height * 0.2)
      ..lineTo(size.width * 0.42, size.height * 0.0)
      ..lineTo(size.width * 0.8, size.height * 0.2)
      ..close();

    canvas.drawPath(roof, paint);

    // Windows
    paint.color = const Color(0xFF80B8D8);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.2,
        size.height * 0.38,
        size.width * 0.11,
        size.height * 0.15,
      ),
      paint,
    );

    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.38,
        size.height * 0.38,
        size.width * 0.11,
        size.height * 0.15,
      ),
      paint,
    );

    // Door
    paint.color = const Color(0xFF765237);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.56,
        size.height * 0.38,
        size.width * 0.12,
        size.height * 0.34,
      ),
      paint,
    );

    if (isBefore) {
      // Garbage
      paint.color = const Color(0xFF655344);
      canvas.drawOval(
        Rect.fromLTWH(
          size.width * 0.38,
          size.height * 0.72,
          size.width * 0.48,
          size.height * 0.24,
        ),
        paint,
      );

      paint.color = const Color(0xFFE46C60);
      canvas.drawCircle(
        Offset(size.width * 0.52, size.height * 0.74),
        12,
        paint,
      );

      paint.color = const Color(0xFF6D9EC8);
      canvas.drawCircle(
        Offset(size.width * 0.69, size.height * 0.77),
        10,
        paint,
      );
    } else {
      // Tree
      paint.color = const Color(0xFF795436);
      canvas.drawRect(
        Rect.fromLTWH(
          size.width * 0.79,
          size.height * 0.48,
          size.width * 0.04,
          size.height * 0.25,
        ),
        paint,
      );

      paint.color = const Color(0xFF48AE78);
      canvas.drawCircle(
        Offset(size.width * 0.81, size.height * 0.4),
        32,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant HousePainter oldDelegate) {
    return oldDelegate.isBefore != isBefore;
  }
}
