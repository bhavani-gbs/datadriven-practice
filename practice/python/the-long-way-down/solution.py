def final_position(program):
  a=program.split('\n')
  level=0
  for i in a:
    i=i.strip(' ')
    if i=='':
        continue
    if i[0]=='U':
      level+=int(i.split(' ')[-1])
    elif i[0]=='D':
      level-=int(i.split(' ')[-1])
  return level
