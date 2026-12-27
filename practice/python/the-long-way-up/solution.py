def sort_ascending(nums):
  if (not nums) or (len(nums) == 1):
    return nums
  l = 0
  r = l + 1
  n = len(nums)
  while l < n:
    if r >= n:
      l += 1
      r = l + 1
    if l == n - 1:
      break
    if nums[l] > nums[r]:
      nums[l], nums[r] = nums[r], nums[l]
    r += 1

  return nums
