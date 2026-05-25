import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressProvider extends ChangeNotifier {
  static const String _solvedKey = 'solved_problems';
  static const String _bookmarkedKey = 'bookmarked_problems';
  static const String _notesKey = 'problem_notes_';
  static const String _lastSolvedKey = 'last_solved_date';
  static const String _streakKey = 'streak_count';
  static const String _themeModeKey = 'theme_mode';

  Set<String> _solvedIds = {};
  Set<String> _bookmarkedIds = {};
  int _streak = 0;
  ThemeMode _themeMode = ThemeMode.system;

  Set<String> get solvedIds => _solvedIds;
  Set<String> get bookmarkedIds => _bookmarkedIds;
  int get streak => _streak;
  int get totalSolvedCount => _solvedIds.length;
  ThemeMode get themeMode => _themeMode;

  ProgressProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _solvedIds = (prefs.getStringList(_solvedKey) ?? []).toSet();
    _bookmarkedIds = (prefs.getStringList(_bookmarkedKey) ?? []).toSet();
    _streak = prefs.getInt(_streakKey) ?? 0;
    final tm = prefs.getString(_themeModeKey) ?? 'system';
    _themeMode = tm == 'light'
        ? ThemeMode.light
        : tm == 'dark'
            ? ThemeMode.dark
            : ThemeMode.system;
    notifyListeners();
  }

  bool isSolved(String problemId) => _solvedIds.contains(problemId);
  bool isBookmarked(String problemId) => _bookmarkedIds.contains(problemId);

  int solvedCountForPattern(String patternId, List<String> problemIds) =>
      problemIds.where((id) => _solvedIds.contains(id)).length;

  Future<void> toggleSolved(String problemId) async {
    if (_solvedIds.contains(problemId)) {
      _solvedIds.remove(problemId);
    } else {
      _solvedIds.add(problemId);
      await _updateStreak();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_solvedKey, _solvedIds.toList());
    notifyListeners();
  }

  Future<void> toggleBookmark(String problemId) async {
    if (_bookmarkedIds.contains(problemId)) {
      _bookmarkedIds.remove(problemId);
    } else {
      _bookmarkedIds.add(problemId);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarkedKey, _bookmarkedIds.toList());
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    final val = mode == ThemeMode.light
        ? 'light'
        : mode == ThemeMode.dark
            ? 'dark'
            : 'system';
    await prefs.setString(_themeModeKey, val);
    notifyListeners();
  }

  Future<void> _updateStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final lastSolvedStr = prefs.getString(_lastSolvedKey);
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month}-${today.day}';
    if (lastSolvedStr == null) {
      _streak = 1;
    } else if (lastSolvedStr != todayStr) {
      final parts = lastSolvedStr.split('-');
      final last = DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
      final diff = today.difference(last).inDays;
      if (diff == 1) {
        _streak++;
      } else if (diff > 1) {
        _streak = 1;
      }
    }
    await prefs.setString(_lastSolvedKey, todayStr);
    await prefs.setInt(_streakKey, _streak);
  }

  Future<String> getNote(String problemId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('$_notesKey$problemId') ?? '';
  }

  Future<void> saveNote(String problemId, String note) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_notesKey$problemId', note);
  }
}
