import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../theme/app_theme.dart';

class ProgressRing extends StatelessWidget {
  final double percent;
  final double radius;
  final String centerText;
  final Color color;

  const ProgressRing({
    super.key,
    required this.percent,
    this.radius = 60,
    this.centerText = '',
    this.color = AppTheme.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: radius / 8,
      percent: percent.clamp(0.0, 1.0),
      center: Text(
        centerText.isEmpty ? '${(percent * 100).toInt()}%' : centerText,
        style: GoogleFonts.poppins(
          fontSize: radius / 3.5,
          fontWeight: FontWeight.w700,
          color: AppTheme.textPrimary(context),
        ),
      ),
      progressColor: color,
      backgroundColor: color.withValues(alpha: 0.15),
      circularStrokeCap: CircularStrokeCap.round,
      animation: true,
      animationDuration: 800,
    );
  }
}
