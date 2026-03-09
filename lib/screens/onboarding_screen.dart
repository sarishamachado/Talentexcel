import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;
  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _slides = [
    {
      'bg': const [Color(0xFFEEF3FF), Color(0xFFDDE8FF)],
      'icon': "🎯",
      'ic': AppColors.primary,
      'title': "Track Your Growth Daily",
      'desc':
          "Visualise progress through streaks, milestones, and real-time metrics that keep you accountable.",
      'stats': [
        ['68%', 'Avg Progress'],
        ['14d', 'Best Streak'],
        ['2.4K', 'Members'],
      ],
    },
    {
      'bg': const [Color(0xFFE6FAF5), Color(0xFFC8FFF2)],
      'icon': "👥",
      'ic': AppColors.accent,
      'title': "Learn from Expert Mentors",
      'desc':
          "Get paired 1-on-1 with industry professionals who review your work and open real career doors.",
      'stats': [
        ['48', 'Mentors'],
        ['4.9★', 'Avg Rating'],
        ['92%', 'Placement'],
      ],
    },
    {
      'bg': const [Color(0xFFF3EEFF), Color(0xFFEAE0FF)],
      'icon': "📋",
      'ic': AppColors.purple,
      'title': "Real Projects & Assignments",
      'desc':
          "Work on live briefs with deadlines and peer review — building a real portfolio as you grow.",
      'stats': [
        ['300+', 'Projects'],
        ['Live', 'Feedback'],
        ['Free', 'Certificate'],
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final s = _slides[_currentPage];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Slide Visual
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: s['bg'] as List<Color>,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (idx) => setState(() => _currentPage = idx),
                itemCount: _slides.length,
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            color: slide['ic'] as Color,
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: [
                              BoxShadow(
                                color: (slide['ic'] as Color).withOpacity(0.35),
                                blurRadius: 40,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              slide['icon'] as String,
                              style: const TextStyle(fontSize: 50),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          slide['title'] as String,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          slide['desc'] as String,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.mid, height: 1.7),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          children: (slide['stats'] as List).map((stat) {
                            return Expanded(
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 8,
                                ),
                                decoration: AppDesign.cardDecoration,
                                child: Column(
                                  children: [
                                    Text(
                                      stat[0],
                                      style: Theme.of(
                                        context,
                                      ).textTheme.displaySmall,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      stat[1],
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Bottom Nav
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_slides.length, (idx) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 6,
                      width: idx == _currentPage ? 24 : 6,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: idx == _currentPage
                            ? AppColors.primary
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),
                CustomButton(
                  text: 'Login / Sign Up',
                  onPressed: widget.onComplete,
                ),
                if (_currentPage < _slides.length - 1) ...[
                  const SizedBox(height: 10),
                  CustomButton(
                    text: 'Next →',
                    isPrimary: false,
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
