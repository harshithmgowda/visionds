import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class DifficultyBadge extends StatelessWidget {
  final String difficulty;
  final bool small;
  const DifficultyBadge(
      {super.key, required this.difficulty, this.small = false});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.difficultyColor(difficulty);
    final label = difficulty[0].toUpperCase() + difficulty.substring(1);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: small ? 6 : 10, vertical: small ? 2 : 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: color,
          fontSize: small ? 11 : 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
