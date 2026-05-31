import 'package:flutter/material.dart';
import 'dart:math';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/celebration_overlay.dart';

class MathScreen extends StatefulWidget {
  const MathScreen({super.key});

  @override
  State<MathScreen> createState() => _MathScreenState();
}

class _MathScreenState extends State<MathScreen> with SingleTickerProviderStateMixin {
  int selectedModule = -1;
  final AudioService _audioService = AudioService();
  final ProgressService _progressService = ProgressService();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _audioService.speak('Elige una actividad de matemáticas');
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Matemáticas'),
          backgroundColor: AppColors.secondary,
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.oneK), text: 'Números'),
              Tab(icon: Icon(Icons.add), text: 'Suma'),
              Tab(icon: Icon(Icons.remove), text: 'Resta'),
              Tab(icon: Icon(Icons.close), text: 'Mult.'),
              Tab(icon: Icon(Icons.divide), text: 'Div.'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _NumbersActivity(),
            _AdditionActivity(),
            _SubtractionActivity(),
            _MultiplicationActivity(),
            _DivisionActivity(),
          ],
        ),
      ),
    );
  }
}

class _NumbersActivity extends StatefulWidget {
  @override
  State<_NumbersActivity> createState() => _NumbersActivityState();
}

class _NumbersActivityState extends State<_NumbersActivity> {
  late int _currentNumber;
  bool _showCelebration = false;
  final AudioService _audioService = AudioService();
  final ProgressService _progressService = ProgressService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _currentNumber = random.nextInt(101);
    _audioService.speak('Número: $_currentNumber');
  }

  void _nextNumber() {
    setState(() {
      _currentNumber = random.nextInt(101);
      _showCelebration = false;
    });
    _audioService.speak('Número: $_currentNumber');
  }

  void _celebrate() {
    setState(() {
      _showCelebration = true;
    });
    _audioService.speak('¡Excelente! Número identificado');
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
              const Text(
                'Identifica el número',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondary,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '$_currentNumber',
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.check),
                label: const Text('Correcto'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: _celebrate,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Siguiente'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.warning,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: _nextNumber,
              ),
            ],
          ),
        ),
        CelebrationOverlay(
          show: _showCelebration,
          message: '¡Identificaste el número!',
          onDismiss: _nextNumber,
        ),
      ],
    );
  }
}

class _AdditionActivity extends StatefulWidget {
  @override
  State<_AdditionActivity> createState() => _AdditionActivityState();
}

class _AdditionActivityState extends State<_AdditionActivity> {
  late int _num1, _num2, _correctAnswer;
  late List<int> _options;
  int? _selectedAnswer;
  bool _showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    _num1 = random.nextInt(20) + 1;
    _num2 = random.nextInt(20) + 1;
    _correctAnswer = _num1 + _num2;
    _options = [
      _correctAnswer,
      _correctAnswer + random.nextInt(5) + 1,
      _correctAnswer - random.nextInt(5) - 1,
      _correctAnswer + random.nextInt(10) + 5,
    ]..shuffle();
    _selectedAnswer = null;
    _showCelebration = false;
    _audioService.speak('¿Cuánto es $_num1 más $_num2?');
  }

  void _selectAnswer(int answer) {
    setState(() {
      _selectedAnswer = answer;
    });
    if (answer == _correctAnswer) {
      setState(() {
        _showCelebration = true;
      });
      _audioService.speak('¡Correcto! La respuesta es $_correctAnswer');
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
              const Text('¿Cuánto es?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.secondary, width: 3),
                ),
                child: Text(
                  '$_num1 + $_num2 = ?',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _options
                    .map((option) => AnswerButton(
                          label: '$option',
                          isCorrect: option == _correctAnswer,
                          isSelected: _selectedAnswer == option,
                          showFeedback: _selectedAnswer == option,
                          onPressed: () => _selectAnswer(option),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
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
          show: _showCelebration,
          message: '¡Respuesta correcta!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}

class _SubtractionActivity extends StatefulWidget {
  @override
  State<_SubtractionActivity> createState() => _SubtractionActivityState();
}

class _SubtractionActivityState extends State<_SubtractionActivity> {
  late int _num1, _num2, _correctAnswer;
  late List<int> _options;
  int? _selectedAnswer;
  bool _showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    _num1 = random.nextInt(30) + 10;
    _num2 = random.nextInt(_num1);
    _correctAnswer = _num1 - _num2;
    _options = [
      _correctAnswer,
      _correctAnswer + random.nextInt(5) + 1,
      _correctAnswer - random.nextInt(5) - 1,
      _correctAnswer + random.nextInt(10) + 5,
    ]..shuffle();
    _selectedAnswer = null;
    _showCelebration = false;
    _audioService.speak('¿Cuánto es $_num1 menos $_num2?');
  }

  void _selectAnswer(int answer) {
    setState(() {
      _selectedAnswer = answer;
    });
    if (answer == _correctAnswer) {
      setState(() {
        _showCelebration = true;
      });
      _audioService.speak('¡Correcto! La respuesta es $_correctAnswer');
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
              const Text('¿Cuánto es?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.warning, width: 3),
                ),
                child: Text(
                  '$_num1 - $_num2 = ?',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _options
                    .map((option) => AnswerButton(
                          label: '$option',
                          isCorrect: option == _correctAnswer,
                          isSelected: _selectedAnswer == option,
                          showFeedback: _selectedAnswer == option,
                          onPressed: () => _selectAnswer(option),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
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
          show: _showCelebration,
          message: '¡Respuesta correcta!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}

class _MultiplicationActivity extends StatefulWidget {
  @override
  State<_MultiplicationActivity> createState() => _MultiplicationActivityState();
}

class _MultiplicationActivityState extends State<_MultiplicationActivity> {
  late int _num1, _num2, _correctAnswer;
  late List<int> _options;
  int? _selectedAnswer;
  bool _showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    _num1 = random.nextInt(10) + 2;
    _num2 = random.nextInt(10) + 2;
    _correctAnswer = _num1 * _num2;
    _options = [
      _correctAnswer,
      _correctAnswer + random.nextInt(10) + 5,
      _correctAnswer - random.nextInt(10) - 5,
      _correctAnswer + random.nextInt(20) + 10,
    ]..shuffle();
    _selectedAnswer = null;
    _showCelebration = false;
    _audioService.speak('¿Cuánto es $_num1 por $_num2?');
  }

  void _selectAnswer(int answer) {
    setState(() {
      _selectedAnswer = answer;
    });
    if (answer == _correctAnswer) {
      setState(() {
        _showCelebration = true;
      });
      _audioService.speak('¡Correcto! La respuesta es $_correctAnswer');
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
              const Text('¿Cuánto es?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary, width: 3),
                ),
                child: Text(
                  '$_num1 × $_num2 = ?',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _options
                    .map((option) => AnswerButton(
                          label: '$option',
                          isCorrect: option == _correctAnswer,
                          isSelected: _selectedAnswer == option,
                          showFeedback: _selectedAnswer == option,
                          onPressed: () => _selectAnswer(option),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Nueva pregunta'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: _generateQuestion,
              ),
            ],
          ),
        ),
        CelebrationOverlay(
          show: _showCelebration,
          message: '¡Respuesta correcta!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}

class _DivisionActivity extends StatefulWidget {
  @override
  State<_DivisionActivity> createState() => _DivisionActivityState();
}

class _DivisionActivityState extends State<_DivisionActivity> {
  late int _num1, _num2, _correctAnswer;
  late List<int> _options;
  int? _selectedAnswer;
  bool _showCelebration = false;
  final AudioService _audioService = AudioService();
  final random = Random();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    _correctAnswer = random.nextInt(10) + 2;
    _num2 = random.nextInt(8) + 2;
    _num1 = _correctAnswer * _num2;
    _options = [
      _correctAnswer,
      _correctAnswer + random.nextInt(5) + 1,
      _correctAnswer - random.nextInt(5) - 1,
      _correctAnswer + random.nextInt(10) + 5,
    ]..shuffle();
    _selectedAnswer = null;
    _showCelebration = false;
    _audioService.speak('¿Cuánto es $_num1 entre $_num2?');
  }

  void _selectAnswer(int answer) {
    setState(() {
      _selectedAnswer = answer;
    });
    if (answer == _correctAnswer) {
      setState(() {
        _showCelebration = true;
      });
      _audioService.speak('¡Correcto! La respuesta es $_correctAnswer');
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
              const Text('¿Cuánto es?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.success, width: 3),
                ),
                child: Text(
                  '$_num1 ÷ $_num2 = ?',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _options
                    .map((option) => AnswerButton(
                          label: '$option',
                          isCorrect: option == _correctAnswer,
                          isSelected: _selectedAnswer == option,
                          showFeedback: _selectedAnswer == option,
                          onPressed: () => _selectAnswer(option),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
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
          show: _showCelebration,
          message: '¡Respuesta correcta!',
          onDismiss: _generateQuestion,
        ),
      ],
    );
  }
}
