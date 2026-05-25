import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/all_patterns_data.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/pattern_card.dart';
import 'problem_detail_screen.dart';
import 'progress_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _selectedTab,
          children: const [
            _PatternsTab(),
            ProgressScreen(),
            _BookmarksTab(),
            _SettingsTab(),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: _selectedTab,
          onDestinationSelected: (i) => setState(() => _selectedTab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Patterns'),
            NavigationDestination(icon: Icon(Icons.bar_chart_rounded), label: 'Progress'),
            NavigationDestination(icon: Icon(Icons.bookmark_rounded), label: 'Bookmarks'),
            NavigationDestination(icon: Icon(Icons.settings_rounded), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Patterns Tab
// ─────────────────────────────────────────────────────────────────────────────
class _PatternsTab extends StatelessWidget {
  const _PatternsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, _) {
        final totalProblems =
            allPatterns.fold<int>(0, (s, p) => s + p.problems.length);
        final totalSolved = provider.totalSolvedCount;
        final pct = totalProblems > 0 ? totalSolved / totalProblems : 0.0;

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              expandedHeight: 120,
              backgroundColor: AppTheme.background(context),
              surfaceTintColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.only(left: 16, bottom: 50),
                title: Text(
                  'DSA Patterns',
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: AppTheme.textPrimary(context),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$totalSolved of $totalProblems problems solved',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppTheme.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: pct,
                        backgroundColor:
                            AppTheme.primaryBlue.withValues(alpha: 0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryBlue),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            for (final entry in patternGroups.entries)
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        entry.key.toUpperCase(),
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                          color: AppTheme.secondaryText,
                        ),
                      ),
                    ),
                    for (final patternId in entry.value)
                      if (allPatterns.any((p) => p.id == patternId))
                        PatternCard(
                          pattern: allPatterns
                              .firstWhere((p) => p.id == patternId),
                        ),
                  ],
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Bookmarks Tab
// ─────────────────────────────────────────────────────────────────────────────
class _BookmarksTab extends StatelessWidget {
  const _BookmarksTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, _) {
        final bookmarked = allPatterns
            .expand((p) => p.problems)
            .where((p) => provider.isBookmarked(p.id))
            .toList();

        return Scaffold(
          backgroundColor: AppTheme.background(context),
          appBar: AppBar(
            title: Text('Bookmarks', style: AppTheme.titleStyle),
            backgroundColor: AppTheme.background(context),
          ),
          body: bookmarked.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('🔖',
                          style: TextStyle(fontSize: 56)),
                      const SizedBox(height: 16),
                      Text('No bookmarks yet',
                          style: AppTheme.headlineStyle
                              .copyWith(color: AppTheme.textPrimary(context))),
                      const SizedBox(height: 8),
                      Text(
                        'Bookmark problems from the detail screen',
                        style: AppTheme.captionStyle
                            .copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: bookmarked.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, indent: 16),
                  itemBuilder: (context, i) {
                    final p = bookmarked[i];
                    return ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProblemDetailScreen(problem: p),
                          ),
                        );
                      },
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.bookmark,
                            color: AppTheme.primaryBlue, size: 18),
                      ),
                      title: Text(p.name,
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text(
                        p.difficulty[0].toUpperCase() + p.difficulty.substring(1),
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: AppTheme.difficultyColor(p.difficulty)),
                      ),
                      trailing: const Icon(Icons.chevron_right,
                          color: AppTheme.secondaryText),
                    );
                  },
                ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Settings Tab
// ─────────────────────────────────────────────────────────────────────────────
class _SettingsTab extends StatelessWidget {
  const _SettingsTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: AppBar(
        title: Text('Settings', style: AppTheme.titleStyle),
        backgroundColor: AppTheme.background(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: Consumer<ProgressProvider>(
        builder: (context, provider, _) {
          return ListView(
            children: [
              const SizedBox(height: 16),

              // ── Appearance ──────────────────────────────────────────────
              _SettingsSection(
                title: 'Appearance',
                children: [
                  _ThemeTile(
                    currentMode: provider.themeMode,
                    onChanged: (mode) => provider.setThemeMode(mode),
                  ),
                ],
              ),

              // ── About ───────────────────────────────────────────────────
              _SettingsSection(
                title: 'About',
                children: [
                  _SettingsTile(
                    icon: Icons.code,
                    label: 'DSA Patterns Tracker',
                    subtitle: 'v1.0.0',
                    color: AppTheme.primaryBlue,
                  ),
                  _SettingsTile(
                    icon: Icons.category_rounded,
                    label: 'Total Patterns',
                    subtitle: '${allPatterns.length} patterns',
                    color: AppTheme.successGreen,
                  ),
                  _SettingsTile(
                    icon: Icons.list_alt_rounded,
                    label: 'Total Problems',
                    subtitle:
                        '${allPatterns.fold<int>(0, (s, p) => s + p.problems.length)} problems',
                    color: AppTheme.warningOrange,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Theme picker tile
// ─────────────────────────────────────────────────────────────────────────────
class _ThemeTile extends StatelessWidget {
  final ThemeMode currentMode;
  final ValueChanged<ThemeMode> onChanged;

  const _ThemeTile({required this.currentMode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.brightness_6_rounded,
                    color: AppTheme.primaryBlue, size: 18),
              ),
              const SizedBox(width: 12),
              Text('Theme',
                  style: GoogleFonts.poppins(
                      fontSize: 15, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _ThemeChip(
                label: '☀️  Light',
                selected: currentMode == ThemeMode.light,
                onTap: () => onChanged(ThemeMode.light),
              ),
              const SizedBox(width: 8),
              _ThemeChip(
                label: '🌙  Dark',
                selected: currentMode == ThemeMode.dark,
                onTap: () => onChanged(ThemeMode.dark),
              ),
              const SizedBox(width: 8),
              _ThemeChip(
                label: '⚙️  System',
                selected: currentMode == ThemeMode.system,
                onTap: () => onChanged(ThemeMode.system),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThemeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _ThemeChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primaryBlue
              : AppTheme.primaryBlue.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppTheme.primaryBlue
                : AppTheme.separator,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppTheme.textPrimary(context),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Reusable section + tile
// ─────────────────────────────────────────────────────────────────────────────
class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SettingsSection(
      {required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: AppTheme.secondaryText,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppTheme.card(context),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Color color;
  const _SettingsTile(
      {required this.icon,
      required this.label,
      this.subtitle,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(label,
          style:
              GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle!,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: AppTheme.secondaryText))
          : null,
      trailing: const Icon(Icons.chevron_right,
          color: AppTheme.secondaryText, size: 20),
    );
  }
}
