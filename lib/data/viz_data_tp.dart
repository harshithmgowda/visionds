import 'viz_data.dart';

const removeDuplicatesViz = VizData(
  title: 'Remove Duplicates', language: 'C',
  codeLines: ['int i = 1, j = 1;','while (j < n) {','  if (nums[j] != nums[j-1]) {','    nums[i] = nums[j];','    i++;','  }','  j++;','}','return i;'],
  algoSteps: ['1. i=1 (write pos), j=1 (scan pos)','2. If nums[j] != nums[j-1], copy to i','3. Advance i','4. Always advance j','5. Return i as new length'],
  steps: [
    VizStep(array:[1,1,2,2,3], left:1, right:1, highlighted:{0}, codeLine:0, description:'Init: i=1(write), j=1(scan)'),
    VizStep(array:[1,1,2,2,3], left:1, right:1, highlighted:{1}, codeLine:1, description:'nums[1]=1 == nums[0]=1 → skip'),
    VizStep(array:[1,1,2,2,3], left:1, right:2, highlighted:{2}, codeLine:6, description:'j++ → j=2'),
    VizStep(array:[1,1,2,2,3], left:1, right:2, highlighted:{1,2}, codeLine:2, description:'nums[2]=2 != nums[1]=1 → copy!'),
    VizStep(array:[1,2,2,2,3], left:2, right:2, highlighted:{1}, codeLine:4, description:'nums[1]=2, i++ → i=2', isSwap:true),
    VizStep(array:[1,2,2,2,3], left:2, right:3, highlighted:{3}, codeLine:6, description:'j++ → j=3, nums[3]=2 == nums[2]=2 → skip'),
    VizStep(array:[1,2,2,2,3], left:2, right:4, highlighted:{4}, codeLine:2, description:'j=4, nums[4]=3 != nums[3]=2 → copy!'),
    VizStep(array:[1,2,3,2,3], left:3, right:4, highlighted:{2}, codeLine:4, description:'nums[2]=3, i++ → i=3', isSwap:true),
    VizStep(array:[1,2,3,2,3], left:3, right:4, highlighted:{}, codeLine:8, description:'🎉 Return 3 — unique: [1,2,3]', isDone:true),
  ],
);

const squaresSortedViz = VizData(
  title: 'Squares of Sorted Array', language: 'C',
  codeLines: ['int L=0, R=n-1, k=n-1;','int res[n];','while (L <= R) {','  if (abs(a[L]) > abs(a[R])) {','    res[k--] = a[L]*a[L];','    L++;','  } else {','    res[k--] = a[R]*a[R];','    R--;','  }','}'],
  algoSteps: ['1. L=0, R=end, fill result from back','2. Compare |a[L]| vs |a[R]|','3. Larger square goes to res[k--]','4. Move the pointer used','5. Result is sorted squares'],
  steps: [
    VizStep(array:[-4,-1,0,3,10], left:0, right:4, highlighted:{}, codeLine:0, description:'Init: L=0(val=-4), R=4(val=10), k=4'),
    VizStep(array:[-4,-1,0,3,10], left:0, right:4, highlighted:{0,4}, codeLine:3, description:'|−4|=4 vs |10|=10 → R wins'),
    VizStep(array:[-4,-1,0,3,10], left:0, right:3, highlighted:{4}, codeLine:8, description:'res[4]=100, R-- → R=3'),
    VizStep(array:[-4,-1,0,3,10], left:0, right:3, highlighted:{0,3}, codeLine:3, description:'|−4|=4 vs |3|=3 → L wins'),
    VizStep(array:[-4,-1,0,3,10], left:1, right:3, highlighted:{0}, codeLine:5, description:'res[3]=16, L++ → L=1'),
    VizStep(array:[-4,-1,0,3,10], left:1, right:3, highlighted:{1,3}, codeLine:3, description:'|−1|=1 vs |3|=3 → R wins'),
    VizStep(array:[-4,-1,0,3,10], left:1, right:2, highlighted:{3}, codeLine:8, description:'res[2]=9, R-- → R=2'),
    VizStep(array:[-4,-1,0,3,10], left:1, right:2, highlighted:{1,2}, codeLine:3, description:'|−1|=1 vs |0|=0 → L wins'),
    VizStep(array:[-4,-1,0,3,10], left:2, right:2, highlighted:{1}, codeLine:5, description:'res[1]=1, L++ → L=2'),
    VizStep(array:[-4,-1,0,3,10], left:2, right:2, highlighted:{2}, codeLine:7, description:'L==R, res[0]=0'),
    VizStep(array:[-4,-1,0,3,10], left:2, right:2, highlighted:{}, codeLine:10, description:'🎉 Result: [0,1,9,16,100]', isDone:true),
  ],
);

const threeSumViz = VizData(
  title: 'Triplet Sum to Zero', language: 'C',
  codeLines: ['sort(nums, n);','for (i=0; i<n-2; i++) {','  if (i>0 && nums[i]==nums[i-1])','    continue;','  int L=i+1, R=n-1;','  while (L < R) {','    int s = nums[i]+nums[L]+nums[R];','    if (s == 0) { add triplet;','      L++; R--; }','    else if (s<0) L++;','    else R--;','  }','}'],
  algoSteps: ['1. Sort the array','2. Fix nums[i], use L & R','3. If sum==0 → found triplet','4. If sum<0 → L++','5. If sum>0 → R--','6. Skip duplicate values of i'],
  steps: [
    VizStep(array:[-3,-1,0,1,2], left:1, right:4, highlighted:{0}, codeLine:1, description:'i=0, nums[0]=-3\nL=1, R=4'),
    VizStep(array:[-3,-1,0,1,2], left:1, right:4, highlighted:{0,1,4}, codeLine:6, description:'sum = -3+(-1)+2 = -2 < 0'),
    VizStep(array:[-3,-1,0,1,2], left:2, right:4, highlighted:{0,2,4}, codeLine:9, description:'L++ → L=2\nsum = -3+0+2 = -1 < 0'),
    VizStep(array:[-3,-1,0,1,2], left:3, right:4, highlighted:{0,3,4}, codeLine:9, description:'L++ → L=3\nsum = -3+1+2 = 0 ✓'),
    VizStep(array:[-3,-1,0,1,2], left:3, right:4, highlighted:{0,3,4}, codeLine:7, description:'Found [-3,1,2]!', isSwap:true),
    VizStep(array:[-3,-1,0,1,2], left:2, right:3, highlighted:{1}, codeLine:1, description:'i=1, nums[1]=-1\nL=2, R=4'),
    VizStep(array:[-3,-1,0,1,2], left:2, right:4, highlighted:{1,2,4}, codeLine:6, description:'sum = -1+0+2 = 1 > 0'),
    VizStep(array:[-3,-1,0,1,2], left:2, right:3, highlighted:{1,2,3}, codeLine:10, description:'R-- → R=3\nsum = -1+0+1 = 0 ✓'),
    VizStep(array:[-3,-1,0,1,2], left:2, right:3, highlighted:{1,2,3}, codeLine:7, description:'Found [-1,0,1]!', isSwap:true),
    VizStep(array:[-3,-1,0,1,2], left:2, right:3, highlighted:{}, codeLine:12, description:'🎉 Triplets: [-3,1,2], [-1,0,1]', isDone:true),
  ],
);

const threeSumClosestViz = VizData(
  title: 'Triplet Sum Closest', language: 'C',
  codeLines: ['sort(nums, n);','int closest = nums[0]+nums[1]+nums[2];','for (i=0; i<n-2; i++) {','  int L=i+1, R=n-1;','  while (L < R) {','    int s = nums[i]+nums[L]+nums[R];','    if (abs(s-t) < abs(closest-t))','      closest = s;','    if (s < t) L++;','    else if (s > t) R--;','    else return s;','  }','}'],
  algoSteps: ['1. Sort array, init closest','2. Fix i, two-pointer L & R','3. Track closest sum to target','4. If sum<target → L++','5. If sum>target → R--','6. If sum==target → return'],
  steps: [
    VizStep(array:[-1,2,4,8], left:1, right:3, highlighted:{0}, codeLine:2, description:'Target=5, i=0 val=-1\nclosest = -1+2+4 = 5'),
    VizStep(array:[-1,2,4,8], left:1, right:3, highlighted:{0,1,3}, codeLine:5, description:'sum = -1+2+8 = 9, |9-5|=4'),
    VizStep(array:[-1,2,4,8], left:1, right:2, highlighted:{0,1,2}, codeLine:9, description:'R-- → R=2\nsum = -1+2+4 = 5'),
    VizStep(array:[-1,2,4,8], left:1, right:2, highlighted:{0,1,2}, codeLine:6, description:'|5-5|=0 < |5-5|=0 → exact!'),
    VizStep(array:[-1,2,4,8], left:1, right:2, highlighted:{0,1,2}, codeLine:10, description:'🎉 sum==target → return 5', isDone:true),
  ],
);

const dutchFlagViz = VizData(
  title: 'Dutch National Flag', language: 'C',
  codeLines: ['int lo=0, mid=0, hi=n-1;','while (mid <= hi) {','  if (a[mid]==0) {','    swap(a[lo], a[mid]);','    lo++; mid++;','  } else if (a[mid]==1) {','    mid++;','  } else {','    swap(a[mid], a[hi]);','    hi--;','  }','}'],
  algoSteps: ['1. lo=0, mid=0, hi=end','2. a[mid]==0 → swap lo↔mid, lo++, mid++','3. a[mid]==1 → mid++','4. a[mid]==2 → swap mid↔hi, hi--','5. Continue until mid > hi'],
  steps: [
    VizStep(array:[2,0,1,2,0,1], left:0, right:5, highlighted:{0}, codeLine:0, description:'Init: lo=0, mid=0, hi=5\na[mid]=2'),
    VizStep(array:[2,0,1,2,0,1], left:0, right:5, highlighted:{0,5}, codeLine:7, description:'a[mid]=2 → swap a[0]↔a[5]'),
    VizStep(array:[1,0,1,2,0,2], left:0, right:4, highlighted:{0}, codeLine:9, description:'hi-- → hi=4\na[mid]=1 now', isSwap:true),
    VizStep(array:[1,0,1,2,0,2], left:0, right:4, highlighted:{0}, codeLine:5, description:'a[mid]=1 → mid++'),
    VizStep(array:[1,0,1,2,0,2], left:0, right:4, highlighted:{1}, codeLine:6, description:'mid=1, a[mid]=0 → swap lo↔mid'),
    VizStep(array:[0,1,1,2,0,2], left:1, right:4, highlighted:{0,1}, codeLine:4, description:'lo++, mid++ → lo=1, mid=2', isSwap:true),
    VizStep(array:[0,1,1,2,0,2], left:1, right:4, highlighted:{2}, codeLine:5, description:'a[mid]=1 → mid++'),
    VizStep(array:[0,1,1,2,0,2], left:1, right:4, highlighted:{3}, codeLine:6, description:'mid=3, a[mid]=2 → swap mid↔hi'),
    VizStep(array:[0,1,1,0,2,2], left:1, right:3, highlighted:{3,4}, codeLine:9, description:'hi-- → hi=3, a[mid]=0 now', isSwap:true),
    VizStep(array:[0,1,1,0,2,2], left:1, right:3, highlighted:{3}, codeLine:2, description:'a[mid]=0 → swap lo↔mid'),
    VizStep(array:[0,0,1,1,2,2], left:2, right:3, highlighted:{1,3}, codeLine:4, description:'lo++, mid++ → lo=2, mid=4', isSwap:true),
    VizStep(array:[0,0,1,1,2,2], left:2, right:3, highlighted:{}, codeLine:1, description:'mid(4) > hi(3) → exit'),
    VizStep(array:[0,0,1,1,2,2], left:2, right:3, highlighted:{}, codeLine:11, description:'🎉 Sorted: [0,0,1,1,2,2]', isDone:true),
  ],
);

const tripletsSmallViz = VizData(
  title: 'Triplets Smaller Sum', language: 'C',
  codeLines: ['sort(nums, n);','int count = 0;','for (i=0; i<n-2; i++) {','  int L=i+1, R=n-1;','  while (L < R) {','    int s = nums[i]+nums[L]+nums[R];','    if (s < target) {','      count += R - L;','      L++;','    } else R--;','  }','}'],
  algoSteps: ['1. Sort array','2. Fix i, two-pointer L & R','3. If sum<target → all (R-L) pairs work','4. Move L right','5. If sum≥target → R--'],
  steps: [
    VizStep(array:[-1,0,2,3], left:1, right:3, highlighted:{0}, codeLine:2, description:'Target=3, i=0 val=-1\nL=1, R=3'),
    VizStep(array:[-1,0,2,3], left:1, right:3, highlighted:{0,1,3}, codeLine:5, description:'sum = -1+0+3 = 2 < 3'),
    VizStep(array:[-1,0,2,3], left:1, right:3, highlighted:{0,1,3}, codeLine:7, description:'count += R-L = 2 (pairs [0,3],[0,2])'),
    VizStep(array:[-1,0,2,3], left:2, right:3, highlighted:{0,2,3}, codeLine:8, description:'L++ → L=2\nsum = -1+2+3 = 4 ≥ 3'),
    VizStep(array:[-1,0,2,3], left:2, right:2, highlighted:{0}, codeLine:9, description:'R-- → R=2, L≥R exit'),
    VizStep(array:[-1,0,2,3], left:2, right:3, highlighted:{1}, codeLine:2, description:'i=1 val=0, L=2, R=3\nsum=0+2+3=5 ≥ 3 → R--'),
    VizStep(array:[-1,0,2,3], left:2, right:3, highlighted:{}, codeLine:11, description:'🎉 count=2 triplets', isDone:true),
  ],
);

const subarrayProductViz = VizData(
  title: 'Subarrays Product < K', language: 'C',
  codeLines: ['int L=0, prod=1, count=0;','for (R=0; R<n; R++) {','  prod *= nums[R];','  while (prod >= k && L<=R) {','    prod /= nums[L];','    L++;','  }','  count += R - L + 1;','}'],
  algoSteps: ['1. Sliding window: L=0, prod=1','2. Expand R, multiply prod','3. Shrink L while prod≥k','4. count += R-L+1 subarrays','5. Each window adds new subarrays'],
  steps: [
    VizStep(array:[10,5,2,6], left:0, right:0, highlighted:{0}, codeLine:0, description:'k=100, L=0, prod=1, count=0'),
    VizStep(array:[10,5,2,6], left:0, right:0, highlighted:{0}, codeLine:2, description:'R=0: prod=10 < 100\ncount += 1 = 1'),
    VizStep(array:[10,5,2,6], left:0, right:1, highlighted:{0,1}, codeLine:2, description:'R=1: prod=50 < 100\ncount += 2 = 3'),
    VizStep(array:[10,5,2,6], left:0, right:2, highlighted:{0,1,2}, codeLine:2, description:'R=2: prod=100 ≥ 100!'),
    VizStep(array:[10,5,2,6], left:1, right:2, highlighted:{1,2}, codeLine:5, description:'prod/=10 → prod=10, L++\ncount += 2 = 5'),
    VizStep(array:[10,5,2,6], left:1, right:3, highlighted:{1,2,3}, codeLine:2, description:'R=3: prod=60 < 100\ncount += 3 = 8'),
    VizStep(array:[10,5,2,6], left:1, right:3, highlighted:{}, codeLine:8, description:'🎉 Total subarrays = 8', isDone:true),
  ],
);

const fourSumViz = VizData(
  title: 'Quadruple Sum', language: 'C',
  codeLines: ['sort(nums, n);','for (i=0; i<n-3; i++) {','  for (j=i+1; j<n-2; j++) {','    int L=j+1, R=n-1;','    while (L < R) {','      long s = nums[i]+nums[j]+nums[L]+nums[R];','      if (s==target) {','        add quad; L++; R--;','      } else if (s<target) L++;','      else R--;','    }','  }','}'],
  algoSteps: ['1. Sort array','2. Fix i and j (two loops)','3. Two-pointer L & R for rest','4. sum==target → found quad','5. sum<target → L++','6. sum>target → R--'],
  steps: [
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{0,1}, codeLine:1, description:'Target=10, i=0(1), j=1(2)\nL=2, R=4'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{0,1,2,4}, codeLine:5, description:'sum=1+2+3+5=11 > 10'),
    VizStep(array:[1,2,3,4,5], left:2, right:3, highlighted:{0,1,2,3}, codeLine:9, description:'R-- → R=3\nsum=1+2+3+4=10 ✓'),
    VizStep(array:[1,2,3,4,5], left:2, right:3, highlighted:{0,1,2,3}, codeLine:6, description:'Found [1,2,3,4]!', isSwap:true),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{0,2}, codeLine:1, description:'j=2(3), L=3, R=4\nsum=1+3+4+5=13 > 10'),
    VizStep(array:[1,2,3,4,5], left:2, right:4, highlighted:{}, codeLine:12, description:'🎉 Found quad: [1,2,3,4]', isDone:true),
  ],
);

const backspaceViz = VizData(
  title: 'Backspace Compare', language: 'C',
  codeLines: ['int i=len(s)-1, j=len(t)-1;','while (i>=0 || j>=0) {','  i = nextValid(s, i);','  j = nextValid(t, j);','  if (i>=0 && j>=0 && s[i]!=t[j])','    return false;','  i--; j--;','}','return true;'],
  algoSteps: ['1. Start from end of both strings','2. Skip chars deleted by #','3. Compare valid chars','4. Mismatch → false','5. Both exhausted → true'],
  steps: [
    VizStep(array:[97,98,35,99], left:3, right:3, highlighted:{}, codeLine:0, description:'s="ab#c" t="ad#c"\ni=3, j=3 (compare from end)'),
    VizStep(array:[97,98,35,99], left:3, right:3, highlighted:{3}, codeLine:2, description:'s[3]=c, t[3]=c → match ✓'),
    VizStep(array:[97,98,35,99], left:2, right:2, highlighted:{2}, codeLine:6, description:'i--,j-- → i=2,j=2\ns[2]=# → skip back'),
    VizStep(array:[97,98,35,99], left:0, right:0, highlighted:{0,1}, codeLine:2, description:'# deletes s[1], i→0\n# deletes t[1], j→0'),
    VizStep(array:[97,98,35,99], left:0, right:0, highlighted:{0}, codeLine:4, description:'s[0]=a, t[0]=a → match ✓'),
    VizStep(array:[97,98,35,99], left:0, right:0, highlighted:{}, codeLine:8, description:'🎉 Both exhausted → true', isDone:true),
  ],
);

const minWindowSortViz = VizData(
  title: 'Min Window Sort', language: 'C',
  codeLines: ['int lo=0, hi=n-1;','while (lo<n-1 && a[lo]<=a[lo+1])','  lo++;','if (lo==n-1) return 0;','while (hi>0 && a[hi]>=a[hi-1])','  hi--;','int mn=INT_MAX, mx=INT_MIN;','for (k=lo;k<=hi;k++)','  mn=min(mn,a[k]),mx=max(mx,a[k]);','while (lo>0 && a[lo-1]>mn) lo--;','while (hi<n-1 && a[hi+1]<mx) hi++;','return hi-lo+1;'],
  algoSteps: ['1. Find first disorder from left','2. Find first disorder from right','3. Find min/max in subarray','4. Expand left while a[lo-1]>min','5. Expand right while a[hi+1]<max','6. Return window size'],
  steps: [
    VizStep(array:[1,3,2,0,5,7], left:0, right:5, highlighted:{}, codeLine:0, description:'Find unsorted window in [1,3,2,0,5,7]'),
    VizStep(array:[1,3,2,0,5,7], left:1, right:5, highlighted:{0,1}, codeLine:1, description:'lo: 1≤3 ✓ → lo=1\n3>2 ✗ → stop at lo=1'),
    VizStep(array:[1,3,2,0,5,7], left:1, right:3, highlighted:{4,5}, codeLine:4, description:'hi: 7≥5 ✓ → 5≥0 ✗\nstop at hi=3'),
    VizStep(array:[1,3,2,0,5,7], left:1, right:3, highlighted:{1,2,3}, codeLine:7, description:'Subarray [3,2,0]: min=0, max=3'),
    VizStep(array:[1,3,2,0,5,7], left:0, right:3, highlighted:{0}, codeLine:9, description:'a[0]=1 > min=0 → expand lo=0'),
    VizStep(array:[1,3,2,0,5,7], left:0, right:3, highlighted:{4}, codeLine:10, description:'a[4]=5 > max=3 → no expand'),
    VizStep(array:[1,3,2,0,5,7], left:0, right:3, highlighted:{0,1,2,3}, codeLine:11, description:'🎉 Window [0..3], size=4', isDone:true),
  ],
);
