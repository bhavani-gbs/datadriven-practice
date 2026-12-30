def longest_span(adjustments, target):
  max_len = 0
  n = len(adjustments)
  for i in range(n):
    current_sum = 0
    for j in range(i, n):
      current_sum += adjustments[j]
      if current_sum == target:
        max_len = max(max_len, j - i + 1)
  return max_len
