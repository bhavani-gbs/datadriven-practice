def summarize_numbers(nums):
  mean=None
  median=None
  mode=[]
  result={'mean':mean,'median':median,"modes":sorted(mode)}
  if not nums:
    return result
  elif len(nums)==1:
    result['mean']=nums[0]
    result['median']=nums[0]
    result['modes']=[nums[0]]
    return result
  n=len(nums)
  mean = sum(nums) / n
  sor = sorted(nums)
  
  if n % 2 != 0:
    median = sor[n//2]
  else:
    median = (sor[(n//2)-1]+(sor[(n//2)]))/2
  mode = []
  m = {}
  for i in nums:
    m[i] = m.get(i, 0) + 1
  max_r = max(m.values())
  for i,j in m.items():
    if j == max_r:
      mode.append(i)
  result={'mean':mean,'median':median,"modes":sorted(mode)}    
  return result
