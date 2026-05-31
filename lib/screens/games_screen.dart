import 'package:flutter/material.dart';
import 'dart:math';
import '../services/audio_service.dart';
import '../utils/constants.dart';
import '../widgets/celebration_overlay.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    _audioService.speak('Juega a los juegos educativos');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Juegos Educativos'),
        backgroundColor: AppColors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _GameCard(
              title: 'Memorama',
              subtitle: 'Encuentra los pares',
              icon: Icons.memory,
              color: Colors.blue,
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MemoryGameScreen()));
              },
            ),
            const SizedBox(height: 16),
            _GameCard(
              title: 'Secuencias',
              subtitle: 'Completa el patrón',
              icon: Icons.timeline,
              color: Colors.green,
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SequenceGameScreen()));
              },
            ),
            const SizedBox(height: 16),
            _GameCard(
              title: 'Encuentra la pareja',
              subtitle: 'Emparejar números',
              icon: Icons.search,
              color: Colors.orange,
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MatchGameScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _GameCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _GameCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<_GameCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 0.95).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(widget.icon, size: 48, color: Colors.white),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  late List<int> cards;
  late List<bool> revealed;
  int? firstCard, secondCard;
  int matches = 0;
  bool showCelebration = false;
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _audioService.speak('Encuentra los pares iguales');
  }

  void _initializeGame() {
    cards = List.generate(8, (i) => i ~/ 2)..shuffle();
    revealed = List.generate(8, (_) => false);
    firstCard = null;
    secondCard = null;
    matches = 0;
    showCelebration = false;
  }

  void _cardTapped(int index) {
    if (revealed[index] || firstCard == secondCard) return;

    setState(() {
      revealed[index] = true;
    });

    if (firstCard == null) {
      setState(() {
        firstCard = index;
      });
    } else {
      setState(() {
        secondCard = index;
      });

      if (cards[firstCard!] == cards[secondCard!]) {
        matches++;
        _audioService.speak('¡Encontraste un par!');
        if (matches == 4) {
          setState(() {
            showCelebration = true;
          });
          _audioService.speak('¡Completaste el juego!');
        }
        setState(() {
          firstCard = null;
          secondCard = null;
        });
      } else {
        _audioService.speak('Intenta de nuevo');
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) {
            setState(() {
              revealed[firstCard!] = false;
              revealed[secondCard!] = false;
              firstCard = null;
              secondCard = null;
            });
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Memorama'), backgroundColor: Colors.blue),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text('Pares encontrados: $matches/4', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    children: List.generate(8, (index) {
                      return GestureDetector(
                        onTap: () => _cardTapped(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: revealed[index] ? Colors.blue : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6)
                            ],
                          ),
                          child: Center(
                            child: Text(
                              revealed[index] ? '${cards[index] + 1}' : '?',
                              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
        CelebrationOverlay(
          show: showCelebration,
          message: '¡Ganaste el Memorama!',
          onDismiss: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}

class SequenceGameScreen extends StatefulWidget {
  const SequenceGameScreen({super.key});

  @override
  State<SequenceGameScreen> createState() => _SequenceGameScreenState();
}

class _SequenceGameScreenState extends State<SequenceGameScreen> {
  late List<int> sequence;
  late List<int> userSequence;
  bool showCelebration = false;
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    sequence = [2, 4, 6, 8];
    userSequence = [];
    _audioService.speak('Completa la secuencia');
  }

  void _selectNumber(int num) {
    userSequence.add(num);
    _audioService.speak('$num');

    if (userSequence[userSequence.length - 1] != sequence[userSequence.length - 1]) {
      _audioService.speak('Incorrecto. Intenta de nuevo');
      setState(() {
        userSequence = [];
      });
      return;
    }

    if (userSequence.length == sequence.length) {
      setState(() {
        showCelebration = true;
      });
      _audioService.speak('¡Completaste la secuencia!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Completa la secuencia'), backgroundColor: Colors.green),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Progreso: ${userSequence.length}/${sequence.length}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                const Text('La secuencia es: 2, 4, 6, 8', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 40),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [2, 4, 6, 8].map((num) {
                    return GestureDetector(
                      onTap: () => _selectNumber(num),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 8)],
                        ),
                        child: Center(
                          child: Text('$num', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        CelebrationOverlay(
          show: showCelebration,
          message: '¡Ganaste!',
          onDismiss: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}

class MatchGameScreen extends StatefulWidget {
  const MatchGameScreen({super.key});

  @override
  State<MatchGameScreen> createState() => _MatchGameScreenState();
}

class _MatchGameScreenState extends State<MatchGameScreen> {
  late List<int> numbers;
  late List<int> symbols;
  late List<int> userMatches;
  int correctMatches = 0;
  bool showCelebration = false;
  final AudioService _audioService = AudioService();

  @override
  void initState() {
    super.initState();
    numbers = [1, 2, 3, 4, 5, 6];
    symbols = [1, 2, 3, 4, 5, 6]..shuffle();
    userMatches = List.generate(6, (_) => -1);
    _audioService.speak('Empareja los números iguales');
  }

  void _matchNumbers(int numberIndex, int symbolIndex) {
    if (numbers[numberIndex] == symbols[symbolIndex]) {
      setState(() {
        userMatches[numberIndex] = symbolIndex;
        correctMatches++;
      });
      _audioService.speak('¡Correcto!');

      if (correctMatches == 6) {
        setState(() {
          showCelebration = true;
        });
        _audioService.speak('¡Completaste todas las parejas!');
      }
    } else {
      _audioService.speak('Intenta de nuevo');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Encuentra la pareja'), backgroundColor: Colors.orange),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text('Parejas: $correctMatches/6', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(6, (index) {
                            return GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text('${numbers[index]}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(width: 30),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(6, (index) {
                            return GestureDetector(
                              onTap: () {
                                for (int i = 0; i < 6; i++) {
                                  if (userMatches[i] == -1) {
                                    _matchNumbers(i, index);
                                    break;
                                  }
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text('${symbols[index]}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        CelebrationOverlay(
          show: showCelebration,
          message: '¡Ganaste!',
          onDismiss: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
