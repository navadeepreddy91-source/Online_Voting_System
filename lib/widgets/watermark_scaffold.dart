import 'package:flutter/material.dart';

class WatermarkScaffold extends StatelessWidget {
  final Widget child;
  final String text;

  const WatermarkScaffold({
    super.key,
    required this.child,
    this.text = "SecureBallot",
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        IgnorePointer(
          child: CustomPaint(
            size: Size.infinite,
            painter: _WatermarkPainter(text),
          ),
        ),
      ],
    );
  }
}

class _WatermarkPainter extends CustomPainter {
  final String text;

  _WatermarkPainter(this.text);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(18, 0, 0, 0);
    canvas.save();

    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-0.4);

    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontSize: 80,
          fontWeight: FontWeight.w700,
          letterSpacing: 8,
          foreground: paint,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        -textPainter.width / 2,
        -textPainter.height / 2,
      ),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
