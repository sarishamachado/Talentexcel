import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/custom_button.dart';

class OnboardingFormScreen extends StatefulWidget {
  final VoidCallback onComplete;
  const OnboardingFormScreen({super.key, required this.onComplete});

  @override
  State<OnboardingFormScreen> createState() => _OnboardingFormScreenState();
}

class _OnboardingFormScreenState extends State<OnboardingFormScreen> {
  int _currentStep = 0;

  // Form Controllers
  final _introController = TextEditingController();
  final _projectController = TextEditingController();
  final _skillsController = TextEditingController();
  final _learnController = TextEditingController();

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    } else {
      widget.onComplete();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildProgress(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStepHeader(),
                    const SizedBox(height: 32),
                    _buildStepContent(),
                  ],
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgress() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: AppColors.white,
      child: Row(
        children: List.generate(4, (index) {
          bool isCompleted = index < _currentStep;
          bool isActive = index == _currentStep;
          return Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isCompleted || isActive
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepHeader() {
    final titles = [
      'Tell us about yourself',
      'Your current project',
      'Skills & Tools',
      'Learning Goals',
    ];
    final descs = [
      'Let’s start with a brief introduction.',
      'What are you currently building or planning?',
      'What tools are you familiar with?',
      'What do you hope to achieve during this internship?',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titles[_currentStep],
          style: const TextStyle(
            fontSize: 28,
            fontFamily: 'DM Serif Display',
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          descs[_currentStep],
          style: const TextStyle(color: AppColors.soft, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildTextArea(
          'Introduction',
          'Tell us who you are, your background, and your interests...',
          _introController,
        );
      case 1:
        return _buildTextArea(
          'Project Description',
          'Describe your current project or an idea you want to work on...',
          _projectController,
        );
      case 2:
        return _buildTextArea(
          'Skills & Tools',
          'e.g. Flutter, React, Python, Figma, etc.',
          _skillsController,
        );
      case 3:
        return _buildTextArea(
          'What would you like to learn?',
          'Be specific about the skills or experiences you want to gain...',
          _learnController,
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildTextArea(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.text.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: AppColors.soft, fontSize: 14),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.text.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: OutlinedButton(
                  onPressed: _prevStep,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.border, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Back',
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          Expanded(
            flex: 2,
            child: CustomButton(
              text: _currentStep == 3 ? 'Complete Setup →' : 'Continue →',
              onPressed: _nextStep,
            ),
          ),
        ],
      ),
    );
  }
}
