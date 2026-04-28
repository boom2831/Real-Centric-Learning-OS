import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';
import 'problem_space_screen.dart';

class ImpactItem {
  final String title;
  final String description;
  final List<String> solutions;
  final String imagePath;
  const ImpactItem({required this.title, required this.description, required this.solutions, required this.imagePath});
}

const _kImpacts = [
  ImpactItem(
    title: 'Water Scarcity',
    description: 'Many rural communities face irregular water supply due to poor rainfall, lack of storage systems, and inefficient distribution. Women and children often travel long distances daily to fetch water, affecting education and productivity.',
    solutions: ['Smart Rainwater Harvesting Network', 'Smart Irrigation System'],
    imagePath: 'assets/images/solar_bg.png',
  ),
  ImpactItem(
    title: 'Lack of Reliable Electricity',
    description: 'Frequent power cuts or complete lack of grid connectivity disrupt education, healthcare, and small businesses.',
    solutions: ['Solar Micro-Grid', 'Community Battery Storage'],
    imagePath: 'assets/images/solar_bg.png',
  ),
  ImpactItem(
    title: 'Air Pollution',
    description: 'Burning of fossil fuels and biomass leads to poor air quality, causing respiratory diseases in millions.',
    solutions: ['Clean Cookstove Program', 'Air Quality Monitoring Network'],
    imagePath: 'assets/images/solar_bg.png',
  ),
];

class ImpactScreen extends StatelessWidget {
  const ImpactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/background.jpg', fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: const Color(0xFF7EC8E3))),
          ),
          Positioned(top: -60, right: -60, child: _blob(220, const Color(0xFF9B7FD4), 0.35)),
          Positioned(top: 250, left: -40,  child: _blob(170, const Color(0xFF56CCF2), 0.30)),
          Positioned(top: 500, right: -30, child: _blob(190, const Color(0xFFB39DDB), 0.28)),
          IgnorePointer(
            child: LiquidGlassLayer(
              settings: const LiquidGlassSettings(thickness: 12, blur: 6, lightIntensity: 0.6, glassColor: Color(0x28FFFFFF)),
              child: const SizedBox.expand(),
            ),
          ),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  Center(
                    child: Text('Impact',
                        style: AppTextStyles.heading(fontSize: 30, color: Colors.white).copyWith(
                          shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
                        )),
                  ),
                  const SizedBox(height: 20),
                  ..._kImpacts.map((item) => Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                    child: GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => ProblemSpaceScreen(
                          title: item.title,
                          description: item.description,
                          solutions: item.solutions,
                        ),
                      )),
                      child: _ImpactCard(item: item),
                    ),
                  )),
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
}

class _ImpactCard extends StatelessWidget {
  final ImpactItem item;
  const _ImpactCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return LiquidGlass.withOwnLayer(
      shape: LiquidRoundedRectangle(borderRadius: 22),
      child: SizedBox(
        height: 170,
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(item.imagePath, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [Color(0xFF4A90D9), Color(0xFFE8A020)]),
                      ),
                    )),
              ),
            ),
            // Dark overlay
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Container(color: Colors.black.withOpacity(0.38)),
              ),
            ),
            // Chromatic border
            Positioned.fill(
              child: CustomPaint(painter: _ChromaticBorderPainter(radius: 22)),
            ),
            // Text content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: AppTextStyles.heading(fontSize: 16, color: Colors.white)),
                  const SizedBox(height: 8),
                  Text(item.description,
                      style: GoogleFonts.shantellSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withOpacity(0.92),
                        height: 1.5,
                      )),
                ],
              ),
            ),
          ],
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
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: const [Color(0xAAF67F00), Color(0xAACC00FF)],
        ).createShader(Offset.zero & size)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
  }
  @override
  bool shouldRepaint(_ChromaticBorderPainter old) => false;
}
