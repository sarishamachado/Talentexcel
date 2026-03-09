import 'package:flutter/material.dart';
import '../design_system.dart';

class AppAvatar extends StatelessWidget {
  final String name;
  final double size;

  const AppAvatar({
    super.key,
    this.name = "?",
    this.size = 44,
  });

  String get initials {
    if (name.isEmpty) return "?";
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size / 3),
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFF4D94FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.36,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
