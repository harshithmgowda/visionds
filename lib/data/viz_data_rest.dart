import 'viz_data.dart';

// Prefix Sum + Merge Intervals + LL Reversal + Stack + Hash Maps

const subarraySumKViz = VizData(
  title: 'Subarray Sum Equals K', language: 'C',
  codeLines: ['int count=0, prefixSum=0;','Map<int,int> map = {0:1};','for (int i=0; i<n; i++) {','  prefixSum += nums[i];','  if (map.has(prefixSum-k))','    count += map[prefixSum-k];','  map[prefixSum]++;','}','return count;'],
  algoSteps: ['1. Build running prefix sum','2. Check if prefixSum-k exists','3. If yes, subarray found','4. Store prefix sum frequency'],
  steps: [
    VizStep(array:[1,1,1], left:0, right:0, highlighted:{0}, codeLine:3, description:'k=2, prefix=1\nNeed prefix-k=-1, not in map'),
    VizStep(array:[1,1,1], left:0, right:1, highlighted:{0,1}, codeLine:3, description:'prefix=2\nNeed prefix-k=0, in map! count=1', isSwap:true),
    VizStep(array:[1,1,1], left:0, right:2, highlighted:{1,2}, codeLine:3, description:'prefix=3\nNeed prefix-k=1, in map! count=2', isSwap:true),
    VizStep(array:[1,1,1], left:0, right:2, highlighted:{0,1}, codeLine:8, description:'🎉 Count = 2 subarrays sum to 2', isDone:true),
  ],
);

const pivotIndexViz = VizData(
  title: 'Find Pivot Index', language: 'C',
  codeLines: ['int total = sum(nums);','int leftSum = 0;','for (int i=0; i<n; i++) {','  if (leftSum == total-leftSum-nums[i])','    return i;','  leftSum += nums[i];','}','return -1;'],
  algoSteps: ['1. Compute total sum','2. Scan left to right','3. leftSum = rightSum means pivot','4. rightSum = total-leftSum-nums[i]'],
  steps: [
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{}, codeLine:0, description:'total=28, leftSum=0'),
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{0}, codeLine:3, description:'i=0: left=0, right=28-0-1=27\n0≠27'),
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{1}, codeLine:3, description:'i=1: left=1, right=28-1-7=20\n1≠20'),
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{2}, codeLine:3, description:'i=2: left=8, right=28-8-3=17\n8≠17'),
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{3}, codeLine:3, description:'i=3: left=11, right=28-11-6=11\n11==11!', isSwap:true),
    VizStep(array:[1,7,3,6,5,6], left:0, right:5, highlighted:{3}, codeLine:4, description:'🎉 Pivot index = 3', isDone:true),
  ],
);

const mergeIntervalsViz = VizData(
  title: 'Merge Intervals', language: 'C',
  codeLines: ['sort intervals by start;','result = [intervals[0]];','for (int i=1; i<n; i++) {','  last = result.back();','  if (intervals[i].start <= last.end)','    last.end = max(last.end,','      intervals[i].end);','  else','    result.push(intervals[i]);','}','return result;'],
  algoSteps: ['1. Sort by start time','2. Compare current with last merged','3. If overlapping, extend end','4. Otherwise, add new interval'],
  steps: [
    VizStep(array:[1,3,2,6,8,10,15,18], left:0, right:1, highlighted:{0,1}, codeLine:1, description:'Intervals: [1,3],[2,6],[8,10],[15,18]\nresult=[[1,3]]'),
    VizStep(array:[1,6,2,6,8,10,15,18], left:2, right:3, highlighted:{0,1,2,3}, codeLine:5, description:'[2,6] overlaps [1,3]!\nMerge → [1,6]', isSwap:true),
    VizStep(array:[1,6,8,10,15,18,0,0], left:4, right:5, highlighted:{2,3}, codeLine:8, description:'[8,10] no overlap with [1,6]\nAdd [8,10]'),
    VizStep(array:[1,6,8,10,15,18,0,0], left:6, right:7, highlighted:{4,5}, codeLine:8, description:'[15,18] no overlap with [8,10]\nAdd [15,18]'),
    VizStep(array:[1,6,8,10,15,18,0,0], left:0, right:5, highlighted:{0,1,2,3,4,5}, codeLine:10, description:'🎉 Merged: [1,6],[8,10],[15,18]', isDone:true),
  ],
);

const insertIntervalViz = VizData(
  title: 'Insert Interval', language: 'C',
  codeLines: ['// Add intervals before new','while (i<n && intervals[i].end','    < newInterval.start)','  result.push(intervals[i++]);','// Merge overlapping','while (i<n && intervals[i].start','    <= newInterval.end) {','  newInterval.start = min(...);','  newInterval.end = max(...);','  i++;','}','result.push(newInterval);','// Add remaining'],
  algoSteps: ['1. Add all intervals before new','2. Merge overlapping intervals','3. Add merged interval','4. Add remaining intervals'],
  steps: [
    VizStep(array:[1,3,6,9], left:0, right:1, highlighted:{0,1}, codeLine:1, description:'intervals=[[1,3],[6,9]]\nnewInterval=[2,5]'),
    VizStep(array:[1,3,6,9], left:0, right:1, highlighted:{0,1}, codeLine:4, description:'[1,3] overlaps [2,5]!\nMerge → [1,5]', isSwap:true),
    VizStep(array:[1,5,6,9], left:2, right:3, highlighted:{2,3}, codeLine:5, description:'[6,9] start=6 > 5=newEnd\nNo overlap, add [1,5] then [6,9]'),
    VizStep(array:[1,5,6,9], left:0, right:3, highlighted:{0,1,2,3}, codeLine:12, description:'🎉 Result: [1,5],[6,9]', isDone:true),
  ],
);

const reverseLLViz = VizData(
  title: 'Reverse a LinkedList', language: 'C', isLinkedList: true,
  codeLines: ['ListNode *prev=NULL, *cur=head;','while (cur != NULL) {','  ListNode *next = cur->next;','  cur->next = prev;','  prev = cur;','  cur = next;','}','return prev;'],
  algoSteps: ['1. prev=NULL, cur=head','2. Save next pointer','3. Reverse current link','4. Move prev and cur forward','5. When cur=NULL, prev=new head'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:0, right:0, highlighted:{}, codeLine:0, description:'prev=NULL, cur=node0(1)'),
    VizStep(array:[1,2,3,4,5], left:0, right:1, highlighted:{0}, codeLine:3, description:'Reverse: 1→NULL\nprev=1, cur=2', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:1, right:2, highlighted:{1}, codeLine:3, description:'Reverse: 2→1\nprev=2, cur=3', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:2, right:3, highlighted:{2}, codeLine:3, description:'Reverse: 3→2\nprev=3, cur=4', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:3, right:4, highlighted:{3}, codeLine:3, description:'Reverse: 4→3\nprev=4, cur=5', isSwap:true),
    VizStep(array:[5,4,3,2,1], left:4, right:4, highlighted:{4}, codeLine:3, description:'Reverse: 5→4\nprev=5, cur=NULL', isSwap:true),
    VizStep(array:[5,4,3,2,1], left:0, right:4, highlighted:{}, codeLine:7, description:'🎉 Reversed: 5→4→3→2→1', isDone:true),
  ],
);

const reverseSublistViz = VizData(
  title: 'Reverse a Sub-list', language: 'C', isLinkedList: true,
  codeLines: ['// Skip to position p-1','cur = head; for(i=0;i<p-1;i++)','  cur = cur->next;','// Reverse q-p+1 nodes','ListNode *prev=NULL, *start=cur;','for (int i=0; i<q-p+1; i++) {','  next=cur->next;','  cur->next=prev; prev=cur;','  cur=next;','}','// Reconnect','beforeP->next=prev;','start->next=cur;'],
  algoSteps: ['1. Navigate to position p','2. Save node before p','3. Reverse nodes from p to q','4. Reconnect boundaries'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:1, right:3, highlighted:{}, codeLine:0, description:'Reverse from p=2 to q=4\nNavigate to position 2'),
    VizStep(array:[1,2,3,4,5], left:1, right:1, highlighted:{1}, codeLine:5, description:'Start reversing at node1(2)'),
    VizStep(array:[1,2,3,4,5], left:2, right:2, highlighted:{1,2}, codeLine:7, description:'Reverse: 3→2', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:3, right:3, highlighted:{1,2,3}, codeLine:7, description:'Reverse: 4→3→2', isSwap:true),
    VizStep(array:[1,4,3,2,5], left:1, right:3, highlighted:{1,2,3}, codeLine:11, description:'Reconnect: 1→4, 2→5', isSwap:true),
    VizStep(array:[1,4,3,2,5], left:0, right:4, highlighted:{}, codeLine:12, description:'🎉 Result: 1→4→3→2→5', isDone:true),
  ],
);

const balancedParensViz = VizData(
  title: 'Balanced Parentheses', language: 'C',
  codeLines: ['Stack<char> stack;','for (char c : s) {','  if (c is opening)','    stack.push(c);','  else {','    if (stack.empty()) return false;','    if (!matches(stack.top(), c))','      return false;','    stack.pop();','  }','}','return stack.empty();'],
  algoSteps: ['1. Push opening brackets','2. For closing, check top of stack','3. If matches, pop','4. If not, invalid','5. Stack empty at end = valid'],
  steps: [
    VizStep(array:[40,91,123,125,93,41], left:0, right:0, highlighted:{0}, codeLine:3, description:'s="()[{}]"\nPush ( → stack: [(]'),
    VizStep(array:[40,91,123,125,93,41], left:0, right:1, highlighted:{1}, codeLine:3, description:'Push [ → stack: [(, []'),
    VizStep(array:[40,91,123,125,93,41], left:0, right:2, highlighted:{2}, codeLine:3, description:'Push { → stack: [(, [, {]'),
    VizStep(array:[40,91,123,125,93,41], left:0, right:3, highlighted:{3}, codeLine:8, description:'} matches { → pop!\nstack: [(, []', isSwap:true),
    VizStep(array:[40,91,123,125,93,41], left:0, right:4, highlighted:{4}, codeLine:8, description:'] matches [ → pop!\nstack: [(]', isSwap:true),
    VizStep(array:[40,91,123,125,93,41], left:0, right:5, highlighted:{5}, codeLine:8, description:') matches ( → pop!\nstack: []', isSwap:true),
    VizStep(array:[40,91,123,125,93,41], left:0, right:5, highlighted:{}, codeLine:11, description:'🎉 Stack empty → Valid!', isDone:true),
  ],
);

const nextGreaterViz = VizData(
  title: 'Next Greater Element', language: 'C',
  codeLines: ['int result[n];','Stack<int> stack;','for (int i=n-1; i>=0; i--) {','  while (!stack.empty() &&','      stack.top() <= nums[i])','    stack.pop();','  result[i] = stack.empty()','    ? -1 : stack.top();','  stack.push(nums[i]);','}'],
  algoSteps: ['1. Traverse right to left','2. Pop smaller elements','3. Stack top = next greater','4. Push current element','5. Empty stack means no greater'],
  steps: [
    VizStep(array:[4,1,2,1,5], left:4, right:4, highlighted:{4}, codeLine:8, description:'i=4: stack empty\nresult[4]=-1, push 5'),
    VizStep(array:[4,1,2,1,5], left:3, right:3, highlighted:{3}, codeLine:6, description:'i=3: top=5 > 1\nresult[3]=5, push 1'),
    VizStep(array:[4,1,2,1,5], left:2, right:2, highlighted:{2}, codeLine:5, description:'i=2: pop 1 (1<=2), top=5\nresult[2]=5, push 2', isSwap:true),
    VizStep(array:[4,1,2,1,5], left:1, right:1, highlighted:{1}, codeLine:6, description:'i=1: top=2 > 1\nresult[1]=2, push 1'),
    VizStep(array:[4,1,2,1,5], left:0, right:0, highlighted:{0}, codeLine:5, description:'i=0: pop 1,2 (<=4), top=5\nresult[0]=5, push 4', isSwap:true),
    VizStep(array:[5,2,5,5,-1], left:0, right:4, highlighted:{}, codeLine:9, description:'🎉 Result: [5,2,5,5,-1]', isDone:true),
  ],
);

const firstNonRepeatViz = VizData(
  title: 'First Non-repeating Character', language: 'C',
  codeLines: ['Map<char,int> freq;','for (char c : s)','  freq[c]++;','for (int i=0; i<n; i++)','  if (freq[s[i]] == 1)','    return i;','return -1;'],
  algoSteps: ['1. Count frequency of each char','2. Scan left to right','3. First char with freq=1 wins','4. Return -1 if all repeat'],
  steps: [
    VizStep(array:[108,101,101,116,99,111,100,101], left:0, right:7, highlighted:{}, codeLine:1, description:'s="leetcode"\nCount: l=1,e=3,t=1,c=1,o=1,d=1'),
    VizStep(array:[108,101,101,116,99,111,100,101], left:0, right:0, highlighted:{0}, codeLine:4, description:'i=0: s[0]=l, freq=1 → found!'),
    VizStep(array:[108,101,101,116,99,111,100,101], left:0, right:0, highlighted:{0}, codeLine:5, description:'🎉 First non-repeating = "l" at 0', isDone:true),
  ],
);

const kthLargestViz = VizData(
  title: 'Kth Largest Element', language: 'C',
  codeLines: ['// Min-heap of size k','MinHeap heap;','for (int num : nums) {','  heap.push(num);','  if (heap.size() > k)','    heap.pop();','}','return heap.top();'],
  algoSteps: ['1. Maintain min-heap of size k','2. Add each element','3. If heap > k, remove smallest','4. Top of heap = kth largest'],
  steps: [
    VizStep(array:[3,2,1,5,6,4], left:0, right:0, highlighted:{0}, codeLine:3, description:'k=2, push 3\nheap: [3]'),
    VizStep(array:[3,2,1,5,6,4], left:0, right:1, highlighted:{1}, codeLine:3, description:'push 2, heap: [2,3]\nsize=k=2'),
    VizStep(array:[3,2,1,5,6,4], left:0, right:2, highlighted:{2}, codeLine:5, description:'push 1, heap: [1,2,3]\nsize>k, pop 1 → [2,3]', isSwap:true),
    VizStep(array:[3,2,1,5,6,4], left:0, right:3, highlighted:{3}, codeLine:5, description:'push 5, heap: [2,3,5]\npop 2 → [3,5]', isSwap:true),
    VizStep(array:[3,2,1,5,6,4], left:0, right:4, highlighted:{4}, codeLine:5, description:'push 6, heap: [3,5,6]\npop 3 → [5,6]', isSwap:true),
    VizStep(array:[3,2,1,5,6,4], left:0, right:5, highlighted:{5}, codeLine:5, description:'push 4, heap: [4,5,6]\npop 4 → [5,6]'),
    VizStep(array:[3,2,1,5,6,4], left:0, right:5, highlighted:{3,4}, codeLine:7, description:'🎉 Kth(2) largest = 5', isDone:true),
  ],
);

const fibonacciViz = VizData(
  title: 'Fibonacci', language: 'C',
  codeLines: ['if (n <= 1) return n;','int a=0, b=1;','for (int i=2; i<=n; i++) {','  int temp = a + b;','  a = b;','  b = temp;','}','return b;'],
  algoSteps: ['1. Base: fib(0)=0, fib(1)=1','2. Iterative: a=prev, b=curr','3. temp = a + b','4. Shift: a=b, b=temp'],
  steps: [
    VizStep(array:[0,1,0,0,0,0], left:0, right:1, highlighted:{0,1}, codeLine:1, description:'n=5, a=0, b=1'),
    VizStep(array:[0,1,1,0,0,0], left:1, right:2, highlighted:{2}, codeLine:3, description:'i=2: temp=0+1=1\na=1, b=1', isSwap:true),
    VizStep(array:[0,1,1,2,0,0], left:2, right:3, highlighted:{3}, codeLine:3, description:'i=3: temp=1+1=2\na=1, b=2', isSwap:true),
    VizStep(array:[0,1,1,2,3,0], left:3, right:4, highlighted:{4}, codeLine:3, description:'i=4: temp=1+2=3\na=2, b=3', isSwap:true),
    VizStep(array:[0,1,1,2,3,5], left:4, right:5, highlighted:{5}, codeLine:3, description:'i=5: temp=2+3=5\na=3, b=5', isSwap:true),
    VizStep(array:[0,1,1,2,3,5], left:4, right:5, highlighted:{5}, codeLine:7, description:'🎉 fib(5) = 5', isDone:true),
  ],
);

const levelOrderViz = VizData(
  title: 'Level Order Traversal', language: 'C',
  codeLines: ['Queue<Node> q;','q.push(root);','while (!q.empty()) {','  int size = q.size();','  List<int> level;','  for (int i=0; i<size; i++) {','    node = q.pop();','    level.add(node.val);','    if (node.left) q.push(node.left);','    if (node.right) q.push(node.right);','  }','  result.add(level);','}'],
  algoSteps: ['1. Start with root in queue','2. Process all nodes at level','3. Add children to queue','4. Collect level results'],
  steps: [
    VizStep(array:[3,9,20,0,0,15,7], left:0, right:0, highlighted:{0}, codeLine:1, description:'Tree: [3,9,20,_,_,15,7]\nQueue: [3]'),
    VizStep(array:[3,9,20,0,0,15,7], left:0, right:0, highlighted:{0}, codeLine:7, description:'Level 0: pop 3\nAdd children 9,20 to queue', isSwap:true),
    VizStep(array:[3,9,20,0,0,15,7], left:1, right:2, highlighted:{1,2}, codeLine:7, description:'Level 1: pop 9, pop 20\nAdd 15,17 to queue', isSwap:true),
    VizStep(array:[3,9,20,0,0,15,7], left:5, right:6, highlighted:{5,6}, codeLine:7, description:'Level 2: pop 15, pop 7\nNo children', isSwap:true),
    VizStep(array:[3,9,20,0,0,15,7], left:0, right:6, highlighted:{}, codeLine:12, description:'🎉 [[3],[9,20],[15,7]]', isDone:true),
  ],
);

const numIslandsViz = VizData(
  title: 'Number of Islands', language: 'C',
  codeLines: ['int count = 0;','for (int i=0; i<rows; i++)','  for (int j=0; j<cols; j++)','    if (grid[i][j] == 1) {','      count++;','      dfs(grid, i, j);','    }','void dfs(grid, i, j) {','  if (out of bounds || grid==0) return;','  grid[i][j] = 0;','  dfs all 4 directions;','}'],
  algoSteps: ['1. Scan grid for land (1)','2. When found, increment count','3. DFS to mark entire island','4. Set visited cells to 0','5. Continue scanning'],
  steps: [
    VizStep(array:[1,1,0,0,1], left:0, right:0, highlighted:{0}, codeLine:3, description:'Grid row: [1,1,0,0,1]\nFound 1 at [0]! count=1'),
    VizStep(array:[0,0,0,0,1], left:0, right:1, highlighted:{0,1}, codeLine:9, description:'DFS: mark [0]=0, [1]=0\nIsland 1 fully explored', isSwap:true),
    VizStep(array:[0,0,0,0,1], left:2, right:3, highlighted:{2,3}, codeLine:2, description:'[2]=0, [3]=0 → skip (water)'),
    VizStep(array:[0,0,0,0,1], left:4, right:4, highlighted:{4}, codeLine:3, description:'Found 1 at [4]! count=2'),
    VizStep(array:[0,0,0,0,0], left:4, right:4, highlighted:{4}, codeLine:9, description:'DFS: mark [4]=0\nIsland 2 explored', isSwap:true),
    VizStep(array:[0,0,0,0,0], left:0, right:4, highlighted:{}, codeLine:6, description:'🎉 Number of islands = 2', isDone:true),
  ],
);

const graphDfsViz = VizData(
  title: 'Graph DFS', language: 'C',
  codeLines: ['void dfs(int node, bool visited[]) {','  visited[node] = true;','  print(node);','  for (int neighbor : adj[node])','    if (!visited[neighbor])','      dfs(neighbor, visited);','}'],
  algoSteps: ['1. Mark current node visited','2. Process current node','3. Visit unvisited neighbors','4. Recurse depth-first','5. Backtrack when stuck'],
  steps: [
    VizStep(array:[0,1,2,3,4], left:0, right:0, highlighted:{0}, codeLine:1, description:'Start DFS at node 0\nVisit 0, neighbors: [1,2]'),
    VizStep(array:[0,1,2,3,4], left:0, right:1, highlighted:{0,1}, codeLine:5, description:'Go deep → visit 1\nneighbors of 1: [0,3]'),
    VizStep(array:[0,1,2,3,4], left:1, right:3, highlighted:{0,1,3}, codeLine:5, description:'Go deep → visit 3\nneighbors of 3: [1,4]'),
    VizStep(array:[0,1,2,3,4], left:3, right:4, highlighted:{0,1,3,4}, codeLine:5, description:'Go deep → visit 4\nNo unvisited neighbors'),
    VizStep(array:[0,1,2,3,4], left:0, right:2, highlighted:{0,1,2,3,4}, codeLine:5, description:'Backtrack to 0 → visit 2\nAll neighbors visited', isSwap:true),
    VizStep(array:[0,1,2,3,4], left:0, right:4, highlighted:{0,1,2,3,4}, codeLine:2, description:'🎉 DFS order: 0→1→3→4→2', isDone:true),
  ],
);
