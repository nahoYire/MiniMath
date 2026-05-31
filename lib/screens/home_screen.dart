import 'package:flutter/material.dart';
import '../models/user_progress.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../utils/constants.dart';
import '../widgets/elephant_character.dart';
import 'math_screen.dart';
import 'shapes_screen.dart';
import 'colors_screen.dart';
import 'games_screen.dart';
import 'rewards_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late UserProgress _userProgress;
  late AnimationController _pulseController;
  final AudioService _audioService = AudioService();
  final ProgressService _progressService = ProgressService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..repeat(reverse: true);
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await _audioService.init();
      await _progressService.init();
      _userProgress = await _progressService.loadProgress();
      setState(() {
        _isLoading = false;
      });
      await _audioService.speak('Bienvenido a MiniMath. Vamos a aprender jugando.');
    } catch (e) {
      print('Error initializing: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _audioService.dispose();
    super.dispose();
  }

  void _openScreen(Widget screen, String label) async {
    await _audioService.speak('Vamos a $label');
    if (!mounted) return;
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _saveAndRefresh() async {
    _userProgress = await _progressService.loadProgress();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElephantCharacter(size: 150, isAnimated: true),
              SizedBox(height: 30),
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Cargando MiniMath...', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: const Text('MiniMath', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          backgroundColor: AppColors.primary,
          actions: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => const RewardsScreen()))
                        .then((_) => _saveAndRefresh());
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '⭐ ${_userProgress.stars}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        '🏅 ${_userProgress.medals}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScaleTransition(
                  scale: Tween<double>(begin: 0.96, end: 1.04).animate(
                    CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, Color(0xFF4B8CFF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        const ElephantCharacter(size: 80, isAnimated: true),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('¡Hola, amigo!', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(
                                'Actividades: ${_userProgress.totalActivitiesCompleted}',
                                style: const TextStyle(color: Colors.white70, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Elige qué aprender:',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _ModuleCard(
                      color: AppColors.secondary,
                      icon: Icons.calculate,
                      title: 'Matemáticas',
                      subtitle: 'Números y operaciones',
                      onTap: () => _openScreen(const MathScreen(), 'Matemáticas'),
                    ),
                    _ModuleCard(
                      color: AppColors.warning,
                      icon: Icons.category,
                      title: 'Formas',
                      subtitle: 'Figuras geométricas',
                      onTap: () => _openScreen(const ShapesScreen(), 'Formas'),
                    ),
                    _ModuleCard(
                      color: AppColors.success,
                      icon: Icons.palette,
                      title: 'Colores',
                      subtitle: 'Aprende colores',
                      onTap: () => _openScreen(const ColorsScreen(), 'Colores'),
                    ),
                    _ModuleCard(
                      color: AppColors.purple,
                      icon: Icons.videogame_asset,
                      title: 'Juegos',
                      subtitle: 'Divertidos desafíos',
                      onTap: () => _openScreen(const GamesScreen(), 'Juegos'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleCard extends StatefulWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> with SingleTickerProviderStateMixin {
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
        scale: Tween<double>(begin: 1.0, end: 0.92).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(widget.icon, size: 42, color: Colors.white),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
