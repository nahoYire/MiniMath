import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const MiniMathApp());
}

class MiniMathApp extends StatelessWidget {
  const MiniMathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiniMath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          bodyLarge: TextStyle(fontSize: 18),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _tts.setLanguage('es-ES');
    _tts.setSpeechRate(0.45);
    _tts.setVolume(1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _tts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await _tts.speak(text);
  }

  void _openScreen(Widget screen, String label) {
    _speak('Vamos a $label');
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF4FF),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text('MiniMath'),
        backgroundColor: const Color(0xFF5B6CE5),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScaleTransition(
                scale: _pulse,
                child: const ElephantHeader(),
              ),
              const SizedBox(height: 20),
              const Text(
                'Aprende jugando con números, formas y colores',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    HomeCard(
                      color: const Color(0xFF74C4FF),
                      icon: Icons.calculate,
                      title: 'Matemáticas',
                      subtitle: 'Suma, resta, mult y div',
                      onTap: () => _openScreen(const MathMenuScreen(), 'Matemáticas'),
                    ),
                    HomeCard(
                      color: const Color(0xFFF9A826),
                      icon: Icons.category,
                      title: 'Formas',
                      subtitle: 'Identifica figuras',
                      onTap: () => _openScreen(const ShapesMenuScreen(), 'Formas'),
                    ),
                    HomeCard(
                      color: const Color(0xFF6ACB8E),
                      icon: Icons.palette,
                      title: 'Colores',
                      subtitle: 'Clasifica y aprende',
                      onTap: () => _openScreen(const ColorsScreen(), 'Colores'),
                    ),
                    HomeCard(
                      color: const Color(0xFFDC76FF),
                      icon: Icons.videogame_asset,
                      title: 'Juegos',
                      subtitle: 'Memoria y rompecabezas',
                      onTap: () => _openScreen(const GameMenuScreen(), 'Juegos educativos'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.star),
                  label: const Text('Recompensas'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B6CE5),
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => _openScreen(const RewardsScreen(), 'Recompensas'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ElephantHeader extends StatelessWidget {
  const ElephantHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5B6CE5), Color(0xFF4B8CFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 8,
                top: 8,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const Icon(Icons.pets, size: 68, color: Colors.white),
            ],
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Hola, soy Elfy 🐘', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Vamos a descubrir números, formas y colores juntos.', style: TextStyle(color: Colors.white70, fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HomeCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const HomeCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 42, color: Colors.white),
            const Spacer(),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

class MathMenuScreen extends StatelessWidget {
  const MathMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LearningScreen(
      title: 'Matemáticas',
      description: 'Práctica suma, resta, multiplicación y división.',
      items: [
        LearningItem(title: 'Números 0-100', icon: Icons.format_list_numbered),
        LearningItem(title: 'Sumas', icon: Icons.add),
        LearningItem(title: 'Restas', icon: Icons.remove),
        LearningItem(title: 'Multiplicación', icon: Icons.close),
        LearningItem(title: 'División', icon: Icons.divide),
      ],
    );
  }
}

class ShapesMenuScreen extends StatelessWidget {
  const ShapesMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LearningScreen(
      title: 'Formas',
      description: 'Descubre y relaciona figuras geométricas.',
      items: [
        LearningItem(title: 'Círculo', icon: Icons.circle_outlined),
        LearningItem(title: 'Cuadrado', icon: Icons.square_outlined),
        LearningItem(title: 'Triángulo', icon: Icons.change_history),
        LearningItem(title: 'Rectángulo', icon: Icons.rectangle_outlined),
        LearningItem(title: 'Estrella', icon: Icons.star_border),
        LearningItem(title: 'Óvalo', icon: Icons.egg_outlined),
      ],
    );
  }
}

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LearningScreen(
      title: 'Colores',
      description: 'Aprende colores y juega con objetos.',
      items: [
        LearningItem(title: 'Rojo', icon: Icons.circle, color: Colors.red),
        LearningItem(title: 'Azul', icon: Icons.circle, color: Colors.blue),
        LearningItem(title: 'Verde', icon: Icons.circle, color: Colors.green),
        LearningItem(title: 'Amarillo', icon: Icons.circle, color: Colors.yellow),
        LearningItem(title: 'Morado', icon: Icons.circle, color: Colors.purple),
      ],
    );
  }
}

class GameMenuScreen extends StatelessWidget {
  const GameMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LearningScreen(
      title: 'Juegos educativos',
      description: 'Memoria, rompecabezas y secuencias divertidas.',
      items: [
        LearningItem(title: 'Memorama', icon: Icons.memory),
        LearningItem(title: 'Rompecabezas', icon: Icons.extension),
        LearningItem(title: 'Completa la secuencia', icon: Icons.timeline),
        LearningItem(title: 'Busca la forma', icon: Icons.search),
      ],
    );
  }
}

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recompensas'), backgroundColor: const Color(0xFF5B6CE5)),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEEF4FF), Color(0xFFE4E9FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('Estrellas ganadas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(
                5,
                (index) => const RewardBadge(label: '⭐ Estrella', color: Color(0xFFF9A826)),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Medallas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                RewardBadge(label: '🏅 Nivel 1', color: Color(0xFF6ACB8E)),
                RewardBadge(label: '🏅 Nivel 2', color: Color(0xFF74C4FF)),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Personajes desbloqueados', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const RewardBadge(label: 'Elefante Elfy', color: Color(0xFF5B6CE5)),
          ],
        ),
      ),
    );
  }
}

class RewardBadge extends StatelessWidget {
  final String label;
  final Color color;

  const RewardBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}

class _LearningScreen extends StatelessWidget {
  final String title;
  final String description;
  final List<LearningItem> items;

  const _LearningScreen({super.key, required this.title, required this.description, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: const Color(0xFF5B6CE5)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description, style: const TextStyle(fontSize: 18, color: Colors.black87)),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      elevation: 4,
                    ),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => LearningDetailScreen(item: item),
                    )),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: item.color?.withOpacity(0.15) ?? Colors.indigo.withOpacity(0.15),
                          child: Icon(item.icon, color: item.color ?? Colors.indigo),
                        ),
                        const SizedBox(width: 16),
                        Expanded(child: Text(item.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                        const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.black45),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LearningItem {
  final String title;
  final IconData icon;
  final Color? color;

  LearningItem({required this.title, required this.icon, this.color});
}

class LearningDetailScreen extends StatefulWidget {
  final LearningItem item;

  const LearningDetailScreen({super.key, required this.item});

  @override
  State<LearningDetailScreen> createState() => _LearningDetailScreenState();
}

class _LearningDetailScreenState extends State<LearningDetailScreen> {
  bool _showConfetti = false;
  bool _correctAnswer = false;

  void _completeAction() {
    setState(() {
      _showConfetti = true;
      _correctAnswer = true;
    });
    Future.delayed(const Duration(milliseconds: 1200), () {
      setState(() {
        _showConfetti = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.title), backgroundColor: const Color(0xFF5B6CE5)),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFFFFF), Color(0xFFEFF4FF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.item.title, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Text('Toca las respuestas correctas y observa cómo Elfy celebra contigo.', style: TextStyle(fontSize: 17, color: Colors.black87)),
                const SizedBox(height: 24),
                Expanded(
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 36),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 18, offset: const Offset(0, 12)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.emoji_objects, size: 54, color: Color(0xFF5B6CE5)),
                          const SizedBox(height: 18),
                          Text('Actividad de ${widget.item.title.toLowerCase()}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          const Text('Presiona el botón para completar la actividad y recibir tu recompensa.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.black54)),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('Completar actividad'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B6CE5),
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                            ),
                            onPressed: _completeAction,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_showConfetti)
            const Positioned.fill(
              child: ConfettiOverlay(),
            ),
          if (_correctAnswer)
            const Positioned(
              bottom: 24,
              left: 20,
              right: 20,
              child: CelebrationBanner(),
            ),
        ],
      ),
    );
  }
}

class ConfettiOverlay extends StatelessWidget {
  const ConfettiOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _ConfettiPainter(),
        child: Container(),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const colors = [Colors.pink, Colors.blue, Colors.yellow, Colors.green, Colors.purple];
    final paint = Paint();
    for (var i = 0; i < 24; i++) {
      paint.color = colors[i % colors.length];
      final x = size.width * (i / 24);
      final y = size.height * ((i * 7 % 23) / 24);
      canvas.drawCircle(Offset(x + 24, y + 16), 8, paint);
      canvas.drawRect(Rect.fromCenter(center: Offset(x + 34, y + 34), width: 10, height: 4), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CelebrationBanner extends StatelessWidget {
  const CelebrationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 18, offset: const Offset(0, 10))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.celebration, color: Color(0xFFF9A826), size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Text('¡Perfecto! 🌟 Has completado la actividad y ganaste estrellas.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
