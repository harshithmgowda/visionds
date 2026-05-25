import 'viz_data_tp.dart';
import 'viz_data_fsp.dart';
import 'viz_data_sw.dart';
import 'viz_data_bs.dart';
import 'viz_data_kadane.dart';
import 'viz_data_rest.dart';

enum VizType { array, linkedList, tree, stack, graph, intervals, heap, recursion }

class VizStep {
  final List<int> array;
  final int left;
  final int right;
  final Set<int> highlighted;
  final int codeLine;
  final String description;
  final bool isSwap;
  final bool isDone;
  // For tree/graph: edges as [from, to] pairs
  final List<List<int>>? edges;
  // For stack: current stack contents (display strings)
  final List<String>? stackContent;

  const VizStep({
    required this.array,
    required this.left,
    required this.right,
    required this.highlighted,
    required this.codeLine,
    required this.description,
    this.isSwap = false,
    this.isDone = false,
    this.edges,
    this.stackContent,
  });
}

class VizData {
  final String title;
  final String language;
  final List<String> codeLines;
  final List<String> algoSteps;
  final List<VizStep> steps;
  final VizType vizType;
  final bool isLinkedList; // legacy compat
  final int? cycleAt;
  // For graph: adjacency edges [[from,to],...]
  final List<List<int>>? graphEdges;
  // For tree: node labels (if not numeric)
  final List<String>? nodeLabels;

  const VizData({
    required this.title,
    required this.language,
    required this.codeLines,
    required this.algoSteps,
    required this.steps,
    this.vizType = VizType.array,
    this.isLinkedList = false,
    this.cycleAt,
    this.graphEdges,
    this.nodeLabels,
  });
}

VizData? getVizData(String problemId) {
  switch (problemId) {
    // ── Two Pointers ────────────────────────────────
    case 'remove-duplicates': return removeDuplicatesViz;
    case 'squares-sorted': return squaresSortedViz;
    case 'three-sum': return threeSumViz;
    case 'three-sum-closest': return threeSumClosestViz;
    case 'triplets-smaller-sum': return tripletsSmallViz;
    case 'subarray-product-less-k': return subarrayProductViz;
    case 'dutch-flag': return dutchFlagViz;
    case 'four-sum': return fourSumViz;
    case 'backspace-compare': return backspaceViz;
    case 'min-window-sort': return minWindowSortViz;
    // ── Fast & Slow Pointers ────────────────────────
    case 'll-cycle': return llCycleViz;
    case 'll-cycle-ii': return llCycleIIViz;
    case 'happy-number': return happyNumberViz;
    case 'find-duplicate': return findDuplicateViz;
    case 'll-middle': return llMiddleViz;
    case 'll-palindrome': return llPalindromeViz;
    case 'll-reorder': return llReorderViz;
    case 'circular-array-loop': return circularArrayViz;
    // ── Sliding Window ──────────────────────────────
    case 'max-sum-k': return maxSumKViz;
    case 'smallest-subarray-sum': return smallestSubarrayViz;
    case 'no-repeat-substring': return noRepeatViz;
    case 'fruits-baskets': return fruitsViz;
    // ── Kadane's Pattern ────────────────────────────
    case 'max-subarray': return maxSubarrayViz;
    case 'max-product-subarray': return maxProductViz;
    case 'max-sum-circular': return maxSumCircularViz;
    // ── Prefix Sum ──────────────────────────────────
    case 'subarray-sum-k': return subarraySumKViz;
    case 'pivot-index': return pivotIndexViz;
    // ── Merge Intervals ─────────────────────────────
    case 'merge-intervals': return mergeIntervalsViz;
    case 'insert-interval': return insertIntervalViz;
    // ── In-place LL Reversal ────────────────────────
    case 'reverse-ll': return reverseLLViz;
    case 'reverse-sublist': return reverseSublistViz;
    // ── Stack ───────────────────────────────────────
    case 'balanced-parens': return balancedParensViz;
    case 'next-greater-element': return nextGreaterViz;
    // ── Hash Maps ───────────────────────────────────
    case 'first-non-repeat-char': return firstNonRepeatViz;
    // ── Binary Search ───────────────────────────────
    case 'binary-search-basic': return bsBasicViz;
    case 'first-last-pos': return firstLastViz;
    case 'search-rotated': return searchRotatedViz;
    case 'koko-bananas': return kokoViz;
    // ── Heap ────────────────────────────────────────
    case 'kth-largest': return kthLargestViz;
    // ── Recursion & Backtracking ────────────────────
    case 'fibonacci': return fibonacciViz;
    // ── Trees ───────────────────────────────────────
    case 'level-order': return levelOrderViz;
    // ── Graphs ──────────────────────────────────────
    case 'graph-dfs': return graphDfsViz;
    case 'number-of-islands': return numIslandsViz;
    default: return null;
  }
}
