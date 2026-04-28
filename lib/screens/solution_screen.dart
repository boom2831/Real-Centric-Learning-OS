import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class SolutionData {
  final String title;
  final String description;
  final List<String> constraints;
  final int projectedScore;
  final Map<String, String> metrics;
  final String? githubUrl;

  const SolutionData({
    required this.title,
    required this.description,
    required this.constraints,
    required this.projectedScore,
    required this.metrics,
    this.githubUrl,
  });
}

class SolutionScreen extends StatelessWidget {
  final SolutionData data;
  const SolutionScreen({super.key, required this.data});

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
          Positioned(top: 280, left: -40,  child: _blob(170, const Color(0xFF56CCF2), 0.30)),
          Positioned(top: 550, right: -30, child: _blob(190, const Color(0xFFB39DDB), 0.28)),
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
                  _buildHeader(context),
                  const SizedBox(height: 20),
                  _buildDescriptionCard(),
                  const SizedBox(height: 16),
                  _buildConstraintsCard(),
                  const SizedBox(height: 16),
                  _buildProjectedImpactCard(),
                  const SizedBox(height: 16),
                  _buildGithubCard(),
                  const SizedBox(height: 8),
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
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 4),
          Text('Solution',
              style: AppTextStyles.heading(fontSize: 26, color: Colors.white).copyWith(
                shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
              )),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Description', style: AppTextStyles.heading(fontSize: 16)),
              const SizedBox(height: 12),
              Text(
                data.description,
                style: GoogleFonts.shantellSans(
                  fontSize: 14, fontWeight: FontWeight.w400,
                  color: AppColors.purpleAccent, height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConstraintsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Constraints', style: AppTextStyles.heading(fontSize: 16)),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: data.constraints.map((c) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.65),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withOpacity(0.9), width: 1),
                  ),
                  child: Text(c,
                      style: GoogleFonts.shantellSans(
                          fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textDark)),
                )).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectedImpactCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Projected Impact', style: AppTextStyles.heading(fontSize: 16)),
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.7),
                      border: Border.all(color: Colors.white.withOpacity(0.9), width: 1),
                    ),
                    child: Center(
                      child: Text('${data.projectedScore}',
                          style: GoogleFonts.shantellSans(
                              fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Metrics grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 8,
                children: data.metrics.entries.map((e) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(e.key,
                        style: GoogleFonts.shantellSans(
                            fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.textMid)),
                    const SizedBox(height: 2),
                    Text(e.value,
                        style: GoogleFonts.shantellSans(
                            fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  ],
                )).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGithubCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: InkWell(
          onTap: () async {
            final url = Uri.parse(data.githubUrl ?? 'https://github.com');
            if (await canLaunchUrl(url)) launchUrl(url);
          },
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Center(
              child: Text('GitHub Link',
                  style: AppTextStyles.heading(fontSize: 15, color: AppColors.purpleAccent).copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.purpleAccent,
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
