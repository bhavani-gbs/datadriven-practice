def remove_consecutive_dupes(items):
  if not items or len(items)==1:
    return items
  result=[items[0]]
  for i in range(1,len(items)):
    if items[i-1]!=items[i]:
      result.append(items[i])
  return result
