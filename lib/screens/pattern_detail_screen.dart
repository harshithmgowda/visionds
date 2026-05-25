import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/dsa_pattern.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/problem_tile.dart';
import 'visualizer_screen.dart';

class PatternDetailScreen extends StatelessWidget {
  final DSAPattern pattern;
  const PatternDetailScreen({super.key, required this.pattern});

  Color get _color {
    final hex = pattern.colorHex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final color = _color;
    final problemIds = pattern.problems.map((p) => p.id).toList();

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      body: SafeArea(
        top: false,
        child: Consumer<ProgressProvider>(
        builder: (context, provider, _) {
          final solved =
              provider.solvedCountForPattern(pattern.id, problemIds);
          final total = pattern.problems.length;
          final pct = total > 0 ? solved / total : 0.0;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 280,
                backgroundColor: AppTheme.background(context),
                surfaceTintColor: Colors.transparent,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  if (pattern.hasVisualizer)
                    IconButton(
                      icon: const Icon(Icons.play_circle_outline),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                VisualizerScreen(pattern: pattern)),
                      ),
                    ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 80, 16, 16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color.withValues(alpha: 0.85), color],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(pattern.emoji,
                              style: const TextStyle(fontSize: 28)),
                          const SizedBox(height: 4),
                          Text(
                            pattern.name,
                            style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            pattern.description,
                            style: GoogleFonts.poppins(
                                fontSize: 12, color: Colors.white70),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _StatChip(label: 'Total', value: '$total'),
                              const SizedBox(width: 8),
                              _StatChip(label: 'Solved', value: '$solved'),
                              const SizedBox(width: 8),
                              _StatChip(
                                  label: 'Done',
                                  value: '${(pct * 100).toInt()}%'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      _DiffChip(
                          count: pattern.easyCount,
                          label: 'Easy',
                          color: AppTheme.successGreen),
                      const SizedBox(width: 8),
                      _DiffChip(
                          count: pattern.mediumCount,
                          label: 'Medium',
                          color: AppTheme.warningOrange),
                      const SizedBox(width: 8),
                      _DiffChip(
                          count: pattern.hardCount,
                          label: 'Hard',
                          color: AppTheme.dangerRed),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) =>
                      ProblemTile(problem: pattern.problems[i]),
                  childCount: pattern.problems.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          );
        },
      ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(value,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16)),
          Text(label,
              style: GoogleFonts.poppins(
                  color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}

class _DiffChip extends StatelessWidget {
  final int count;
  final String label;
  final Color color;
  const _DiffChip(
      {required this.count, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        '$count $label',
        style: GoogleFonts.poppins(
            color: color, fontWeight: FontWeight.w600, fontSize: 13),
      ),
    );
  }
}
