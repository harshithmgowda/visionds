import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/problem.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/difficulty_badge.dart';

class ProblemDetailScreen extends StatefulWidget {
  final Problem problem;
  const ProblemDetailScreen({super.key, required this.problem});

  @override
  State<ProblemDetailScreen> createState() => _ProblemDetailScreenState();
}

class _ProblemDetailScreenState extends State<ProblemDetailScreen> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNote();
  }

  Future<void> _loadNote() async {
    final note =
        await context.read<ProgressProvider>().getNote(widget.problem.id);
    if (mounted) setState(() => _noteController.text = note);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open URL')));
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
    final problem = widget.problem;

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: AppBar(
        backgroundColor: AppTheme.background(context),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Consumer<ProgressProvider>(
            builder: (context, provider, _) => IconButton(
              icon: Icon(
                provider.isBookmarked(problem.id)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
                color: provider.isBookmarked(problem.id)
                    ? AppTheme.primaryBlue
                    : null,
              ),
              onPressed: () => provider.toggleBookmark(problem.id),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        children: [
          Text(
            problem.name,
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              DifficultyBadge(difficulty: problem.difficulty),
              const SizedBox(width: 8),
              if (problem.isChallenge)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: Colors.amber.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    '⭐ Challenge',
                    style: GoogleFonts.poppins(
                        color: Colors.amber,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Problem Links',
            style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary(context)),
          ),
          const SizedBox(height: 12),
          ...problem.links.map((link) => GestureDetector(
                onTap: () => _openUrl(link),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.card(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: _platformColor(link).withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: _platformColor(link).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.open_in_new,
                            color: _platformColor(link), size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _platformName(link),
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  color: _platformColor(link),
                                  fontSize: 14),
                            ),
                            Text(
                              link,
                              style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: AppTheme.secondaryText),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right, color: _platformColor(link)),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 24),
          Text(
            'Personal Notes',
            style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary(context)),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.card(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _noteController,
              maxLines: 5,
              style: GoogleFonts.poppins(fontSize: 14),
              decoration: InputDecoration(
                hintText:
                    'Add your notes, approach, or observations...',
                hintStyle: GoogleFonts.poppins(
                    color: AppTheme.secondaryText, fontSize: 14),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(14),
              ),
              onChanged: (val) =>
                  context.read<ProgressProvider>().saveNote(problem.id, val),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
      bottomNavigationBar: Consumer<ProgressProvider>(
        builder: (context, provider, _) {
          final solved = provider.isSolved(problem.id);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () => provider.toggleSolved(problem.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 54,
                  decoration: BoxDecoration(
                    color: solved
                        ? AppTheme.successGreen
                        : AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: (solved
                                ? AppTheme.successGreen
                                : AppTheme.primaryBlue)
                            .withValues(alpha: 0.35),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                            solved
                                ? Icons.check_circle
                                : Icons.circle_outlined,
                            color: Colors.white,
                            size: 22),
                        const SizedBox(width: 10),
                        Text(
                          solved
                              ? 'Marked as Solved ✓'
                              : 'Mark as Solved',
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
