import 'package:flutter/material.dart';
import 'dart:math';
import '../services/audio_service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/celebration_overlay.dart';

class ShapesScreen extends StatefulWidget {
  const ShapesScreen({super.key});

  @override
  State<ShapesScreen> createState() => _ShapesScreenState();
}

class _ShapesScreenState extends State<ShapesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _audioService.speak('Aprende formas geométricas');
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Formas Geométricas'),
          backgroundColor: AppColors.warning,
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Círculo'),
              Tab(text: 'Cuadrado'),
              Tab(text: 'Triángulo'),
              Tab(text: 'Rectángulo'),
              Tab(text: 'Estrella'),
              Tab(text: 'Óvalo'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            _ShapeLesson(ShapeType.circle),
            _ShapeLesson(ShapeType.square),
            _ShapeLesson(ShapeType.triangle),
            _ShapeLesson(ShapeType.rectangle),
            _ShapeLesson(ShapeType.star),
            _ShapeLesson(ShapeType.oval),
          ],
        ),
      ),
    );
  }
}

enum ShapeType { circle, square, triangle, rectangle, star, oval }

class _ShapeLesson extends StatefulWidget {
  final ShapeType shapeType;

  const _ShapeLesson(this.shapeType);

  @override
  State<_ShapeLesson> createState() => _ShapeLessonState();
}

class _ShapeLessonState extends State<_ShapeLesson> {
  late int correctShape;
  late List<ShapeType> options;
  int? selectedShape;
  bool showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    correctShape = random.nextInt(100);
    final allShapes = [
      ShapeType.circle,
      ShapeType.square,
      ShapeType.triangle,
      ShapeType.rectangle,
      ShapeType.star,
      ShapeType.oval,
    ];
    options = [widget.shapeType];
    allShapes.remove(widget.shapeType);
    options.addAll(allShapes.take(3));
    options.shuffle();
    selectedShape = null;
    showCelebration = false;
    _audioService.speak('Busca el ${_getShapeName(widget.shapeType)}');
  }

  String _getShapeName(ShapeType type) {
    switch (type) {
      case ShapeType.circle:
        return 'círculo';
      case ShapeType.square:
        return 'cuadrado';
      case ShapeType.triangle:
        return 'triángulo';
      case ShapeType.rectangle:
        return 'rectángulo';
      case ShapeType.star:
        return 'estrella';
      case ShapeType.oval:
        return 'óvalo';
    }
  }

  void _selectShape(ShapeType shape) {
    setState(() {
      selectedShape = options.indexOf(shape);
    });
    if (shape == widget.shapeType) {
      setState(() {
        showCelebration = true;
      });
      _audioService.speak('¡Correcto! Es un ${_getShapeName(widget.shapeType)}');
    } else {
      _audioService.speak('Intenta de nuevo');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Busca: ${_getShapeName(widget.shapeType)}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 50),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.warning, width: 2),
                ),
                child: CustomPaint(
                  painter: _ShapePainter(widget.shapeType),
                  size: const Size(200, 200),
                ),
              ),
              const SizedBox(height: 50),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: List.generate(
                  options.length,
                  (index) => GestureDetector(
                    onTap: () => _selectShape(options[index]),
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: selectedShape == index
                            ? (options[index] == widget.shapeType ? Colors.green : Colors.red)
                            : AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selectedShape == index
                              ? Colors.white
                              : AppColors.warning,
                          width: selectedShape == index ? 3 : 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CustomPaint(
                        painter: _ShapePainter(options[index]),
                        size: const Size(60, 60),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Nueva pregunta'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.warning,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: _generateQuestion,
              ),
            ],
          ),
        ),
        CelebrationOverlay(
          show: showCelebration,
          message: '¡Identificaste la forma!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}

class _ShapePainter extends CustomPainter {
  final ShapeType shapeType;

  _ShapePainter(this.shapeType);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.warning
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);

    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, size.width / 2.5, paint);
        break;
      case ShapeType.square:
        final side = size.width * 0.6;
        canvas.drawRect(
          Rect.fromCenter(center: center, width: side, height: side),
          paint,
        );
        break;
      case ShapeType.triangle:
        final path = Path()
          ..moveTo(center.dx, center.dy - size.width / 3)
          ..lineTo(center.dx + size.width / 3, center.dy + size.width / 3)
          ..lineTo(center.dx - size.width / 3, center.dy + size.width / 3)
          ..close();
        canvas.drawPath(path, paint);
        break;
      case ShapeType.rectangle:
        canvas.drawRect(
          Rect.fromCenter(center: center, width: size.width * 0.7, height: size.height * 0.5),
          paint,
        );
        break;
      case ShapeType.star:
        _drawStar(canvas, center, size.width / 2.5, paint);
        break;
      case ShapeType.oval:
        canvas.drawOval(
          Rect.fromCenter(center: center, width: size.width * 0.8, height: size.height * 0.5),
          paint,
        );
        break;
    }
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final angle = (i * 36 * 3.14159 / 180) - 3.14159 / 2;
      final r = i.isEven ? radius : radius * 0.4;
      final x = center.dx + r * cos(angle);
      final y = center.dy + r * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ShapePainter oldDelegate) => oldDelegate.shapeType != shapeType;
}
