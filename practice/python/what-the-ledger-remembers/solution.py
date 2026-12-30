def longest_span(adjustments, target):
  l = []
  if not adjustments:
    return 0
  for i in range(len(adjustments)):
    j = i + 1
    while j <= len(adjustments):
      t = sum(adjustments[i:j])
      if t == target:
        l.append(len(adjustments[i:j]))
      j += 1
  return max(l) if l else 0
