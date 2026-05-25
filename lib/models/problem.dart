class Problem {
  final String id;
  final String name;
  final String difficulty;
  final List<String> links;
  final String platform;
  final bool isChallenge;

  const Problem({
    required this.id,
    required this.name,
    required this.difficulty,
    required this.links,
    required this.platform,
    this.isChallenge = false,
  });
}
