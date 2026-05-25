import '../models/dsa_pattern.dart';
import '../models/problem.dart';

final List<DSAPattern> patternsP2 = [
  DSAPattern(
    id: 'prefix-sum',
    name: 'Prefix Sum',
    emoji: '➕',
    description: 'Precompute cumulative sums to answer range queries efficiently.',
    colorHex: '#AF52DE',
    problems: [
      Problem(id: 'subarray-sum-k', name: 'Subarray Sum Equals K', difficulty: 'easy', links: ['https://leetcode.com/problems/subarray-sum-equals-k/'], platform: 'leetcode'),
      Problem(id: 'pivot-index', name: 'Find Pivot Index', difficulty: 'easy', links: ['https://leetcode.com/problems/find-pivot-index/'], platform: 'leetcode'),
      Problem(id: 'subarray-sums-div-k', name: 'Subarray Sums Divisible By K', difficulty: 'medium', links: ['https://leetcode.com/problems/subarray-sums-divisible-by-k/'], platform: 'leetcode'),
      Problem(id: 'contiguous-array', name: 'Contiguous Array', difficulty: 'medium', links: ['https://leetcode.com/problems/contiguous-array/'], platform: 'leetcode'),
      Problem(id: 'shortest-subarray-sum-k', name: 'Shortest Subarray With Sum at Least K', difficulty: 'hard', links: ['https://leetcode.com/problems/shortest-subarray-with-sum-at-least-k/'], platform: 'leetcode'),
      Problem(id: 'count-range-sum', name: 'Count Range Sum', difficulty: 'hard', links: ['https://leetcode.com/problems/count-of-range-sum/'], platform: 'leetcode'),
    ],
  ),
  DSAPattern(
    id: 'merge-intervals',
    name: 'Merge Intervals',
    emoji: '🔀',
    description: 'Merge overlapping intervals and handle range-based problems.',
    colorHex: '#5856D6',
    problems: [
      Problem(id: 'merge-intervals', name: 'Merge Intervals', difficulty: 'medium', links: ['https://leetcode.com/problems/merge-intervals/'], platform: 'leetcode'),
      Problem(id: 'insert-interval', name: 'Insert Interval', difficulty: 'medium', links: ['https://leetcode.com/problems/insert-interval/'], platform: 'leetcode'),
      Problem(id: 'intervals-intersection', name: 'Intervals Intersection', difficulty: 'medium', links: ['https://leetcode.com/problems/interval-list-intersections/'], platform: 'leetcode'),
      Problem(id: 'min-meeting-rooms', name: 'Minimum Meeting Rooms', difficulty: 'hard', links: ['https://www.geeksforgeeks.org/problems/attend-all-meetings-ii/1'], platform: 'gfg'),
      Problem(id: 'max-cpu-load', name: 'Maximum CPU Load', difficulty: 'hard', links: ['https://www.geeksforgeeks.org/maximum-cpu-load-from-the-given-list-of-jobs/'], platform: 'gfg'),
      Problem(id: 'employee-free-time', name: 'Employee Free Time', difficulty: 'hard', links: ['https://www.codertrain.co/employee-free-time'], platform: 'leetcode'),
    ],
  ),
  DSAPattern(
    id: 'll-reversal',
    name: 'In-place Reversal of LinkedList',
    emoji: '🔄',
    description: 'Reverse linked lists or sublists in place without extra space.',
    colorHex: '#FF2D55',
    problems: [
      Problem(id: 'reverse-ll', name: 'Reverse a LinkedList', difficulty: 'easy', links: ['https://leetcode.com/problems/reverse-linked-list/'], platform: 'leetcode'),
      Problem(id: 'reverse-sublist', name: 'Reverse a Sub-list', difficulty: 'medium', links: ['https://leetcode.com/problems/reverse-linked-list-ii/'], platform: 'leetcode'),
      Problem(id: 'reverse-pairs', name: 'Reverse List in Pairs', difficulty: 'medium', links: ['https://leetcode.com/problems/swap-nodes-in-pairs/'], platform: 'leetcode'),
      Problem(id: 'reverse-k-group', name: 'Reverse every K-element Sub-list', difficulty: 'hard', links: ['https://leetcode.com/problems/reverse-nodes-in-k-group/'], platform: 'leetcode'),
      Problem(id: 'reverse-even-groups', name: 'Reverse nodes in Even Length Groups', difficulty: 'hard', links: ['https://leetcode.com/problems/reverse-nodes-in-even-length-groups/'], platform: 'leetcode'),
      Problem(id: 'rotate-ll', name: 'Rotate a LinkedList', difficulty: 'medium', links: ['https://leetcode.com/problems/rotate-list/'], platform: 'leetcode'),
    ],
  ),
  DSAPattern(
    id: 'stack',
    name: 'Stack',
    emoji: '📚',
    description: 'Use stack data structure for LIFO-based problems.',
    colorHex: '#00C7BE',
    problems: [
      Problem(id: 'remove-adjacent-dupes', name: 'Remove Adjacent Duplicates', difficulty: 'easy', links: ['https://leetcode.com/problems/remove-all-adjacent-duplicates-in-string/'], platform: 'leetcode'),
      Problem(id: 'balanced-parens', name: 'Balanced Parentheses', difficulty: 'easy', links: ['https://leetcode.com/problems/valid-parentheses/'], platform: 'leetcode'),
      Problem(id: 'next-greater-element', name: 'Next Greater Element', difficulty: 'easy', links: ['https://leetcode.com/problems/next-greater-element-ii/'], platform: 'leetcode'),
      Problem(id: 'daily-temperatures', name: 'Daily Temperatures', difficulty: 'easy', links: ['https://leetcode.com/problems/daily-temperatures/'], platform: 'leetcode'),
      Problem(id: 'remove-nodes-ll', name: 'Remove Nodes From Linked List', difficulty: 'easy', links: ['https://leetcode.com/problems/remove-nodes-from-linked-list/'], platform: 'leetcode'),
      Problem(id: 'remove-adj-dupes-ii', name: 'Remove All Adjacent Duplicates II', difficulty: 'medium', links: ['https://leetcode.com/problems/remove-all-adjacent-duplicates-in-string-ii/'], platform: 'leetcode'),
      Problem(id: 'simplify-path', name: 'Simplify Path', difficulty: 'medium', links: ['https://leetcode.com/problems/simplify-path/'], platform: 'leetcode'),
      Problem(id: 'remove-k-digits', name: 'Remove K Digits', difficulty: 'hard', links: ['https://leetcode.com/problems/remove-k-digits/'], platform: 'leetcode'),
    ],
  ),
];
