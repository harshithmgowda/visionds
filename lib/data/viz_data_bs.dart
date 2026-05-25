import 'viz_data.dart';

// Binary Search: L=left bound, R=right bound, highlighted=mid

const bsBasicViz = VizData(
  title: 'Binary Search', language: 'C',
  codeLines: ['int left=0, right=n-1;','while (left <= right) {','  int mid = left+(right-left)/2;','  if (arr[mid] == target)','    return mid;','  else if (arr[mid] < target)','    left = mid + 1;','  else','    right = mid - 1;','}','return -1;'],
  algoSteps: ['1. Set left=0, right=n-1','2. Calculate mid','3. If found, return mid','4. If mid < target, search right','5. If mid > target, search left'],
  steps: [
    VizStep(array:[1,3,5,7,9,11,13], left:0, right:6, highlighted:{3}, codeLine:2, description:'target=9\nmid=3, arr[3]=7 < 9'),
    VizStep(array:[1,3,5,7,9,11,13], left:4, right:6, highlighted:{5}, codeLine:6, description:'Search right half\nmid=5, arr[5]=11 > 9'),
    VizStep(array:[1,3,5,7,9,11,13], left:4, right:4, highlighted:{4}, codeLine:3, description:'Search left\nmid=4, arr[4]=9 == 9!', isSwap:true),
    VizStep(array:[1,3,5,7,9,11,13], left:4, right:4, highlighted:{4}, codeLine:4, description:'🎉 Found at index 4!', isDone:true),
  ],
);

const searchRotatedViz = VizData(
  title: 'Search in Rotated Sorted Array', language: 'C',
  codeLines: ['int left=0, right=n-1;','while (left <= right) {','  int mid = (left+right)/2;','  if (nums[mid] == target) return mid;','  if (nums[left] <= nums[mid]) {','    if (target>=nums[left] && target<nums[mid])','      right = mid-1;','    else left = mid+1;','  } else {','    if (target>nums[mid] && target<=nums[right])','      left = mid+1;','    else right = mid-1;','  }','}'],
  algoSteps: ['1. Find mid element','2. Determine which half is sorted','3. Check if target in sorted half','4. Narrow search accordingly'],
  steps: [
    VizStep(array:[4,5,6,7,0,1,2], left:0, right:6, highlighted:{3}, codeLine:2, description:'target=0\nmid=3, arr[3]=7, left half sorted'),
    VizStep(array:[4,5,6,7,0,1,2], left:4, right:6, highlighted:{5}, codeLine:7, description:'0 not in [4,7], go right\nmid=5, arr[5]=1, right half sorted'),
    VizStep(array:[4,5,6,7,0,1,2], left:4, right:4, highlighted:{4}, codeLine:11, description:'0 not in (1,2], go left\nmid=4, arr[4]=0 == target!', isSwap:true),
    VizStep(array:[4,5,6,7,0,1,2], left:4, right:4, highlighted:{4}, codeLine:3, description:'🎉 Found at index 4!', isDone:true),
  ],
);

const kokoViz = VizData(
  title: 'Koko Eating Bananas', language: 'C',
  codeLines: ['int left=1, right=max(piles);','while (left < right) {','  int mid = (left+right)/2;','  int hours = 0;','  for each pile:','    hours += ceil(pile/mid);','  if (hours <= h)','    right = mid;','  else','    left = mid + 1;','}','return left;'],
  algoSteps: ['1. Binary search on speed k','2. For each k, calculate hours','3. If hours <= h, try slower','4. Else try faster','5. Return minimum valid k'],
  steps: [
    VizStep(array:[3,6,7,11], left:1, right:11, highlighted:{}, codeLine:2, description:'piles=[3,6,7,11], h=8\nSearch speed in [1,11], mid=6'),
    VizStep(array:[3,6,7,11], left:1, right:6, highlighted:{}, codeLine:5, description:'speed=6: hours=1+1+2+2=6 <= 8\nTry slower, right=6'),
    VizStep(array:[3,6,7,11], left:1, right:6, highlighted:{}, codeLine:2, description:'mid=3, speed=3:\nhours=1+2+3+4=10 > 8'),
    VizStep(array:[3,6,7,11], left:4, right:6, highlighted:{}, codeLine:9, description:'Too slow! left=4\nmid=5, speed=5'),
    VizStep(array:[3,6,7,11], left:4, right:5, highlighted:{}, codeLine:5, description:'speed=5: hours=1+2+2+3=8 <= 8\nright=5, mid=4'),
    VizStep(array:[3,6,7,11], left:4, right:4, highlighted:{}, codeLine:5, description:'speed=4: hours=1+2+2+3=8 <= 8\nleft==right!'),
    VizStep(array:[3,6,7,11], left:4, right:4, highlighted:{}, codeLine:11, description:'🎉 Min speed = 4 bananas/hour', isDone:true),
  ],
);

const firstLastViz = VizData(
  title: 'First and Last Position', language: 'C',
  codeLines: ['// Find first occurrence','int lo=0, hi=n-1, first=-1;','while (lo <= hi) {','  mid = (lo+hi)/2;','  if (nums[mid]==target)','    first=mid, hi=mid-1;','  else if (nums[mid]<target) lo=mid+1;','  else hi=mid-1;','}','// Find last (similar, lo=mid+1)','return [first, last];'],
  algoSteps: ['1. Binary search for first pos','2. When found, keep searching left','3. Binary search for last pos','4. When found, keep searching right'],
  steps: [
    VizStep(array:[5,7,7,8,8,8,10], left:0, right:6, highlighted:{3}, codeLine:3, description:'target=8, find first\nmid=3, arr[3]=8, first=3'),
    VizStep(array:[5,7,7,8,8,8,10], left:0, right:2, highlighted:{1}, codeLine:5, description:'Search left for earlier 8\nmid=1, arr[1]=7 < 8'),
    VizStep(array:[5,7,7,8,8,8,10], left:2, right:2, highlighted:{2}, codeLine:7, description:'lo=2, mid=2, arr[2]=7 < 8\nlo=3 > hi=2, stop. first=3'),
    VizStep(array:[5,7,7,8,8,8,10], left:3, right:6, highlighted:{4}, codeLine:3, description:'Find last: mid=4, arr[4]=8\nlast=4, search right', isSwap:true),
    VizStep(array:[5,7,7,8,8,8,10], left:5, right:6, highlighted:{5}, codeLine:3, description:'mid=5, arr[5]=8, last=5'),
    VizStep(array:[5,7,7,8,8,8,10], left:6, right:6, highlighted:{6}, codeLine:7, description:'mid=6, arr[6]=10 > 8, hi=5\nstop. last=5'),
    VizStep(array:[5,7,7,8,8,8,10], left:3, right:5, highlighted:{3,4,5}, codeLine:10, description:'🎉 First=3, Last=5', isDone:true),
  ],
);
