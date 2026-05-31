import 'package:flutter/material.dart';
import 'dart:math';
import '../services/audio_service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/celebration_overlay.dart';

class ColorsScreen extends StatefulWidget {
  const ColorsScreen({super.key});

  @override
  State<ColorsScreen> createState() => _ColorsScreenState();
}

class _ColorsScreenState extends State<ColorsScreen> {
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    _audioService.speak('Aprende colores');
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Colores'),
          backgroundColor: AppColors.success,
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Rojo'),
              Tab(text: 'Azul'),
              Tab(text: 'Verde'),
              Tab(text: 'Amarillo'),
              Tab(text: 'Morado'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _ColorLesson(AppColors.shapeRed, 'Rojo'),
            _ColorLesson(AppColors.shapeBlue, 'Azul'),
            _ColorLesson(AppColors.shapeGreen, 'Verde'),
            _ColorLesson(AppColors.shapeYellow, 'Amarillo'),
            _ColorLesson(AppColors.shapePurple, 'Morado'),
          ],
        ),
      ),
    );
  }
}

class _ColorLesson extends StatefulWidget {
  final Color color;
  final String colorName;

  const _ColorLesson(this.color, this.colorName);

  @override
  State<_ColorLesson> createState() => _ColorLessonState();
}

class _ColorLessonState extends State<_ColorLesson> {
  late Color correctColor;
  late List<Color> options;
  int? selectedColor;
  bool showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    correctColor = widget.color;
    options = [
      widget.color,
      AppColors.shapeRed,
      AppColors.shapeBlue,
      AppColors.shapeGreen,
      AppColors.shapeYellow,
      AppColors.shapePurple,
    ];
    options.remove(widget.color);
    options.insert(0, widget.color);
    options.shuffle();
    selectedColor = null;
    showCelebration = false;
    _audioService.speak('Busca el color ${widget.colorName}');
  }

  void _selectColor(int index) {
    setState(() {
      selectedColor = index;
    });
    if (options[index] == widget.color) {
      setState(() {
        showCelebration = true;
      });
      _audioService.speak('¡Correcto! Es ${widget.colorName}');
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
                'Busca: ${widget.colorName}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: widget.color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    widget.colorName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              const Text(
                'Toca los colores para clasificarlos',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: List.generate(
                  options.length,
                  (index) => GestureDetector(
                    onTap: () => _selectColor(index),
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: options[index],
                        shape: BoxShape.circle,
                        border: selectedColor == index
                            ? Border.all(color: Colors.white, width: 4)
                            : Border.all(color: Colors.grey.shade300, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: options[index].withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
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
                  backgroundColor: AppColors.success,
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
          message: '¡Identificaste el color!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}
