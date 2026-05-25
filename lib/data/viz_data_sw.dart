import 'viz_data.dart';

// Sliding Window: L=window start, R=window end

const maxSumKViz = VizData(
  title: 'Max Sum Subarray of Size K', language: 'C',
  codeLines: ['int maxSum=0, windowSum=0;','for (int i=0; i<n; i++) {','  windowSum += arr[i];','  if (i >= k) {','    windowSum -= arr[i-k];','  }','  if (i >= k-1)','    maxSum = max(maxSum, windowSum);','}','return maxSum;'],
  algoSteps: ['1. Expand window by adding right','2. When window > k, shrink left','3. Track max sum of window','4. Slide until end of array'],
  steps: [
    VizStep(array:[2,1,5,1,3,2], left:0, right:0, highlighted:{0}, codeLine:2, description:'k=3, add arr[0]=2\nwindowSum=2'),
    VizStep(array:[2,1,5,1,3,2], left:0, right:1, highlighted:{0,1}, codeLine:2, description:'add arr[1]=1\nwindowSum=3'),
    VizStep(array:[2,1,5,1,3,2], left:0, right:2, highlighted:{0,1,2}, codeLine:7, description:'Window full! sum=8\nmaxSum=8'),
    VizStep(array:[2,1,5,1,3,2], left:1, right:3, highlighted:{1,2,3}, codeLine:4, description:'Slide: remove arr[0]=2, add arr[3]=1\nsum=7, maxSum=8'),
    VizStep(array:[2,1,5,1,3,2], left:2, right:4, highlighted:{2,3,4}, codeLine:4, description:'Slide: remove arr[1]=1, add arr[4]=3\nsum=9, maxSum=9', isSwap:true),
    VizStep(array:[2,1,5,1,3,2], left:3, right:5, highlighted:{3,4,5}, codeLine:4, description:'Slide: remove arr[2]=5, add arr[5]=2\nsum=6, maxSum=9'),
    VizStep(array:[2,1,5,1,3,2], left:2, right:4, highlighted:{2,3,4}, codeLine:9, description:'🎉 Max sum = 9 (window [5,1,3])', isDone:true),
  ],
);

const smallestSubarrayViz = VizData(
  title: 'Smallest Subarray with Sum >= S', language: 'C',
  codeLines: ['int minLen=INF, windowSum=0;','int left=0;','for (int right=0; right<n; right++) {','  windowSum += arr[right];','  while (windowSum >= s) {','    minLen = min(minLen, right-left+1);','    windowSum -= arr[left];','    left++;','  }','}','return minLen;'],
  algoSteps: ['1. Expand window right','2. While sum >= target, shrink left','3. Track minimum window length','4. Return smallest valid window'],
  steps: [
    VizStep(array:[2,1,5,2,3,2], left:0, right:0, highlighted:{0}, codeLine:3, description:'S=7, add 2, sum=2'),
    VizStep(array:[2,1,5,2,3,2], left:0, right:1, highlighted:{0,1}, codeLine:3, description:'add 1, sum=3'),
    VizStep(array:[2,1,5,2,3,2], left:0, right:2, highlighted:{0,1,2}, codeLine:4, description:'add 5, sum=8 >= 7!\nminLen=3'),
    VizStep(array:[2,1,5,2,3,2], left:1, right:2, highlighted:{1,2}, codeLine:6, description:'Shrink: remove 2, sum=6 < 7\nminLen=3'),
    VizStep(array:[2,1,5,2,3,2], left:1, right:3, highlighted:{1,2,3}, codeLine:4, description:'add 2, sum=8 >= 7!\nminLen=3'),
    VizStep(array:[2,1,5,2,3,2], left:2, right:3, highlighted:{2,3}, codeLine:5, description:'Shrink: remove 1, sum=7 >= 7!\nminLen=2', isSwap:true),
    VizStep(array:[2,1,5,2,3,2], left:3, right:3, highlighted:{3}, codeLine:6, description:'Shrink: remove 5, sum=2 < 7'),
    VizStep(array:[2,1,5,2,3,2], left:2, right:3, highlighted:{2,3}, codeLine:10, description:'🎉 Min length = 2 (window [5,2])', isDone:true),
  ],
);

const noRepeatViz = VizData(
  title: 'Longest Substring Without Repeating', language: 'C',
  codeLines: ['int maxLen=0, left=0;','Map<char,int> seen;','for (int right=0; right<n; right++) {','  if (seen.has(s[right]))','    left = max(left, seen[s[right]]+1);','  seen[s[right]] = right;','  maxLen = max(maxLen, right-left+1);','}','return maxLen;'],
  algoSteps: ['1. Expand window right','2. If char seen, jump left past dup','3. Update last-seen index','4. Track max window length'],
  steps: [
    VizStep(array:[97,98,99,97,98,99,98,98], left:0, right:0, highlighted:{0}, codeLine:5, description:'s="abcabcbb"\na new, window="a", maxLen=1'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:0, right:1, highlighted:{0,1}, codeLine:5, description:'b new, window="ab", maxLen=2'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:0, right:2, highlighted:{0,1,2}, codeLine:5, description:'c new, window="abc", maxLen=3'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:1, right:3, highlighted:{1,2,3}, codeLine:4, description:'a seen at 0! left→1\nwindow="bca", maxLen=3'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:2, right:4, highlighted:{2,3,4}, codeLine:4, description:'b seen at 1! left→2\nwindow="cab", maxLen=3'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:3, right:5, highlighted:{3,4,5}, codeLine:4, description:'c seen at 2! left→3\nwindow="abc", maxLen=3'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:5, right:6, highlighted:{5,6}, codeLine:4, description:'b seen at 4! left→5\nwindow="cb", maxLen=3'),
    VizStep(array:[97,98,99,97,98,99,98,98], left:0, right:2, highlighted:{0,1,2}, codeLine:8, description:'🎉 Max length = 3 ("abc")', isDone:true),
  ],
);

const fruitsViz = VizData(
  title: 'Fruits into Baskets', language: 'C',
  codeLines: ['int maxLen=0, left=0;','Map<int,int> basket;','for (int right=0; right<n; right++) {','  basket[fruits[right]]++;','  while (basket.size > 2) {','    basket[fruits[left]]--;','    if (basket[fruits[left]]==0)','      basket.remove(fruits[left]);','    left++;','  }','  maxLen = max(maxLen, right-left+1);','}'],
  algoSteps: ['1. Add fruit to basket','2. If >2 types, shrink left','3. Remove fruit type when count=0','4. Track max fruits collected'],
  steps: [
    VizStep(array:[1,2,1,2,3], left:0, right:0, highlighted:{0}, codeLine:3, description:'fruits=[1,2,1,2,3]\nBasket: {1:1}, maxLen=1'),
    VizStep(array:[1,2,1,2,3], left:0, right:1, highlighted:{0,1}, codeLine:3, description:'Basket: {1:1, 2:1}, maxLen=2'),
    VizStep(array:[1,2,1,2,3], left:0, right:2, highlighted:{0,1,2}, codeLine:3, description:'Basket: {1:2, 2:1}, maxLen=3'),
    VizStep(array:[1,2,1,2,3], left:0, right:3, highlighted:{0,1,2,3}, codeLine:10, description:'Basket: {1:2, 2:2}, maxLen=4'),
    VizStep(array:[1,2,1,2,3], left:0, right:4, highlighted:{0,1,2,3,4}, codeLine:4, description:'Add 3 → 3 types! Shrink'),
    VizStep(array:[1,2,1,2,3], left:2, right:4, highlighted:{2,3,4}, codeLine:8, description:'Remove 1s, then left→2\nBasket: {2:2, 3:1}'),
    VizStep(array:[1,2,1,2,3], left:0, right:3, highlighted:{0,1,2,3}, codeLine:11, description:'🎉 Max fruits = 4', isDone:true),
  ],
);
