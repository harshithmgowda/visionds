import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/viz_data.dart';
import '../models/problem.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../screens/algorithm_visualizer_screen.dart';
import '../screens/problem_detail_screen.dart';

class ProblemTile extends StatelessWidget {
  final Problem problem;
  const ProblemTile({super.key, required this.problem});

  void _showBottomSheet(BuildContext context) {
    final hasViz = getVizData(problem.id) != null;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ProblemBottomSheet(problem: problem, hasViz: hasViz),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, _) {
        final solved = provider.isSolved(problem.id);
        return GestureDetector(
          onTap: () => _showBottomSheet(context),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.card(context),
              borderRadius: BorderRadius.circular(12),
              border: solved
                  ? Border.all(color: AppTheme.successGreen.withValues(alpha: 0.4))
                  : null,
            ),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (problem.isChallenge)
                    Container(
                      margin: const EdgeInsets.only(bottom: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('⭐ Challenge',
                        style: GoogleFonts.poppins(fontSize: 10, color: Colors.amber, fontWeight: FontWeight.w600)),
                    ),
                  Row(children: [
                    Expanded(
                      child: Text(problem.name,
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                    ),
                    if (getVizData(problem.id) != null)
                      Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF9B59B6).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.play_circle_outline, color: Color(0xFF9B59B6), size: 12),
                          const SizedBox(width: 3),
                          Text('Viz', style: GoogleFonts.poppins(fontSize: 10, color: Color(0xFF9B59B6), fontWeight: FontWeight.w600)),
                        ]),
                      ),
                  ]),
                  const SizedBox(height: 6),
                  Row(children: [
                    Container(width: 8, height: 8,
                      decoration: BoxDecoration(color: AppTheme.difficultyColor(problem.difficulty), shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(
                      problem.difficulty[0].toUpperCase() + problem.difficulty.substring(1),
                      style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.difficultyColor(problem.difficulty), fontWeight: FontWeight.w500)),
                    const SizedBox(width: 10),
                    _PlatformBadge(platform: problem.platform),
                  ]),
                ]),
              ),
              GestureDetector(
                onTap: () => provider.toggleSolved(problem.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: solved ? AppTheme.successGreen : Colors.transparent,
                    border: Border.all(color: solved ? AppTheme.successGreen : AppTheme.separator, width: 2),
                  ),
                  child: solved ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _ProblemBottomSheet extends StatelessWidget {
  final Problem problem;
  final bool hasViz;
  const _ProblemBottomSheet({required this.problem, required this.hasViz});

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  String _platformName(String url) {
    if (url.contains('leetcode.com')) return 'LeetCode';
    if (url.contains('geeksforgeeks.org')) return 'GeeksForGeeks';
    return 'Open Link';
  }

  Color _platformColor(String url) {
    if (url.contains('leetcode.com')) return const Color(0xFFFF9F00);
    if (url.contains('geeksforgeeks.org')) return const Color(0xFF2F8D46);
    return AppTheme.primaryBlue;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF1C1C1E) : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20, right: 20, top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4,
          decoration: BoxDecoration(color: AppTheme.separator, borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(problem.name,
              style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Row(children: [
              Container(width: 8, height: 8,
                decoration: BoxDecoration(color: AppTheme.difficultyColor(problem.difficulty), shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text(problem.difficulty[0].toUpperCase() + problem.difficulty.substring(1),
                style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.difficultyColor(problem.difficulty), fontWeight: FontWeight.w500)),
            ]),
          ])),
          Consumer<ProgressProvider>(
            builder: (context, provider, _) {
              final solved = provider.isSolved(problem.id);
              return GestureDetector(
                onTap: () => provider.toggleSolved(problem.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: solved ? AppTheme.successGreen.withValues(alpha: 0.12) : AppTheme.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: solved ? AppTheme.successGreen : AppTheme.primaryBlue),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(solved ? Icons.check_circle : Icons.circle_outlined,
                      color: solved ? AppTheme.successGreen : AppTheme.primaryBlue, size: 16),
                    const SizedBox(width: 6),
                    Text(solved ? 'Solved' : 'Mark Solved',
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600,
                        color: solved ? AppTheme.successGreen : AppTheme.primaryBlue)),
                  ]),
                ),
              );
            },
          ),
        ]),
        const SizedBox(height: 20),
        if (hasViz) ...[
          _ActionButton(
            icon: Icons.play_circle_fill_rounded,
            label: 'Visualize Algorithm',
            subtitle: 'Step-by-step animation with C code',
            color: const Color(0xFF9B59B6),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => AlgorithmVisualizerScreen(
                  problemId: problem.id,
                  problemName: problem.name,
                ),
              ));
            },
          ),
          const SizedBox(height: 10),
        ],
        ...problem.links.map((link) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _ActionButton(
            icon: Icons.open_in_new_rounded,
            label: 'Open on ${_platformName(link)}',
            subtitle: link,
            color: _platformColor(link),
            onTap: () { Navigator.pop(context); _openUrl(context, link); },
          ),
        )),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(
              builder: (_) => ProblemDetailScreen(problem: problem),
            ));
          },
          child: Text('View Details & Notes',
            style: GoogleFonts.poppins(color: AppTheme.primaryBlue, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.subtitle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: color)),
            Text(subtitle, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.secondaryText),
              maxLines: 1, overflow: TextOverflow.ellipsis),
          ])),
          Icon(Icons.arrow_forward_ios_rounded, color: color, size: 16),
        ]),
      ),
    );
  }
}

class _PlatformBadge extends StatelessWidget {
  final String platform;
  const _PlatformBadge({required this.platform});

  @override
  Widget build(BuildContext context) {
    String label; Color color;
    switch (platform) {
      case 'leetcode': label = 'LC'; color = const Color(0xFFFF9F00); break;
      case 'gfg': label = 'GFG'; color = const Color(0xFF2F8D46); break;
      default: label = 'BOTH'; color = AppTheme.primaryBlue;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: GoogleFonts.poppins(fontSize: 11, color: color, fontWeight: FontWeight.w700)),
    );
  }
}
