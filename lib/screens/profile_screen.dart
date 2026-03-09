import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../design_system.dart';
import '../widgets/avatar.dart';
import '../widgets/pill.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onBack;

  const ProfileScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatsRow(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Skill Growth Radar'),
                  const SizedBox(height: 10),
                  _buildRadarChart(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('About Me'),
                  const Text(
                    'Passionate product builder and entrepreneur with 5+ years of experience in scaling ventures from 0 to 1. Currently focused on AI-driven talent solutions.',
                    style: TextStyle(
                      color: AppColors.mid,
                      height: 1.5,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Activity Pulse'),
                  _buildActivityItem(
                    'earned "14-Day Streak" badge',
                    '2m ago',
                    '🔥',
                  ),
                  _buildActivityItem(
                    'completed React Fundamentals Quiz',
                    '1h ago',
                    '✅',
                  ),
                  _buildActivityItem(
                    'joined Mentorship Community',
                    'Yesterday',
                    '💬',
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Certificates & Badges'),
                  _buildCertificatesRow(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Career Roadmap'),
                  _buildCareerRoadmap(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Professional Experience'),
                  _buildWorkItem(
                    'Founder at TechEdge',
                    '2021 - Present',
                    'Scaled an ed-tech platform to 50k+ active users and secured Seed funding.',
                    '🚀',
                  ),
                  _buildWorkItem(
                    'Product Lead at InnovateX',
                    '2018 - 2020',
                    'Led a team of 12 engineers and designers to launch the flagship CRM product.',
                    '💡',
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Top Skills'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      _buildSkillPill('Product Strategy', AppColors.primary),
                      _buildSkillPill('Fundraising', AppColors.gold),
                      _buildSkillPill('User Growth', AppColors.accent),
                      _buildSkillPill('Public Speaking', AppColors.purple),
                    ],
                  ),
                  const SizedBox(height: 40),
                  _buildSocialLinks(),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, Color(0xFF1E40AF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -40,
            right: -20,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 44, 18, 40),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: onBack,
                    ),
                    const Pill(
                      color: Colors.white,
                      backgroundColor: Color(0x33FFFFFF),
                      child: Text('EDIT PROFILE'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Center(child: AppAvatar(name: 'Alex Johnson', size: 100)),
                const SizedBox(height: 18),
                const Text(
                  'Alex Johnson',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontFamily: 'DM Serif Display',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Visionary Entrepreneur · Tech Enthusiast',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      decoration: AppDesign.cardDecoration,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem('Projects', '12'),
          _buildVerticalDivider(),
          _buildStatItem('Followers', '1.2k'),
          _buildVerticalDivider(),
          _buildStatItem('Rating', '4.9'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.soft,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 24,
      width: 1.5,
      color: AppColors.border.withOpacity(0.5),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontFamily: 'DM Serif Display',
              color: AppColors.text,
            ),
          ),
          const Spacer(),
          const Text(
            'VIEW ALL',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadarChart() {
    return Container(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppDesign.cardDecoration,
      child: CustomPaint(painter: RadarChartPainter()),
    );
  }

  Widget _buildActivityItem(String text, String time, String icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.bg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: AppColors.text, fontSize: 13),
                    children: [
                      const TextSpan(
                        text: 'You ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: text),
                    ],
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(color: AppColors.soft, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificatesRow() {
    final certs = [
      {'c': AppColors.primary, 't': 'Product Wiz'},
      {'c': AppColors.gold, 't': 'Seed Sprouter'},
      {'c': AppColors.accent, 't': 'Growth Guru'},
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: certs.map((cert) {
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: (cert['c'] as Color).withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: (cert['c'] as Color).withOpacity(0.2),
                width: 1.5,
              ),
            ),
            child: Column(
              children: [
                Center(
                  child: Text(
                    '🏆',
                    style: TextStyle(fontSize: 32, color: cert['c'] as Color),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  cert['t'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.text,
                  ),
                ),
                const Text(
                  'VERIFIED',
                  style: TextStyle(
                    fontSize: 9,
                    color: AppColors.soft,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWorkItem(String title, String date, String desc, String icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: AppDesign.cardDecoration,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.text,
                      ),
                    ),
                    Text(
                      date,
                      style: const TextStyle(
                        color: AppColors.soft,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: const TextStyle(
                    color: AppColors.mid,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillPill(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25), width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildCareerRoadmap() {
    final steps = [
      {
        't': 'Foundation',
        'd': 'Market Research & Validation',
        's': 'COMPLETED',
        'c': AppColors.accent,
      },
      {
        't': 'MVP Launch',
        'd': 'Beta testing with 500 users',
        's': 'IN PROGRESS',
        'c': AppColors.primary,
      },
      {
        't': 'Scale Phase',
        'd': 'Pre-seed funding round',
        's': 'UPCOMING',
        'c': AppColors.soft,
      },
    ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDesign.cardDecoration,
      child: Column(
        children: steps.asMap().entries.map((entry) {
          int idx = entry.key;
          var step = entry.value;
          bool isLast = idx == steps.length - 1;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: step['c'] as Color,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: (step['c'] as Color).withOpacity(0.3),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(width: 2, color: AppColors.border),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            step['t'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            step['s'] as String,
                            style: TextStyle(
                              color: step['c'] as Color,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        step['d'] as String,
                        style: const TextStyle(
                          color: AppColors.soft,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon('🌐'),
        const SizedBox(width: 16),
        _buildSocialIcon('💼'),
        const SizedBox(width: 16),
        _buildSocialIcon('🐦'),
        const SizedBox(width: 16),
        _buildSocialIcon('📸'),
      ],
    );
  }

  Widget _buildSocialIcon(String icon) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.text.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: Text(icon, style: const TextStyle(fontSize: 20))),
    );
  }
}

class RadarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * 0.7; // Slightly smaller to fit labels

    final gridPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final labels = [
      'Technical',
      'Soft Skills',
      'Product',
      'Leadership',
      'Strategy',
    ];
    final values = [0.8, 0.7, 0.9, 0.6, 0.75]; // Adjusted for better balance

    // Draw concentric polygons (optional, keeps it cleaner)
    for (var i = 1; i <= 4; i++) {
      final r = radius * (i / 4);
      final polyPath = Path();
      for (var j = 0; j < 5; j++) {
        final angle = (j * 2 * math.pi / 5) - math.pi / 2;
        final x = center.dx + r * math.cos(angle);
        final y = center.dy + r * math.sin(angle);
        if (j == 0) {
          polyPath.moveTo(x, y);
        } else {
          polyPath.lineTo(x, y);
        }
      }
      polyPath.close();
      canvas.drawPath(polyPath, gridPaint);
    }

    final chartPaint = Paint()
      ..color = AppColors.primary.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final points = <Offset>[];
    for (var i = 0; i < 5; i++) {
      final angle = (i * 2 * math.pi / 5) - math.pi / 2;
      final valRadius = radius * values[i];
      final x = center.dx + valRadius * math.cos(angle);
      final y = center.dy + valRadius * math.sin(angle);
      points.add(Offset(x, y));

      // Draw axis lines
      canvas.drawLine(
        center,
        Offset(
          center.dx + radius * math.cos(angle),
          center.dy + radius * math.sin(angle),
        ),
        gridPaint,
      );

      // Draw labels
      final labelX = center.dx + (radius + 20) * math.cos(angle);
      final labelY = center.dy + (radius + 15) * math.sin(angle);

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            color: AppColors.soft,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(labelX - textPainter.width / 2, labelY - textPainter.height / 2),
      );
    }

    final path = Path()..moveTo(points[0].dx, points[0].dy);
    for (var i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    path.close();

    canvas.drawPath(path, chartPaint);
    canvas.drawPath(path, borderPaint);

    final dotPaint = Paint()..color = AppColors.primary;
    for (var p in points) {
      canvas.drawCircle(p, 4, dotPaint);
      canvas.drawCircle(
        p,
        6,
        Paint()
          ..color = AppColors.primary.withOpacity(0.2)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
