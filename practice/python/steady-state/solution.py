def moving_average(nums, k):
  res_op = []
  i = j = run_sum = 0
  while(j < len(nums)):
    if (j - i + 1) == k:
      run_sum += nums[j]
      res_op.append(round(run_sum/k,2))
      run_sum -= nums[i]
      i, j = i+1, j+1
    else:
      run_sum += nums[j]
      j += 1
  return res_op
