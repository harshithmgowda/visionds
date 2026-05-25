import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/dsa_pattern.dart';
import '../theme/app_theme.dart';

class VisualizerScreen extends StatelessWidget {
  final DSAPattern pattern;
  const VisualizerScreen({super.key, required this.pattern});

  @override
  Widget build(BuildContext context) {
    final color =
        Color(int.parse('FF${pattern.colorHex.replaceAll('#', '')}', radix: 16));

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: AppBar(
        backgroundColor: AppTheme.background(context),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('${pattern.emoji} Visualizer',
            style: GoogleFonts.poppins(
                fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.15),
              ),
              child: Center(
                child: Text(pattern.emoji,
                    style: const TextStyle(fontSize: 56)),
              ),
            )
                .animate(onPlay: (c) => c.repeat())
                .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.1, 1.1),
                    duration: 1000.ms)
                .then()
                .scale(
                    begin: const Offset(1.1, 1.1),
                    end: const Offset(1, 1),
                    duration: 1000.ms),
            const SizedBox(height: 32),
            const Text('🎬', style: TextStyle(fontSize: 44)),
            const SizedBox(height: 16),
            Text(
              'Visualization Coming Soon',
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Visual animation for ${pattern.name} will be added soon.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 15, color: AppTheme.secondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
