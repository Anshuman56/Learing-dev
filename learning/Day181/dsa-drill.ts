//Runtime 3ms Beats 40.35%

function findMaxAverage(nums: number[], k: number): number {
  let j = k;
  let sum = 0;
  let avg = 0;
  for (let i = 0; i < k; i++) {
    sum += nums[i];
  }

  avg = sum / k;

  for (let i = 0; i < nums.length; i++) {
    sum -= nums[i];

    sum += nums[j];

    if (avg < sum / k) avg = sum / k;
    j++;
  }
  return avg;
}
let nums = [1, 12, -5, -6, 50, 3],
  k = 4;
console.log(findMaxAverage(nums, k));

// Runtime 52ms Beats29.88%
function containsNearbyDuplicate(nums: number[], k: number): boolean {
  let map = new Map();
  for (let i = 0; i < nums.length; i++) {
    if (map.has(nums[i])) {
      let prevIndex = map.get(nums[i]);
      if (i - prevIndex <= k) return true;
      map.set(nums[i], i);
    } else map.set(nums[i], i);
  }
  return false;
}
