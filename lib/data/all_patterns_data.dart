import '../models/dsa_pattern.dart';
import 'patterns_part1.dart';
import 'patterns_part2.dart';
import 'patterns_part3.dart';
import 'patterns_part4.dart';

final List<DSAPattern> allPatterns = [
  ...patternsP1,
  ...patternsP2,
  ...patternsP3,
  ...patternsP4,
];

const Map<String, List<String>> patternGroups = {
  'Arrays & Strings': ['two-pointers', 'sliding-window', 'kadane', 'prefix-sum'],
  'Linked Lists': ['fast-slow-pointers', 'merge-intervals', 'll-reversal'],
  'Search & Sort': ['binary-search', 'heap'],
  'Core Structures': ['stack', 'hash-maps'],
  'Advanced': ['recursion-backtracking', 'trees', 'graphs'],
};
