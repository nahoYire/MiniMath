import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../models/user_progress.dart';
import '../utils/constants.dart';
import '../widgets/elephant_character.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  late UserProgress _userProgress;
  final ProgressService _progressService = ProgressService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    _userProgress = await _progressService.loadProgress();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recompensas'), backgroundColor: AppColors.warning),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recompensas'),
        backgroundColor: AppColors.warning,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFFFF), AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),
            const ElephantCharacter(size: 100, isAnimated: true),
            const SizedBox(height: 20),
            const Text(
              'Tu progreso en MiniMath',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatBox(
                  icon: '⭐',
                  label: 'Estrellas',
                  value: '${_userProgress.stars}',
                  color: AppColors.warning,
                ),
                _StatBox(
                  icon: '🏅',
                  label: 'Medallas',
                  value: '${_userProgress.medals}',
                  color: AppColors.secondary,
                ),
                _StatBox(
                  icon: '✅',
                  label: 'Actividades',
                  value: '${_userProgress.totalActivitiesCompleted}',
                  color: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Estrellas ganadas
            _RewardSection(
              title: 'Estrellas Ganadas',
              items: List.generate(
                _userProgress.stars,
                (index) => const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text('⭐', style: TextStyle(fontSize: 32)),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Medallas
            _RewardSection(
              title: 'Medallas Logradas',
              items: List.generate(
                _userProgress.medals,
                (index) => Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text('🏅', style: TextStyle(fontSize: 32, color: AppColors.warning)),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Personajes desbloqueados
            _RewardSection(
              title: 'Personajes Desbloqueados',
              items: _userProgress.unlockedCharacters
                  .map((char) => Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          char,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 30),
            // Progreso por módulo
            _RewardSection(
              title: 'Progreso por Módulo',
              items: [
                _ProgressBar(
                  label: 'Matemáticas',
                  value: _userProgress.moduleProgress['math'] ?? 0,
                  color: AppColors.secondary,
                ),
                _ProgressBar(
                  label: 'Formas',
                  value: _userProgress.moduleProgress['shapes'] ?? 0,
                  color: AppColors.warning,
                ),
                _ProgressBar(
                  label: 'Colores',
                  value: _userProgress.moduleProgress['colors'] ?? 0,
                  color: AppColors.success,
                ),
                _ProgressBar(
                  label: 'Juegos',
                  value: _userProgress.moduleProgress['games'] ?? 0,
                  color: AppColors.purple,
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color color;

  const _StatBox({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _RewardSection extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _RewardSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        items.isEmpty
            ? const Text('Completa actividades para desbloquear recompensas', style: TextStyle(color: Colors.black54))
            : Wrap(
                spacing: 8,
                runSpacing: 8,
                children: items,
              ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _ProgressBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text('$value', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (value / 10).clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}
