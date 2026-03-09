import 'package:flutter/material.dart';
import '../design_system.dart';

class RoadmapWidget extends StatelessWidget {
  const RoadmapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final milestones = [
      {
        'title': 'Foundation',
        'desc': 'Logic & Basics',
        'status': 'completed',
        'icon': Icons.check_circle_rounded,
      },
      {
        'title': 'Frontend',
        'desc': 'React & UI/UX',
        'status': 'current',
        'icon': Icons.rocket_launch_rounded,
      },
      {
        'title': 'Backend',
        'desc': 'Node & Cloud',
        'status': 'upcoming',
        'icon': Icons.storage_rounded,
      },
      {
        'title': 'Launch',
        'desc': 'Portfolio Live',
        'status': 'upcoming',
        'icon': Icons.public_rounded,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your Success Path',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.text,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'On Track',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(milestones.length, (idx) {
              final m = milestones[idx];
              final isLast = idx == milestones.length - 1;
              final bool isCompleted = m['status'] == 'completed';
              final bool isCurrent = m['status'] == 'current';

              return Expanded(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted
                                ? AppColors.accent
                                : (isCurrent
                                      ? AppColors.primary
                                      : AppColors.border),
                            boxShadow: isCurrent
                                ? [
                                    BoxShadow(
                                      color: AppColors.primary.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Icon(
                            m['icon'] as IconData,
                            color: isCompleted || isCurrent
                                ? Colors.white
                                : AppColors.soft,
                            size: 20,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          m['title'] as String,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: isCurrent
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isCurrent ? AppColors.text : AppColors.soft,
                          ),
                        ),
                      ],
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 20),
                          color: isCompleted
                              ? AppColors.accent
                              : AppColors.border,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
