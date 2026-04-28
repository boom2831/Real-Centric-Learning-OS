import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          Positioned(top: 300, left: -40,  child: _blob(170, const Color(0xFF56CCF2), 0.30)),
          Positioned(top: 580, right: -30, child: _blob(190, const Color(0xFFB39DDB), 0.28)),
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
                  Text('Profile',
                      style: AppTextStyles.heading(fontSize: 28, color: Colors.white).copyWith(
                        shadows: const [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
                      )),
                  const SizedBox(height: 20),
                  _buildAvatarSection(),
                  const SizedBox(height: 20),
                  _buildImpactScoreCard(),
                  const SizedBox(height: 16),
                  _buildStatsGrid(),
                  const SizedBox(height: 16),
                  _buildImpactChartCard(),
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

  Widget _buildAvatarSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Avatar circle
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.5),
                  border: Border.all(color: Colors.white.withOpacity(0.8), width: 2),
                ),
                child: const Icon(Icons.person_rounded, size: 40, color: Colors.white70),
              ),
              const SizedBox(width: 16),
              // User details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Olivia',
                        style: AppTextStyles.heading(fontSize: 20, color: AppColors.textDark)),
                    const SizedBox(height: 4),
                    _infoRow(Icons.email_outlined, 'olivia@example.com'),
                    const SizedBox(height: 3),
                    _infoRow(Icons.school_outlined, 'Grade 9 · Science'),
                    const SizedBox(height: 3),
                    _infoRow(Icons.location_on_outlined, 'Jaipur, Rajasthan'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.textMid),
        const SizedBox(width: 4),
        Expanded(
          child: Text(text,
              style: GoogleFonts.shantellSans(
                  fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.textMid),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }

  Widget _buildImpactScoreCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Overall Impact Score', style: AppTextStyles.heading(fontSize: 15)),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.shield_outlined, size: 28, color: AppColors.textDark),
                  const SizedBox(width: 10),
                  Text('850/1000',
                      style: AppTextStyles.heading(fontSize: 22, color: AppColors.textDark)),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: 0.85,
                  minHeight: 8,
                  backgroundColor: Colors.white.withOpacity(0.4),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.purpleAccent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      _StatData(icon: Icons.lightbulb_outline_rounded, color: const Color(0xFF5B6EF5), value: '24', label: 'Problems Solved'),
      _StatData(icon: Icons.favorite_outline_rounded, color: const Color(0xFF9B7FD4), value: '120', label: 'Lives Impacted'),
      _StatData(icon: Icons.group_outlined, color: const Color(0xFF43A047), value: '68', label: 'Collaborators'),
      _StatData(icon: Icons.star_outline_rounded, color: const Color(0xFFF9A825), value: '32', label: 'Real-world Solutions'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LiquidGlass.withOwnLayer(
        shape: LiquidRoundedRectangle(borderRadius: 22),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: _StatTile(data: stats[0])),
                  const SizedBox(width: 12),
                  Expanded(child: _StatTile(data: stats[1])),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _StatTile(data: stats[2])),
                  const SizedBox(width: 12),
                  Expanded(child: _StatTile(data: stats[3])),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImpactChartCard() {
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
                  Text('Impact Over Time', style: AppTextStyles.heading(fontSize: 15)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.8)),
                    ),
                    child: Row(
                      children: [
                        Text('This Month',
                            style: GoogleFonts.shantellSans(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textDark)),
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: AppColors.textDark),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 160,
                child: CustomPaint(
                  painter: _LineChartPainter(),
                  size: const Size(double.infinity, 160),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatData {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  const _StatData({required this.icon, required this.color, required this.value, required this.label});
}

class _StatTile extends StatelessWidget {
  final _StatData data;
  const _StatTile({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: data.color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: data.color.withOpacity(0.25), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: data.color.withOpacity(0.18),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(data.icon, size: 18, color: data.color),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(data.value,
                    style: GoogleFonts.shantellSans(
                        fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                Text(data.label,
                    style: GoogleFonts.shantellSans(
                        fontSize: 9, fontWeight: FontWeight.w400, color: AppColors.textMid),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Y-axis labels
    final labelStyle = GoogleFonts.poppins(fontSize: 9, color: Colors.white38);
    final labels = ['1000', '750', '500', '250', '0'];
    for (int i = 0; i < labels.length; i++) {
      final y = size.height * i / (labels.length - 1);
      final tp = TextPainter(
        text: TextSpan(text: labels[i], style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - 6));
    }

    const leftPad = 36.0;
    const bottomPad = 20.0;
    final chartW = size.width - leftPad;
    final chartH = size.height - bottomPad;

    // Grid lines
    final gridPaint = Paint()..color = Colors.white12..strokeWidth = 1;
    for (int i = 0; i <= 4; i++) {
      final y = chartH * i / 4;
      canvas.drawLine(Offset(leftPad, y), Offset(size.width, y), gridPaint);
    }

    // Data points (normalised 0–1)
    final points = [0.1, 0.25, 0.2, 0.45, 0.4, 0.6, 0.55, 0.75, 0.85];
    final pts = List.generate(points.length, (i) => Offset(
      leftPad + chartW * i / (points.length - 1),
      chartH * (1 - points[i]),
    ));

    // Gradient fill
    final fillPath = Path()..moveTo(pts.first.dx, chartH);
    for (final p in pts) fillPath.lineTo(p.dx, p.dy);
    fillPath..lineTo(pts.last.dx, chartH)..close();
    canvas.drawPath(fillPath, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [AppColors.purpleAccent.withOpacity(0.4), Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, chartH)));

    // Line
    final linePaint = Paint()
      ..color = AppColors.purpleAccent
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      final cp1 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i - 1].dy);
      final cp2 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i].dy);
      linePath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, pts[i].dx, pts[i].dy);
    }
    canvas.drawPath(linePath, linePaint);

    // Dots
    for (final p in pts) {
      canvas.drawCircle(p, 4, Paint()..color = AppColors.purpleAccent);
      canvas.drawCircle(p, 2.5, Paint()..color = Colors.white);
    }

    // Score badge on last point
    final last = pts.last;
    final badgeRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(last.dx, last.dy - 18), width: 40, height: 20),
      const Radius.circular(10),
    );
    canvas.drawRRect(badgeRect, Paint()..color = AppColors.purpleAccent);
    final tp = TextPainter(
      text: TextSpan(text: '850', style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(last.dx - tp.width / 2, last.dy - 26));

    // X-axis labels
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep'];
    for (int i = 0; i < months.length; i++) {
      final x = leftPad + chartW * i / (months.length - 1);
      final tp2 = TextPainter(
        text: TextSpan(text: months[i], style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp2.paint(canvas, Offset(x - tp2.width / 2, chartH + 4));
    }
  }

  @override
  bool shouldRepaint(_LineChartPainter old) => false;
}
