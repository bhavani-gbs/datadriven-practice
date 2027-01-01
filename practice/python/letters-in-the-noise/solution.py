def character_occurrence_map(s: str):
  counter={}
  for i in s:
    if i.isalpha()==True:
      counter[i.lower()]=counter.get(i.lower(),0)+1
  result=[]
  for i,j in counter.items():
    result.append([i,j])
  return sorted(result)

  
