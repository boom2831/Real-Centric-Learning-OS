import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_progress_widget.dart';
import '../widgets/notification_overlay.dart';
import 'weekly_reality_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _mascotController;
  late Animation<double> _mascotBounce;

  @override
  void initState() {
    super.initState();
    _mascotController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _mascotBounce = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _mascotController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _mascotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF7EC8E3), Color(0xFFB8DFF5), Color(0xFFD6EFFC)],
                  ),
                ),
              ),
            ),
          ),
          Positioned(top: -60,  right: -60, child: _Blob(size: 220, color: const Color(0xFF9B7FD4).withOpacity(0.38))),
          Positioned(top: 200,  left: -40,  child: _Blob(size: 170, color: const Color(0xFF56CCF2).withOpacity(0.32))),
          Positioned(top: 400,  right: -30, child: _Blob(size: 190, color: const Color(0xFFB39DDB).withOpacity(0.30))),
          Positioned(top: 580,  left: 20,   child: _Blob(size: 150, color: const Color(0xFF81D4FA).withOpacity(0.32))),
          Positioned(top: 750,  right: 10,  child: _Blob(size: 170, color: const Color(0xFF9B7FD4).withOpacity(0.24))),
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 12, blur: 6, lightIntensity: 0.6, glassColor: Color(0x28FFFFFF),
            ),
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 16),
                    _buildHeroSection(),
                    const SizedBox(height: 24),
                    _buildProgressCard(),
                    const SizedBox(height: 16),
                    _buildRealityCard(),
                    const SizedBox(height: 16),
                    _buildContinueLearning(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Hi Olivia',
            style: AppTextStyles.heading(fontSize: 28, color: Colors.white).copyWith(
              shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
            ),
          ),
          Row(
            children: [
              _LiquidIconButton(icon: Icons.notifications_none_rounded, onTap: () => showNotificationOverlay(context), size: 44),
              const SizedBox(width: 10),
              _LiquidIconButton(icon: Icons.account_circle_rounded, onTap: () {}, size: 44),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: SizedBox(
        height: 210,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0, top: 35,
              child: _SpeechBubble(text: 'Ready to learn\nsomething\nimpactful today?'),
            ),
            Positioned(
              right: -20, bottom: -20,
              child: AnimatedBuilder(
                animation: _mascotBounce,
                builder: (_, child) => Transform.translate(offset: Offset(0, _mascotBounce.value), child: child),
                child: GestureDetector(
                  onTap: () => _mascotController.forward(from: 0),
                  child: SizedBox(
                    width: 200, height: 220,
                    child: Image.asset(
                      'assets/images/mascot_home.png',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Center(child: Text('🐱', style: TextStyle(fontSize: 80))),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Progress', style: AppTextStyles.heading(fontSize: 16)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const CircularProgressWidget(progress: 0.30, size: 68, strokeWidth: 6, label: '30%'),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatItem(label: 'Concept', value: '54/75'),
                            _VertDivider(),
                            _StatItem(label: 'Quizzes', value: '28'),
                            _VertDivider(),
                            _StatItem(label: 'Streak', value: '12 Days'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: CustomPaint(painter: _WhiteInnerGlowPainter(radius: 25)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRealityCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: SizedBox(
          height: 160,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(borderRadius: BorderRadius.circular(25),
                  child: Image.asset(
                    'assets/images/solar_bg.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF4A90D9), Color(0xFF87CEEB)])),
                      child: const Center(child: Icon(Icons.solar_power_rounded, size: 60, color: Colors.white54)),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: ClipRRect(borderRadius: BorderRadius.circular(25),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft, end: Alignment.centerRight,
                        colors: [Colors.black.withOpacity(0.48), Colors.transparent],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16, top: 16, bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('This Week in Reality', style: AppTextStyles.heading(fontSize: 15, color: Colors.white)),
                        const SizedBox(height: 4),
                        Text('Solar Energy is powering\nRural Rajasthan',
                            style: GoogleFonts.shantellSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withOpacity(0.9))),
                      ],
                    ),
                    _LiquidButton(
                      label: 'View Case Study',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WeeklyRealityScreen()),
                      ),
                    ),
                  ],
                ),
              ),
              // Chromatic inner glow — orange top-left, purple bottom-right
              Positioned.fill(
                child: CustomPaint(painter: _ChromaticInnerGlowPainter(radius: 25)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinueLearning() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Continue Learning', style: AppTextStyles.heading(fontSize: 16)),
                  const SizedBox(height: 12),
                  _LearningItem(imagePath: 'assets/images/photosynthesis.jpg', title: 'Photosythesis', subtitle: '4 Chapters', progress: 0.30),
                ],
              ),
            ),
            Positioned.fill(
              child: CustomPaint(painter: _WhiteInnerGlowPainter(radius: 25)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;
  const _Blob({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}

class _SpeechBubble extends StatelessWidget {
  final String text;
  const _SpeechBubble({required this.text});
  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      shape: LiquidRoundedRectangle(borderRadius: 20),
      child: Container(
        width: 220,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Text(text, style: GoogleFonts.shantellSans(
          fontSize: 22, fontWeight: FontWeight.w400, color: AppColors.purpleAccent, height: 1.35,
        )),
      ),
    );
  }
}

class _LiquidIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  const _LiquidIconButton({required this.icon, required this.onTap, this.size = 36});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        splashColor: Colors.white.withOpacity(0.3),
        child: LiquidGlass(
          shape: LiquidOval(),
          child: SizedBox(width: size, height: size, child: Icon(icon, size: size * 0.55, color: Colors.white)),
        ),
      ),
    );
  }
}

class _LiquidButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _LiquidButton({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withOpacity(0.85),
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        splashColor: AppColors.purpleAccent.withOpacity(0.2),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.9), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            label,
            style: GoogleFonts.shantellSans(
                fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textDark),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label,
            style: GoogleFonts.shantellSans(
                fontSize: 11,
                fontWeight: FontWeight.w500, // Medium
                color: AppColors.textMid)),
        const SizedBox(height: 2),
        Text(value,
            style: GoogleFonts.shantellSans(
                fontSize: 14,
                fontWeight: FontWeight.w500, // Medium
                color: AppColors.textDark)),
      ],
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(width: 1, height: 32, color: Colors.grey.withOpacity(0.25));
}

class _LearningItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final double progress;
  const _LearningItem({required this.imagePath, required this.title, required this.subtitle, required this.progress});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: 64, height: 64,
            child: Image.asset(imagePath, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFD4EED4),
                  child: const Center(child: Text('🌻', style: TextStyle(fontSize: 28))),
                )),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.heading(fontSize: 15, color: AppColors.purpleAccent)),
              Text(subtitle, style: GoogleFonts.shantellSans(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textMid)),
            ],
          ),
        ),
        CircularProgressWidget(progress: progress, size: 56, strokeWidth: 5, label: '${(progress * 100).toInt()}%'),
      ],
    );
  }
}


/// Subtle white inner glow for progress & continue learning cards.
class _WhiteInnerGlowPainter extends CustomPainter {
  final double radius;
  _WhiteInnerGlowPainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final rr = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas.save();
    canvas.clipRRect(rr);
    // Single soft white stroke hugging the inner edge
    canvas.drawRRect(
      rr,
      Paint()
        ..color = Colors.white.withOpacity(0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_WhiteInnerGlowPainter old) => false;
}

/// Half-orange / half-purple inner glow for the reality card.
class _ChromaticInnerGlowPainter extends CustomPainter {
  final double radius;
  _ChromaticInnerGlowPainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final rr = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas.save();
    canvas.clipRRect(rr);

    // Orange glow — top-left corner
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(-1, -1, size.width, size.height),
        Radius.circular(radius),
      ),
      Paint()
        ..color = const Color(0x55F67F00)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // Purple glow — bottom-right corner
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(1, 1, size.width, size.height),
        Radius.circular(radius),
      ),
      Paint()
        ..color = const Color(0x55CC00FF)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ChromaticInnerGlowPainter old) => false;
}