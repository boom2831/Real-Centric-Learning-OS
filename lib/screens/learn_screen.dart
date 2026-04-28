import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_progress_widget.dart';
import 'concept_detail_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: const Color(0xFF7EC8E3)),
            ),
          ),
          // Blobs
          Positioned(top: -60, right: -60, child: _Blob(size: 220, color: const Color(0xFF9B7FD4).withOpacity(0.38))),
          Positioned(top: 200, left: -40,  child: _Blob(size: 170, color: const Color(0xFF56CCF2).withOpacity(0.32))),
          Positioned(top: 420, right: -30, child: _Blob(size: 190, color: const Color(0xFFB39DDB).withOpacity(0.28))),
          // Glass layer — purely visual, passes all touches through
          IgnorePointer(
            child: LiquidGlassLayer(
              settings: const LiquidGlassSettings(
                thickness: 12, blur: 6, lightIntensity: 0.6, glassColor: Color(0x28FFFFFF),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          // Interactive content
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                  child: Text(
                    'Learn',
                    style: AppTextStyles.heading(fontSize: 28, color: Colors.white).copyWith(
                      shadows: const [
                        Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ConceptDetailScreen(data: kPhotosynthesisData),
                          ),
                        ),
                        child: const _ConceptCard(
                          title: 'Photosythesis',
                          subtitle: '4 Chapters',
                          imagePath: 'assets/images/photosynthesis.jpg',
                          progress: 0.30,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ConceptDetailScreen(
                              data: ConceptData(
                                title: 'Transpiration',
                                subtitle: '1/5 Chapters Done',
                                imagePath: 'assets/images/photosynthesis.jpg',
                                progress: 0.0,
                                content:
                                    'Transpiration is the process by which plants release water vapour through their leaves.\n\nIt helps in:\n\nCooling the plant\nAbsorbing water from roots\nTransporting nutrients',
                                quiz: const [
                                  QuizQuestion(
                                    question: 'Through which part do plants lose water?',
                                    options: ['Roots', 'Stem', 'Stomata', 'Flowers'],
                                    correctIndex: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        child: const _ConceptCard(
                          title: 'Transpiration',
                          subtitle: '5 Chapters',
                          imagePath: 'assets/images/photosynthesis.jpg',
                          progress: null,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ConceptCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final double? progress;

  const _ConceptCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlass.withOwnLayer(
      shape: LiquidRoundedRectangle(borderRadius: 25),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Concept', style: AppTextStyles.heading(fontSize: 14)),
            const SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 64, height: 64,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFD4EED4),
                        child: const Center(child: Text('🌻', style: TextStyle(fontSize: 28))),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: AppTextStyles.heading(fontSize: 16, color: AppColors.purpleAccent)),
                      const SizedBox(height: 2),
                      Text(subtitle,
                          style: GoogleFonts.shantellSans(
                              fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textMid)),
                    ],
                  ),
                ),
                progress != null
                    ? CircularProgressWidget(
                        progress: progress!, size: 56, strokeWidth: 5,
                        label: '${(progress! * 100).toInt()}%')
                    : const _StartButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withOpacity(0.8),
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(30),
        splashColor: AppColors.purpleAccent.withOpacity(0.15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          child: Text('Start',
              style: GoogleFonts.shantellSans(
                  fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textDark)),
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
  Widget build(BuildContext context) => Container(
        width: size, height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
