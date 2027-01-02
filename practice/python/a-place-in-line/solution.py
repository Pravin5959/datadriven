def binary_search(nums, target):
  idx, i, j = -1, 0, len(nums)-1 
  while(i <= j):
    mid = i + (j - i)//2
    if nums[mid] > target:
      j = mid - 1
    elif nums[mid] < target:
      i = mid + 1
    else:
      idx = mid
      break
  return idx
