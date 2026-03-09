import 'dart:async';
import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/custom_button.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onGetStarted;
  const SplashScreen({super.key, required this.onGetStarted});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  bool _visible = false;
  bool _tagsVisible = false;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4), // Matching 3.5s in JSX
    )..repeat(reverse: true);

    Timer(const Duration(milliseconds: 80), () {
      if (mounted) setState(() => _visible = true);
    });
    Timer(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _tagsVisible = true);
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEEF4FF), Color(0xFFFFFFFF), Color(0xFFF3EEFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Background Blobs (Simplified as static for now)
            Positioned(
              top: -70,
              right: -50,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withOpacity(0.07),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 50,
              left: -40,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.accent.withOpacity(0.09),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Content
            Center(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 700),
                opacity: _visible ? 1.0 : 0.0,
                child: AnimatedSlide(
                  duration: const Duration(milliseconds: 700),
                  offset: _visible ? Offset.zero : const Offset(0, 0.1),
                  curve: Curves.easeOutBack,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        AnimatedBuilder(
                          animation: _floatController,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, -10 * _floatController.value),
                              child: child,
                            );
                          },
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x4D0057FF),
                                  blurRadius: 40,
                                  offset: Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Icon(
                                    Icons.hexagon_outlined,
                                    color: Colors.white.withOpacity(0.2),
                                    size: 48,
                                  ),
                                  Icon(
                                    Icons.hexagon,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),

                        // Title
                        Text(
                          'TalentExcel',
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'ASPIRING TALENT CIRCLE',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.soft,
                                letterSpacing: 3,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 32),

                        // Feature Tags
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 500),
                          opacity: _tagsVisible ? 1.0 : 0.0,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: _buildFeatureTags(),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Progress Bar
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 400),
                          opacity: _tagsVisible ? 1.0 : 0.0,
                          child: Container(
                            width: 160,
                            height: 3,
                            decoration: BoxDecoration(
                              color: AppColors.border,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: _tagsVisible ? 1.0 : 0.0,
                              child: AnimatedContainer(
                                duration: const Duration(seconds: 2),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.primary,
                                      AppColors.accent,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // CTA
                        if (_tagsVisible)
                          CustomButton(
                            text: 'Get Started →',
                            onPressed: widget.onGetStarted,
                            isPrimary: true,
                            width: 240,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFeatureTags() {
    final features = [
      ['🚀', 'Grow'],
      ['📚', 'Learn'],
      ['🤝', 'Connect'],
      ['🏆', 'Excel'],
    ];
    return features.map((f) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F0D1B3E),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(f[0], style: const TextStyle(fontSize: 13)),
            const SizedBox(width: 5),
            Text(
              f[1],
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.mid,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
}
