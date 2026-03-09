import 'package:flutter/material.dart';
import '../design_system.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _buildKPIs(),
                  const SizedBox(height: 13),
                  _buildBarChart(context),
                  const SizedBox(height: 13),
                  _buildSkillBreakdown(context),
                  const SizedBox(height: 13),
                  _buildAchievements(context),
                  const SizedBox(height: 24),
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
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('My Progress', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 3),
          const Text(
            'Track your journey to excellence',
            style: TextStyle(color: AppColors.soft, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildKPIs() {
    final kpis = [
      {
        'l': 'Points',
        'v': '850',
        'ic': '⭐',
        'c': AppColors.gold,
        'bg': AppColors.goldSoft,
      },
      {
        'l': 'Rank',
        'v': '#7',
        'ic': '🏆',
        'c': AppColors.orange,
        'bg': AppColors.orangeSoft,
      },
      {
        'l': 'Streak',
        'v': '14d',
        'ic': '🔥',
        'c': AppColors.danger,
        'bg': AppColors.dangerSoft,
      },
    ];

    return Row(
      children: kpis.map((k) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            decoration: AppDesign.cardDecoration,
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: k['bg'] as Color,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: Text(
                      k['ic'] as String,
                      style: const TextStyle(fontSize: 17),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  k['v'] as String,
                  style: TextStyle(
                    fontFamily: 'DM Serif Display',
                    fontSize: 22,
                    color: k['c'] as Color,
                  ),
                ),
                Text(
                  k['l'] as String,
                  style: const TextStyle(color: AppColors.soft, fontSize: 10),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBarChart(BuildContext context) {
    final weeks = [
      {'l': 'W1', 'h': 12},
      {'l': 'W2', 'h': 16},
      {'l': 'W3', 'h': 14},
      {'l': 'W4', 'h': 19},
      {'l': 'W5', 'h': 8},
    ];
    final int maxH = weeks
        .map((w) => w['h'] as int)
        .reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Weekly Hours Logged',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 90,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: weeks.map((w) {
                final double hFactor = (w['h'] as int) / maxH;
                final bool isCurrent = w['l'] == 'W5';
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${w['h']}h',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.soft,
                          fontWeight: isCurrent
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: FractionallySizedBox(
                          heightFactor: hFactor,
                          widthFactor: 0.7,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                              gradient: LinearGradient(
                                colors: isCurrent
                                    ? [
                                        AppColors.primary,
                                        const Color(0xFF4D94FF),
                                      ]
                                    : [
                                        AppColors.primarySoft,
                                        const Color(0xFFC8DAFF),
                                      ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        w['l'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          color: isCurrent ? AppColors.primary : AppColors.soft,
                          fontWeight: isCurrent
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillBreakdown(BuildContext context) {
    final skills = [
      {'l': "Product Thinking", 'p': 0.75, 'c': AppColors.purple},
      {'l': "Communication", 'p': 0.60, 'c': AppColors.accent},
      {'l': "Technical Skills", 'p': 0.82, 'c': AppColors.primary},
      {'l': "Leadership", 'p': 0.45, 'c': AppColors.orange},
    ];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skill Breakdown',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 14),
          ...skills.map((s) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        s['l'] as String,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.mid,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${((s['p'] as double) * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 13,
                          color: s['c'] as Color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: s['p'] as double,
                      backgroundColor: AppColors.bg,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        s['c'] as Color,
                      ),
                      minHeight: 7,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAchievements(BuildContext context) {
    final achievements = [
      ['🔥', '14-Day Streak'],
      ['⭐', 'Top 10'],
      ['📋', '10 Assignments'],
      ['👥', 'First Mentor'],
      ['🚀', 'First Project'],
      ['💎', 'Early Adopter'],
    ];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Achievements 🏅',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 11),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: achievements.map((a) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(a[0], style: const TextStyle(fontSize: 11)),
                    const SizedBox(width: 5),
                    Text(
                      a[1],
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.mid,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
