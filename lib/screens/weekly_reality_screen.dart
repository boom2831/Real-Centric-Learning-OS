import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';

class WeeklyRealityScreen extends StatelessWidget {
  const WeeklyRealityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset('assets/images/background.jpg', fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: const Color(0xFF7EC8E3))),
          ),
          Positioned(top: -60, right: -60, child: _blob(220, const Color(0xFF9B7FD4), 0.35)),
          Positioned(top: 300, left: -40,  child: _blob(170, const Color(0xFF56CCF2), 0.30)),
          Positioned(top: 550, right: -30, child: _blob(190, const Color(0xFFB39DDB), 0.28)),
          // Glass tint layer
          IgnorePointer(
            child: LiquidGlassLayer(
              settings: const LiquidGlassSettings(thickness: 12, blur: 6, lightIntensity: 0.6, glassColor: Color(0x28FFFFFF)),
              child: const SizedBox.expand(),
            ),
          ),
          // Content
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 16),
                  _buildHeroCard(),
                  const SizedBox(height: 20),
                  _buildExplanationCard(),
                  const SizedBox(height: 16),
                  _buildWhyMattersCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blob(double size, Color color, double opacity) => Container(
    width: size, height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(opacity)),
  );

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 4),
          Text('Weekly Reality',
              style: AppTextStyles.heading(fontSize: 26, color: Colors.white).copyWith(
                shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
              )),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: SizedBox(
          height: 140,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.asset('assets/images/solar_bg.png', fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(colors: [Color(0xFF4A90D9), Color(0xFFE8A020)]),
                        ),
                        child: const Center(child: Icon(Icons.solar_power_rounded, size: 60, color: Colors.white54)),
                      )),
                ),
              ),
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft, end: Alignment.centerRight,
                        colors: [Colors.black.withOpacity(0.45), Colors.transparent],
                      ),
                    ),
                  ),
                ),
              ),
              // Chromatic border
              Positioned.fill(
                child: CustomPaint(painter: _ChromaticBorderPainter(radius: 25)),
              ),
              Positioned(
                left: 16, top: 16, bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('This Week in Reality',
                        style: AppTextStyles.heading(fontSize: 15, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text('Solar Energy is powering\nRural Rajasthan',
                        style: GoogleFonts.shantellSans(
                            fontSize: 12, fontWeight: FontWeight.w500,
                            color: Colors.white.withOpacity(0.9))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplanationCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Explanation', style: AppTextStyles.heading(fontSize: 16)),
              const SizedBox(height: 16),
              // Video placeholder
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_circle_outline_rounded,
                          size: 56, color: AppColors.purpleAccent.withOpacity(0.5)),
                      const SizedBox(height: 8),
                      Text('Video placeholder',
                          style: GoogleFonts.shantellSans(
                              fontSize: 14, fontWeight: FontWeight.w400,
                              color: AppColors.purpleAccent.withOpacity(0.5))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWhyMattersCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Why does this matter?', style: AppTextStyles.heading(fontSize: 16)),
              const SizedBox(height: 10),
              Text(
                'Provides clean affordable power\nand creating local jobs.',
                style: GoogleFonts.shantellSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.purpleAccent,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChromaticBorderPainter extends CustomPainter {
  final double radius;
  _ChromaticBorderPainter({required this.radius});
  @override
  void paint(Canvas canvas, Size size) {
    final rr = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas.drawRRect(rr, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [const Color(0xAAF67F00), const Color(0xAACC00FF)],
      ).createShader(Offset.zero & size)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0);
  }
  @override
  bool shouldRepaint(_ChromaticBorderPainter old) => false;
}
