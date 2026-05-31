import 'package:flutter/material.dart';

class ElephantCharacter extends StatefulWidget {
  final double size;
  final bool isAnimated;

  const ElephantCharacter({
    super.key,
    this.size = 120,
    this.isAnimated = true,
  });

  @override
  State<ElephantCharacter> createState() => _ElephantCharacterState();
}

class _ElephantCharacterState extends State<ElephantCharacter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    if (widget.isAnimated) {
      _controller = AnimationController(
        duration: const Duration(milliseconds: 1500),
        vsync: this,
      )..repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    if (widget.isAnimated) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget elephant = CustomPaint(
      painter: _ElephantPainter(),
      size: Size(widget.size, widget.size),
    );

    if (widget.isAnimated) {
      elephant = ScaleTransition(
        scale: Tween<double>(begin: 0.95, end: 1.05)
            .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
        child: elephant,
      );
    }

    return elephant;
  }
}

class _ElephantPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4A90E2)
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = const Color(0xFF2E5C8A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final w = size.width;
    final h = size.height;

    // Cuerpo
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w / 2, h * 0.6), width: w * 0.6, height: h * 0.5),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w / 2, h * 0.6), width: w * 0.6, height: h * 0.5),
      outlinePaint,
    );

    // Cabeza
    canvas.drawCircle(Offset(w / 2, h * 0.3), w * 0.28, paint);
    canvas.drawCircle(Offset(w / 2, h * 0.3), w * 0.28, outlinePaint);

    // Orejas
    canvas.drawCircle(Offset(w * 0.25, h * 0.2), w * 0.15, paint);
    canvas.drawCircle(Offset(w * 0.25, h * 0.2), w * 0.15, outlinePaint);
    canvas.drawCircle(Offset(w * 0.75, h * 0.2), w * 0.15, paint);
    canvas.drawCircle(Offset(w * 0.75, h * 0.2), w * 0.15, outlinePaint);

    // Trompa
    final trunkPath = Path()
      ..moveTo(w / 2, h * 0.45)
      ..quadraticBezierTo(w / 2 - 5, h * 0.65, w / 2, h * 0.75);
    canvas.drawPath(trunkPath, outlinePaint..strokeWidth = 3);

    // Ojos
    final eyePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.4, h * 0.25), w * 0.07, eyePaint);
    canvas.drawCircle(Offset(w * 0.6, h * 0.25), w * 0.07, eyePaint);

    // Pupilas
    final pupilPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.4, h * 0.25), w * 0.04, pupilPaint);
    canvas.drawCircle(Offset(w * 0.6, h * 0.25), w * 0.04, pupilPaint);

    // Sonrisa
    final smilePath = Path()
      ..moveTo(w * 0.35, h * 0.35)
      ..quadraticBezierTo(w / 2, h * 0.42, w * 0.65, h * 0.35);
    canvas.drawPath(smilePath, outlinePaint..strokeWidth = 2.5);

    // Patas
    const pawRadius = 0.08;
    for (var i = 0; i < 4; i++) {
      final xPos = w * (0.2 + i * 0.2);
      canvas.drawCircle(Offset(xPos, h * 0.85), w * pawRadius, paint);
      canvas.drawCircle(Offset(xPos, h * 0.85), w * pawRadius, outlinePaint);
    }
  }

  @override
  bool shouldRepaint(_ElephantPainter oldDelegate) => false;
}
