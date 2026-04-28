import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_progress_widget.dart';

class ConceptData {
  final String title;
  final String subtitle;
  final String imagePath;
  final double progress;
  final String content;
  final String? howItWorksImage;
  final List<QuizQuestion> quiz;

  const ConceptData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.progress,
    required this.content,
    this.howItWorksImage,
    required this.quiz,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  const QuizQuestion({required this.question, required this.options, required this.correctIndex});
}

final kPhotosynthesisData = ConceptData(
  title: 'Photosythesis',
  subtitle: '1/4 Chapters Done',
  imagePath: 'assets/images/photosynthesis.jpg',
  progress: 0.30,
  howItWorksImage: 'assets/images/how_it_works.jpg',
  content: '''Photosynthesis is the process by which plants make their own food using sunlight ☀️

They take in:

Carbon dioxide (CO₂) from the air
Water (H₂O) from the soil
Sunlight energy

...and convert it into:

Glucose (food) 🌸
Oxygen (O₂) 💨 (released into the air)

👉 In simple words:
Carbon dioxide + Water + Sunlight → Glucose + Oxygen

🌿 Where does it happen?

Inside the leaves, in tiny structures called chloroplasts. These contain chlorophyll, the green pigment that captures sunlight.

🌍 Why is it important?

Produces oxygen we breathe
Supports life on Earth''',
  quiz: [
    QuizQuestion(
      question: 'What is the primary pigment of photosynthesis?',
      options: ['Xanthophyll', 'Chlorophyll', 'Carotene', 'Anthocyanin'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'Where does photosynthesis take place?',
      options: ['Mitochondria', 'Nucleus', 'Chloroplasts', 'Vacuole'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What gas do plants release during photosynthesis?',
      options: ['Carbon dioxide', 'Nitrogen', 'Oxygen', 'Hydrogen'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the food produced by photosynthesis?',
      options: ['Starch', 'Protein', 'Glucose', 'Fructose'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which of these is NOT needed for photosynthesis?',
      options: ['Sunlight', 'Water', 'Oxygen', 'CO₂'],
      correctIndex: 2,
    ),
  ],
);

class ConceptDetailScreen extends StatelessWidget {
  final ConceptData data;
  const ConceptDetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Background
            Positioned.fill(
              child: Image.asset('assets/images/background.jpg', fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: const Color(0xFF7EC8E3))),
            ),
            Positioned(top: -60, right: -60, child: _Blob(size: 220, color: const Color(0xFF9B7FD4).withOpacity(0.35))),
            Positioned(top: 300, left: -40,  child: _Blob(size: 170, color: const Color(0xFF56CCF2).withOpacity(0.30))),
            Positioned(top: 600, right: -30, child: _Blob(size: 190, color: const Color(0xFFB39DDB).withOpacity(0.28))),
            // Glass layer — IgnorePointer so it never blocks scroll
            IgnorePointer(
              child: LiquidGlassLayer(
                settings: const LiquidGlassSettings(
                  thickness: 12, blur: 6, lightIntensity: 0.6, glassColor: Color(0x28FFFFFF),
                ),
                child: const SizedBox.expand(),
              ),
            ),
            // Scrollable content — on top, unconstrained
            SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: screenHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    _buildConceptCard(),
                    const SizedBox(height: 16),
                    _buildContentCard(),
                    const SizedBox(height: 16),
                    if (data.howItWorksImage != null) _buildHowItWorksCard(),
                    if (data.howItWorksImage != null) const SizedBox(height: 16),
                    _QuizCard(questions: data.quiz),
                    const SizedBox(height: 110),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              data.title,
              style: AppTextStyles.heading(fontSize: 26, color: Colors.white).copyWith(
                shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConceptCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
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
                      child: Image.asset(data.imagePath, fit: BoxFit.cover,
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
                        Text(data.title,
                            style: AppTextStyles.heading(fontSize: 16, color: AppColors.purpleAccent)),
                        const SizedBox(height: 2),
                        Text(data.subtitle,
                            style: GoogleFonts.shantellSans(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textMid)),
                      ],
                    ),
                  ),
                  CircularProgressWidget(
                    progress: data.progress, size: 56, strokeWidth: 5,
                    label: '${(data.progress * 100).toInt()}%',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContentCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Content', style: AppTextStyles.heading(fontSize: 15)),
              const SizedBox(height: 12),
              Text(
                data.content,
                style: GoogleFonts.shantellSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textDark,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHowItWorksCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Image.asset(
          data.howItWorksImage!,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            height: 180,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🌿', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 8),
                  Text('How it works',
                      style: AppTextStyles.heading(fontSize: 18, color: Colors.white)),
                  Text('Step-by-step',
                      style: GoogleFonts.shantellSans(fontSize: 12, color: Colors.white70)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Quiz ──────────────────────────────────────────────────────────────────────

class _QuizCard extends StatefulWidget {
  final List<QuizQuestion> questions;
  const _QuizCard({required this.questions});

  @override
  State<_QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<_QuizCard> {
  int _current = 0;
  int? _selected;
  bool _answered = false;

  void _select(int index) {
    if (_answered) return;
    setState(() {
      _selected = index;
      _answered = true;
    });
  }

  void _next() {
    if (_current < widget.questions.length - 1) {
      setState(() {
        _current++;
        _selected = null;
        _answered = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[_current];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 25),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Quiz', style: AppTextStyles.heading(fontSize: 15)),
              const SizedBox(height: 4),
              Text(
                'Question ${_current + 1}/${widget.questions.length}',
                style: GoogleFonts.shantellSans(
                    fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.purpleAccent),
              ),
              const SizedBox(height: 14),
              Text(
                q.question,
                style: AppTextStyles.heading(fontSize: 15),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ...List.generate(q.options.length, (i) => _OptionTile(
                label: String.fromCharCode(65 + i),
                text: q.options[i],
                state: !_answered
                    ? _OptionState.idle
                    : i == q.correctIndex
                        ? _OptionState.correct
                        : i == _selected
                            ? _OptionState.wrong
                            : _OptionState.idle,
                onTap: () => _select(i),
              )),
              const SizedBox(height: 16),
              if (_answered)
                Center(
                  child: Material(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(30),
                    child: InkWell(
                      onTap: _next,
                      borderRadius: BorderRadius.circular(30),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                        child: Text(
                          _current < widget.questions.length - 1 ? 'Next' : 'Finish',
                          style: GoogleFonts.shantellSans(
                              fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _OptionState { idle, correct, wrong }

class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final _OptionState state;
  final VoidCallback onTap;

  const _OptionTile({required this.label, required this.text, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color border;
    switch (state) {
      case _OptionState.correct:
        bg = Colors.green.withOpacity(0.15);
        border = Colors.green.withOpacity(0.6);
        break;
      case _OptionState.wrong:
        bg = Colors.red.withOpacity(0.12);
        border = Colors.red.withOpacity(0.5);
        break;
      case _OptionState.idle:
        bg = Colors.white.withOpacity(0.65);
        border = Colors.white.withOpacity(0.9);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: 1.2),
          ),
          child: Row(
            children: [
              Container(
                width: 26, height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.purpleAccent.withOpacity(0.12),
                ),
                child: Center(
                  child: Text(label,
                      style: GoogleFonts.shantellSans(
                          fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.purpleAccent)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(text,
                    style: GoogleFonts.shantellSans(
                        fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.textDark)),
              ),
              if (state == _OptionState.correct)
                const Icon(Icons.check_circle_rounded, color: Colors.green, size: 18),
              if (state == _OptionState.wrong)
                const Icon(Icons.cancel_rounded, color: Colors.red, size: 18),
            ],
          ),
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
      width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}

