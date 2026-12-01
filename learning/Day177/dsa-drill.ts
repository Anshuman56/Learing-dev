/*643. Maximum Average Subarray I
Solved
Easy
Topics
premium lock icon
Companies
You are given an integer array nums consisting of n elements, and an integer k.

Find a contiguous subarray whose length is equal to k that has the maximum average value and return this value. Any answer with a calculation error less than 10-5 will be accepted.

 

Example 1:

Input: nums = [1,12,-5,-6,50,3], k = 4
Output: 12.75000
Explanation: Maximum average is (12 - 5 - 6 + 50) / 4 = 51 / 4 = 12.75
Example 2:

Input: nums = [5], k = 1
Output: 5.00000*/

function findMaxAverage(nums: number[], k: number): number {
  let result = 0;
  for (let i = 0; i < k; i++) {
    result += nums[i];
  }
  console.log(result);
  let avg = result / k;
  console.log(avg);
  let j = k;
  for (let i = 0; i < nums.length; i++) {
    result -= nums[i];
    result += nums[j];
    let r = result / k;
    if (avg < r) avg = r;
    j++;
  }
  return avg;
}
let nums = [1, 12, -5, -6, 50, 3],
  k = 4;
console.log(findMaxAverage(nums, k));
