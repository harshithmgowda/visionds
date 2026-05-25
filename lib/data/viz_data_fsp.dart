import 'viz_data.dart';

// Linked list nodes. L=slow, R=fast.

const llCycleViz = VizData(
  title: 'LinkedList Cycle', language: 'C', isLinkedList: true, cycleAt: 1,
  codeLines: ['ListNode *slow=head, *fast=head;','while (fast && fast->next) {','  slow = slow->next;','  fast = fast->next->next;','  if (slow == fast)','    return true;','}','return false;'],
  algoSteps: ['1. slow=head, fast=head','2. slow moves 1 step','3. fast moves 2 steps','4. If they meet → cycle','5. If fast hits null → no cycle'],
  steps: [
    VizStep(array:[3,2,0,4], left:0, right:0, highlighted:{}, codeLine:0, description:'List: 3→2→0→4→(back to 2)\nslow=0, fast=0'),
    VizStep(array:[3,2,0,4], left:1, right:2, highlighted:{}, codeLine:2, description:'slow→node1(2), fast→node2(0)'),
    VizStep(array:[3,2,0,4], left:2, right:0, highlighted:{}, codeLine:3, description:'slow→node2(0), fast wraps back\nthrough cycle!'),
    VizStep(array:[3,2,0,4], left:3, right:2, highlighted:{}, codeLine:2, description:'slow→node3(4), fast→node2(0)'),
    VizStep(array:[3,2,0,4], left:1, right:1, highlighted:{1}, codeLine:4, description:'slow→node1, fast→node1\nThey meet!', isSwap:true),
    VizStep(array:[3,2,0,4], left:1, right:1, highlighted:{1}, codeLine:5, description:'🎉 Cycle detected! Return true', isDone:true),
  ],
);

const llCycleIIViz = VizData(
  title: 'Start of Cycle', language: 'C', isLinkedList: true, cycleAt: 2,
  codeLines: ['// Phase 1: detect cycle','slow=head; fast=head;','while (fast && fast->next) {','  slow=slow->next;','  fast=fast->next->next;','  if (slow==fast) break;','}','// Phase 2: find start','slow = head;','while (slow != fast) {','  slow=slow->next;','  fast=fast->next;','}','return slow;'],
  algoSteps: ['1. Phase 1: detect meeting point','2. slow 1 step, fast 2 steps','3. Phase 2: reset slow to head','4. Both move 1 step at a time','5. Meeting point = cycle start'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:0, right:0, highlighted:{}, codeLine:1, description:'List: 1→2→3→4→5→(back to 3)\nPhase 1: find meeting point'),
    VizStep(array:[1,2,3,4,5], left:1, right:2, highlighted:{}, codeLine:3, description:'slow→1(val=2), fast→2(val=3)'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{}, codeLine:3, description:'slow→2(val=3), fast→4(val=5)'),
    VizStep(array:[1,2,3,4,5], left:3, right:3, highlighted:{3}, codeLine:5, description:'slow→3(4), fast→3(4)\nMet! Phase 1 done', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:0, right:3, highlighted:{}, codeLine:8, description:'Phase 2: reset slow=head\nslow=0, fast stays at 3'),
    VizStep(array:[1,2,3,4,5], left:1, right:4, highlighted:{}, codeLine:10, description:'Both move 1 step\nslow→1, fast→4'),
    VizStep(array:[1,2,3,4,5], left:2, right:2, highlighted:{2}, codeLine:9, description:'slow→2, fast→2\nMet at cycle start!', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:2, right:2, highlighted:{2}, codeLine:13, description:'🎉 Cycle starts at node 2 (val=3)', isDone:true),
  ],
);

const happyNumberViz = VizData(
  title: 'Happy Number', language: 'C', isLinkedList: true,
  codeLines: ['int slow = n, fast = n;','do {','  slow = sumDigitsSq(slow);','  fast = sumDigitsSq(','    sumDigitsSq(fast));','} while (slow != fast);','return slow == 1;'],
  algoSteps: ['1. slow & fast start at n','2. slow: one sum-of-squares step','3. fast: two steps','4. If they meet at 1 → happy','5. If meet elsewhere → not happy'],
  steps: [
    VizStep(array:[19,82,68,100,1], left:0, right:0, highlighted:{}, codeLine:0, description:'n=19 → chain: 19→82→68→100→1\nslow=19, fast=19'),
    VizStep(array:[19,82,68,100,1], left:1, right:2, highlighted:{}, codeLine:2, description:'slow: 1²+9²=82\nfast: 19→82→68'),
    VizStep(array:[19,82,68,100,1], left:2, right:4, highlighted:{}, codeLine:2, description:'slow: 8²+2²=68\nfast: 68→100→1'),
    VizStep(array:[19,82,68,100,1], left:3, right:4, highlighted:{}, codeLine:2, description:'slow: 6²+8²=100\nfast: 1→1 (stays)'),
    VizStep(array:[19,82,68,100,1], left:4, right:4, highlighted:{4}, codeLine:5, description:'slow: 1²+0²+0²=1\nslow == fast == 1!', isSwap:true),
    VizStep(array:[19,82,68,100,1], left:4, right:4, highlighted:{4}, codeLine:6, description:'🎉 19 is a Happy Number!', isDone:true),
  ],
);

const findDuplicateViz = VizData(
  title: 'Find Duplicate', language: 'C', isLinkedList: true, cycleAt: 2,
  codeLines: ['int slow=nums[0], fast=nums[0];','// Phase 1','do {','  slow = nums[slow];','  fast = nums[nums[fast]];','} while (slow != fast);','// Phase 2','slow = nums[0];','while (slow != fast) {','  slow = nums[slow];','  fast = nums[fast];','}','return slow;'],
  algoSteps: ['1. Treat values as next-pointers','2. Phase 1: find cycle meeting pt','3. slow=nums[slow], fast=2 jumps','4. Phase 2: reset slow to nums[0]','5. Both move 1 step → meet at dup'],
  steps: [
    VizStep(array:[1,3,4,2,2], left:1, right:1, highlighted:{0}, codeLine:0, description:'nums=[1,3,4,2,2]\nslow=nums[0]=1, fast=nums[0]=1'),
    VizStep(array:[1,3,4,2,2], left:3, right:2, highlighted:{}, codeLine:3, description:'slow=nums[1]=3\nfast=nums[nums[1]]=nums[3]=2'),
    VizStep(array:[1,3,4,2,2], left:2, right:2, highlighted:{2}, codeLine:5, description:'slow=nums[3]=2\nfast=nums[nums[2]]=nums[4]=2\nMet!', isSwap:true),
    VizStep(array:[1,3,4,2,2], left:1, right:2, highlighted:{}, codeLine:7, description:'Phase 2: slow=nums[0]=1'),
    VizStep(array:[1,3,4,2,2], left:3, right:4, highlighted:{}, codeLine:9, description:'slow=nums[1]=3, fast=nums[2]=4'),
    VizStep(array:[1,3,4,2,2], left:2, right:2, highlighted:{2}, codeLine:9, description:'slow=nums[3]=2, fast=nums[4]=2\nMet at duplicate!', isSwap:true),
    VizStep(array:[1,3,4,2,2], left:2, right:2, highlighted:{2}, codeLine:12, description:'🎉 Duplicate = 2', isDone:true),
  ],
);

const llMiddleViz = VizData(
  title: 'Middle of LinkedList', language: 'C', isLinkedList: true,
  codeLines: ['ListNode *slow=head, *fast=head;','while (fast && fast->next) {','  slow = slow->next;','  fast = fast->next->next;','}','return slow;'],
  algoSteps: ['1. slow=head, fast=head','2. slow moves 1 step','3. fast moves 2 steps','4. When fast reaches end','5. slow is at middle'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:0, right:0, highlighted:{}, codeLine:0, description:'List: 1→2→3→4→5\nslow=0, fast=0'),
    VizStep(array:[1,2,3,4,5], left:1, right:2, highlighted:{}, codeLine:2, description:'slow→node1(2), fast→node2(3)'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{}, codeLine:2, description:'slow→node2(3), fast→node4(5)\nfast at end!'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{2}, codeLine:1, description:'fast->next is null → exit loop'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{2}, codeLine:5, description:'🎉 Middle = node2 (val=3)', isDone:true),
  ],
);

const llPalindromeViz = VizData(
  title: 'Palindrome LinkedList', language: 'C', isLinkedList: true,
  codeLines: ['// Find middle','slow=head; fast=head;','while (fast && fast->next)','  slow++, fast+=2;','// Reverse second half','prev=NULL;','while (slow) reverse...','// Compare halves','p1=head; p2=reversed;','while (p2) {','  if (p1->val != p2->val) return 0;','  p1=p1->next; p2=p2->next; }','return 1;'],
  algoSteps: ['1. Find middle with slow/fast','2. Reverse second half','3. Compare first & reversed half','4. All match → palindrome','5. Mismatch → not palindrome'],
  steps: [
    VizStep(array:[1,2,3,2,1], left:0, right:0, highlighted:{}, codeLine:1, description:'List: 1→2→3→2→1\nStep 1: Find middle'),
    VizStep(array:[1,2,3,2,1], left:1, right:2, highlighted:{}, codeLine:3, description:'slow→1, fast→2'),
    VizStep(array:[1,2,3,2,1], left:2, right:4, highlighted:{2}, codeLine:3, description:'slow→2(mid), fast→4(end)'),
    VizStep(array:[1,2,3,1,2], left:2, right:4, highlighted:{3,4}, codeLine:5, description:'Step 2: Reverse second half\n[2,1] → [1,2]', isSwap:true),
    VizStep(array:[1,2,3,1,2], left:0, right:4, highlighted:{0,4}, codeLine:8, description:'Compare: node0(1) vs rev(1) ✓'),
    VizStep(array:[1,2,3,1,2], left:1, right:3, highlighted:{1,3}, codeLine:11, description:'node1(2) vs rev(2) ✓'),
    VizStep(array:[1,2,3,1,2], left:1, right:3, highlighted:{}, codeLine:12, description:'🎉 It IS a palindrome!', isDone:true),
  ],
);

const llReorderViz = VizData(
  title: 'Reorder LinkedList', language: 'C', isLinkedList: true,
  codeLines: ['// Find middle','slow=head; fast=head;','while (fast->next && fast->next->next)','  slow++, fast+=2;','// Reverse second half','second = reverse(slow->next);','slow->next = NULL;','// Merge alternating','first=head;','while (second) {','  first->next=second;','  second->next=next1;','  advance both; }'],
  algoSteps: ['1. Find middle of list','2. Reverse the second half','3. Merge: alternate from each','4. L1→Ln→L2→Ln-1→...','5. Result is interleaved'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:0, right:0, highlighted:{}, codeLine:1, description:'List: 1→2→3→4→5\nFind middle'),
    VizStep(array:[1,2,3,4,5], left:1, right:2, highlighted:{}, codeLine:3, description:'slow→1, fast→2'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{2}, codeLine:3, description:'slow→2(mid), fast→4\nSplit: [1,2,3] + [4,5]'),
    VizStep(array:[1,2,3,5,4], left:2, right:4, highlighted:{3,4}, codeLine:5, description:'Reverse [4,5] → [5,4]', isSwap:true),
    VizStep(array:[1,5,2,4,3], left:0, right:3, highlighted:{0,1}, codeLine:8, description:'Merge: 1→5→2→4→3', isSwap:true),
    VizStep(array:[1,5,2,4,3], left:0, right:4, highlighted:{}, codeLine:12, description:'🎉 Reordered: 1→5→2→4→3', isDone:true),
  ],
);

const circularArrayViz = VizData(
  title: 'Circular Array Loop', language: 'C', isLinkedList: true, cycleAt: 0,
  codeLines: ['for (i=0; i<n; i++) {','  slow=i; fast=i;','  do {','    slow = next(nums, slow);','    fast = next(nums,','      next(nums, fast));','  } while (slow!=fast);','  if (slow==fast &&','      next(nums,slow)!=slow)','    return true;','}','return false;'],
  algoSteps: ['1. Try each index as start','2. slow: 1 step, fast: 2 steps','3. next = (i+nums[i]) % n','4. If meet & cycle>1 → true','5. All directions must be same'],
  steps: [
    VizStep(array:[2,-1,1,2,2], left:0, right:0, highlighted:{0}, codeLine:1, description:'nums=[2,-1,1,2,2]\nStart i=0, slow=0, fast=0'),
    VizStep(array:[2,-1,1,2,2], left:2, right:4, highlighted:{}, codeLine:3, description:'slow: (0+2)%5=2\nfast: 0→2→3'),
    VizStep(array:[2,-1,1,2,2], left:3, right:2, highlighted:{}, codeLine:3, description:'slow: (2+1)%5=3\nfast: 3→0→2'),
    VizStep(array:[2,-1,1,2,2], left:0, right:0, highlighted:{0}, codeLine:6, description:'slow: (3+2)%5=0\nfast: 2→3→0\nslow==fast!', isSwap:true),
    VizStep(array:[2,-1,1,2,2], left:0, right:0, highlighted:{0,2,3}, codeLine:7, description:'Cycle: 0→2→3→0 (length 3)\nAll positive → same direction ✓'),
    VizStep(array:[2,-1,1,2,2], left:0, right:0, highlighted:{0,2,3}, codeLine:9, description:'🎉 Cycle exists! Return true', isDone:true),
  ],
);
