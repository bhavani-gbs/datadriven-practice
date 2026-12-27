def sort_dates(dates: list[str]) -> list[str]:
  
  for i in range(len(dates)):
    for j in range(i+1,len(dates)):
      if dates[i]>dates[j]:
        dates[i],dates[j]=dates[j],dates[i]
  return dates
