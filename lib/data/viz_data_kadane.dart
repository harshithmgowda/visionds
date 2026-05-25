import 'viz_data.dart';

// Kadane's: L=subarray start, R=subarray end

const maxSubarrayViz = VizData(
  title: 'Maximum Subarray Sum', language: 'C',
  codeLines: ['int maxSum=arr[0], curSum=arr[0];','for (int i=1; i<n; i++) {','  curSum = max(arr[i], curSum+arr[i]);','  maxSum = max(maxSum, curSum);','}','return maxSum;'],
  algoSteps: ['1. Start with first element','2. Extend or restart subarray','3. Track global max sum','4. curSum<0 means restart'],
  steps: [
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:0, right:0, highlighted:{0}, codeLine:0, description:'curSum=-2, maxSum=-2'),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:1, right:1, highlighted:{1}, codeLine:2, description:'max(1, -2+1)=1, restart!\ncurSum=1, maxSum=1'),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:1, right:2, highlighted:{1,2}, codeLine:2, description:'max(-3, 1-3)=-2\ncurSum=-2, maxSum=1'),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:3, right:3, highlighted:{3}, codeLine:2, description:'max(4, -2+4)=4, restart!\ncurSum=4, maxSum=4', isSwap:true),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:3, right:4, highlighted:{3,4}, codeLine:2, description:'max(-1, 4-1)=3\ncurSum=3, maxSum=4'),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:3, right:5, highlighted:{3,4,5}, codeLine:2, description:'max(2, 3+2)=5\ncurSum=5, maxSum=5'),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:3, right:6, highlighted:{3,4,5,6}, codeLine:3, description:'max(1, 5+1)=6\ncurSum=6, maxSum=6', isSwap:true),
    VizStep(array:[-2,1,-3,4,-1,2,1,-5,4], left:3, right:6, highlighted:{3,4,5,6}, codeLine:5, description:'🎉 Max sum = 6 → [4,-1,2,1]', isDone:true),
  ],
);

const maxProductViz = VizData(
  title: 'Maximum Product Subarray', language: 'C',
  codeLines: ['int maxP=nums[0], minP=nums[0];','int result=nums[0];','for (int i=1; i<n; i++) {','  if (nums[i] < 0)','    swap(maxP, minP);','  maxP = max(nums[i], maxP*nums[i]);','  minP = min(nums[i], minP*nums[i]);','  result = max(result, maxP);','}','return result;'],
  algoSteps: ['1. Track both max and min product','2. Negative flips max↔min','3. Extend or restart at each step','4. Min tracks negative products'],
  steps: [
    VizStep(array:[2,3,-2,4], left:0, right:0, highlighted:{0}, codeLine:0, description:'maxP=2, minP=2, result=2'),
    VizStep(array:[2,3,-2,4], left:0, right:1, highlighted:{0,1}, codeLine:5, description:'maxP=max(3,6)=6\nminP=min(3,6)=3, result=6', isSwap:true),
    VizStep(array:[2,3,-2,4], left:0, right:2, highlighted:{2}, codeLine:3, description:'-2 < 0 → swap! maxP=3,minP=6\nmaxP=max(-2,-6)=-2\nminP=min(-2,-12)=-12'),
    VizStep(array:[2,3,-2,4], left:3, right:3, highlighted:{3}, codeLine:5, description:'maxP=max(4,-8)=4\nminP=min(4,-48)=-48, result=6'),
    VizStep(array:[2,3,-2,4], left:0, right:1, highlighted:{0,1}, codeLine:9, description:'🎉 Max product = 6 → [2,3]', isDone:true),
  ],
);

const maxSumCircularViz = VizData(
  title: 'Max Sum Circular Subarray', language: 'C',
  codeLines: ['int totalSum = 0;','int maxSum=arr[0], curMax=0;','int minSum=arr[0], curMin=0;','for (int i=0; i<n; i++) {','  curMax = max(arr[i], curMax+arr[i]);','  maxSum = max(maxSum, curMax);','  curMin = min(arr[i], curMin+arr[i]);','  minSum = min(minSum, curMin);','  totalSum += arr[i];','}','if (maxSum<0) return maxSum;','return max(maxSum, totalSum-minSum);'],
  algoSteps: ['1. Find max subarray (Kadane)','2. Find min subarray (Kadane)','3. Circular max = total - minSum','4. Answer = max(linear, circular)'],
  steps: [
    VizStep(array:[5,-3,5], left:0, right:0, highlighted:{0}, codeLine:4, description:'curMax=5, maxSum=5\ncurMin=5, minSum=5, total=5'),
    VizStep(array:[5,-3,5], left:0, right:1, highlighted:{0,1}, codeLine:4, description:'curMax=max(-3,2)=2, maxSum=5\ncurMin=min(-3,-3)=-3, minSum=-3'),
    VizStep(array:[5,-3,5], left:0, right:2, highlighted:{0,1,2}, codeLine:4, description:'curMax=max(5,7)=7, maxSum=7\ncurMin=min(5,2)=2, total=7'),
    VizStep(array:[5,-3,5], left:0, right:2, highlighted:{0,2}, codeLine:11, description:'Linear max=7\nCircular=total-minSum=7-(-3)=10', isSwap:true),
    VizStep(array:[5,-3,5], left:0, right:2, highlighted:{0,2}, codeLine:11, description:'🎉 Max = 10 (circular: [5,5])', isDone:true),
  ],
);
