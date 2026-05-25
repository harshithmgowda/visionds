import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../data/all_patterns_data.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/stat_card.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, _) {
        final totalProblems =
            allPatterns.fold<int>(0, (s, p) => s + p.problems.length);
        final totalSolved = provider.totalSolvedCount;
        final remaining = totalProblems - totalSolved;
        final pct =
            totalProblems > 0 ? totalSolved / totalProblems : 0.0;

        return Scaffold(
          backgroundColor: AppTheme.background(context),
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: AppTheme.background(context),
                surfaceTintColor: Colors.transparent,
                title: Text('Progress',
                    style: GoogleFonts.poppins(
                        fontSize: 22, fontWeight: FontWeight.w700)),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Overall ring card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1C1C2E), Color(0xFF2C2C4E)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            CircularPercentIndicator(
                              radius: 80,
                              lineWidth: 12,
                              percent: pct.clamp(0.0, 1.0),
                              center: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '$totalSolved',
                                    style: GoogleFonts.poppins(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                  Text('solved',
                                      style: GoogleFonts.poppins(
                                          color: Colors.white60,
                                          fontSize: 13)),
                                ],
                              ),
                              progressColor: AppTheme.primaryBlue,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.1),
                              circularStrokeCap: CircularStrokeCap.round,
                              animation: true,
                              animationDuration: 1000,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '${(pct * 100).toStringAsFixed(1)}% Complete',
                              style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$totalSolved of $totalProblems problems solved',
                              style: GoogleFonts.poppins(
                                  color: Colors.white60, fontSize: 14),
                            ),
                            const SizedBox(height: 20),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('🔥',
                                      style: TextStyle(fontSize: 20)),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${provider.streak} day streak',
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Stat tiles
                      Row(
                        children: [
                          Expanded(
                            child: StatCard(
                              label: 'Solved',
                              value: '$totalSolved',
                              color: AppTheme.successGreen,
                              icon: Icons.check_circle_rounded,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatCard(
                              label: 'Remaining',
                              value: '$remaining',
                              color: AppTheme.secondaryText,
                              icon: Icons.pending_rounded,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Difficulty breakdown
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.card(context),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Difficulty Breakdown',
                                style: GoogleFonts.poppins(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600)),
                            const SizedBox(height: 16),
                            _DifficultyRow(
                                label: 'Easy',
                                difficulty: 'easy',
                                provider: provider),
                            const SizedBox(height: 12),
                            _DifficultyRow(
                                label: 'Medium',
                                difficulty: 'medium',
                                provider: provider),
                            const SizedBox(height: 12),
                            _DifficultyRow(
                                label: 'Hard',
                                difficulty: 'hard',
                                provider: provider),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Per-pattern breakdown
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.card(context),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Pattern Breakdown',
                                style: GoogleFonts.poppins(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600)),
                            const SizedBox(height: 16),
                            ...allPatterns.map((pattern) {
                              final ids =
                                  pattern.problems.map((p) => p.id).toList();
                              final s = provider.solvedCountForPattern(
                                  pattern.id, ids);
                              final t = pattern.problems.length;
                              final p2 = t > 0 ? s / t : 0.0;
                              final color = Color(int.parse(
                                  'FF${pattern.colorHex.replaceAll('#', '')}',
                                  radix: 16));
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text(pattern.emoji,
                                            style: const TextStyle(
                                                fontSize: 16)),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            pattern.name,
                                            style: GoogleFonts.poppins(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                        Text(
                                          '$s/$t',
                                          style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              color: color,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: p2,
                                        backgroundColor:
                                            color.withValues(alpha: 0.15),
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                color),
                                        minHeight: 6,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        );
      },
    );
  }
}

class _DifficultyRow extends StatelessWidget {
  final String label;
  final String difficulty;
  final ProgressProvider provider;

  const _DifficultyRow(
      {required this.label,
      required this.difficulty,
      required this.provider});

  @override
  Widget build(BuildContext context) {
    final allProbs = allPatterns
        .expand((p) => p.problems)
        .where((p) => p.difficulty == difficulty)
        .toList();
    final total = allProbs.length;
    final solved = allProbs.where((p) => provider.isSolved(p.id)).length;
    final pct = total > 0 ? solved / total : 0.0;
    final color = AppTheme.difficultyColor(difficulty);

    return Row(
      children: [
        SizedBox(
          width: 64,
          child: Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: color, fontWeight: FontWeight.w600)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              backgroundColor: color.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text('$solved/$total',
            style: GoogleFonts.poppins(
                fontSize: 12, color: AppTheme.secondaryText)),
      ],
    );
  }
}
