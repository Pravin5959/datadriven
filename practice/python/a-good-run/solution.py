def max_avg_subarray(nums, k):
  max_sum = float('-inf')
  moving_sum = 0
  i = j = 0
  while(j < len(nums)):
    if (j - i + 1) == k:
      moving_sum = moving_sum + nums[j]
      max_sum = max(max_sum , moving_sum)
      moving_sum = moving_sum - nums[i]
      i, j = i+1, j+1
    else:
      moving_sum += nums[j]
      j += 1
  return None if max_sum  == float('-inf') else max_sum/k
