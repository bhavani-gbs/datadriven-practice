def count_under_limit(amounts, limit):
  amounts= sorted(amounts)
  t=0
  i=0
  while t<=limit and i<len(amounts):
    t+=amounts[i]
    if t>=limit:
      return i
    i+=1
  return i
