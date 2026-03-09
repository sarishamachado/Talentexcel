import 'package:flutter/material.dart';
import '../design_system.dart';

class Pill extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color? backgroundColor;

  const Pill({
    super.key,
    required this.child,
    this.color = AppColors.primary,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color:
            backgroundColor ?? color.withOpacity(0.09), // 0x18 in JSX is ~0.09
        borderRadius: BorderRadius.circular(20),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
        child: child,
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Pill(
          color: AppColors.danger,
          backgroundColor: AppColors.dangerSoft,
          child: const Text('Pending'),
        );
      case 'in-progress':
        return Pill(
          color: AppColors.gold,
          backgroundColor: AppColors.goldSoft,
          child: const Text('In Progress'),
        );
      case 'done':
        return Pill(
          color: AppColors.accent,
          backgroundColor: AppColors.accentSoft,
          child: const Text('Done'),
        );
      default:
        return Pill(
          color: AppColors.danger,
          backgroundColor: AppColors.dangerSoft,
          child: const Text('Pending'),
        );
    }
  }
}
