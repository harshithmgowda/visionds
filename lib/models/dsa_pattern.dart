import 'problem.dart';

class DSAPattern {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final String colorHex;
  final List<Problem> problems;
  final bool hasVisualizer;

  const DSAPattern({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.colorHex,
    required this.problems,
    this.hasVisualizer = false,
  });

  int get easyCount => problems.where((p) => p.difficulty == 'easy').length;
  int get mediumCount => problems.where((p) => p.difficulty == 'medium').length;
  int get hardCount => problems.where((p) => p.difficulty == 'hard').length;
}
