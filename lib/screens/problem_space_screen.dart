import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';
import 'solution_screen.dart';

SolutionData _solutionDataFor(String name) {
  const defaults = {
    'Smart Rainwater Harvesting Network': SolutionData(
      title: 'Smart Rainwater Harvesting Network',
      description: 'A community-based system that captures, stores, and distributes rainwater efficiently using rooftops, surface collection units, and underground storage tanks. The system integrates low-cost filtration, gravity-based distribution, and sensor-based monitoring (water level + usage tracking) to ensure fair and sustainable access.',
      constraints: ['High Initial Setup Cost', 'Dependence on Rainfall'],
      projectedScore: 84,
      metrics: {'Efficiency': '95%', 'Cost': '1L', 'Risk': '12%', 'Accessibility': '90%', 'Sustainability': '10%', 'People': '10K'},
      githubUrl: 'https://github.com',
    ),
    'Smart Irrigation System': SolutionData(
      title: 'Smart Irrigation System',
      description: 'An IoT-based irrigation system that uses soil moisture sensors and weather data to deliver precise amounts of water to crops, reducing waste and improving yield.',
      constraints: ['Sensor Maintenance', 'Internet Dependency'],
      projectedScore: 78,
      metrics: {'Efficiency': '88%', 'Cost': '2L', 'Risk': '15%', 'Accessibility': '75%', 'Sustainability': '85%', 'People': '5K'},
      githubUrl: 'https://github.com',
    ),
    'Solar Micro-Grid': SolutionData(
      title: 'Solar Micro-Grid',
      description: 'A decentralised solar power grid that provides reliable electricity to rural communities, reducing dependence on the national grid.',
      constraints: ['High Capital Cost', 'Battery Degradation'],
      projectedScore: 90,
      metrics: {'Efficiency': '92%', 'Cost': '5L', 'Risk': '8%', 'Accessibility': '95%', 'Sustainability': '90%', 'People': '20K'},
      githubUrl: 'https://github.com',
    ),
    'Community Battery Storage': SolutionData(
      title: 'Community Battery Storage',
      description: 'Shared battery banks that store excess solar energy for use during nights and cloudy days.',
      constraints: ['Battery Lifespan', 'Recycling Challenges'],
      projectedScore: 82,
      metrics: {'Efficiency': '85%', 'Cost': '3L', 'Risk': '10%', 'Accessibility': '80%', 'Sustainability': '75%', 'People': '8K'},
      githubUrl: 'https://github.com',
    ),
  };
  return defaults[name] ?? SolutionData(
    title: name,
    description: 'A solution to address the identified problem.',
    constraints: ['Cost', 'Scalability'],
    projectedScore: 70,
    metrics: {'Efficiency': '80%', 'Cost': '1L', 'Risk': '20%', 'Accessibility': '70%', 'Sustainability': '65%', 'People': '1K'},
    githubUrl: 'https://github.com',
  );
}

class ProblemSpaceScreen extends StatefulWidget {
  final String title;
  final String description;
  final List<String> solutions;

  const ProblemSpaceScreen({
    super.key,
    required this.title,
    required this.description,
    required this.solutions,
  });

  @override
  State<ProblemSpaceScreen> createState() => _ProblemSpaceScreenState();
}

class _ProblemSpaceScreenState extends State<ProblemSpaceScreen> {
  bool _solutionsExpanded = true;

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
          Positioned(top: 520, right: -30, child: _blob(190, const Color(0xFFB39DDB), 0.28)),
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
                  _buildSolutionsCard(),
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
          Expanded(
            child: Text('Problem Space',
                style: AppTextStyles.heading(fontSize: 26, color: Colors.white).copyWith(
                  shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
                )),
          ),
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
                widget.description,
                style: GoogleFonts.shantellSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.purpleAccent,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSolutionsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with expand/collapse
              GestureDetector(
                onTap: () => setState(() => _solutionsExpanded = !_solutionsExpanded),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Solutions', style: AppTextStyles.heading(fontSize: 16)),
                    Icon(
                      _solutionsExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textDark,
                      size: 24,
                    ),
                  ],
                ),
              ),
              // Animated expand
              AnimatedCrossFade(
                firstChild: const SizedBox(height: 0),
                secondChild: Column(
                  children: [
                    const SizedBox(height: 14),
                    ...widget.solutions.map((s) => _SolutionTile(label: s, parentContext: context)),
                  ],
                ),
                crossFadeState: _solutionsExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 250),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SolutionTile extends StatelessWidget {
  final String label;
  final BuildContext parentContext;
  const _SolutionTile({required this.label, required this.parentContext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => Navigator.push(parentContext, MaterialPageRoute(
          builder: (_) => SolutionScreen(data: _solutionDataFor(label)),
        )),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.65),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.9), width: 1),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2)),
            ],
          ),
          child: Text(label,
              textAlign: TextAlign.center,
              style: GoogleFonts.shantellSans(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textDark)),
        ),
      ),
    );
  }
}
