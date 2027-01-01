def is_rotation(pattern, other):
  if len(pattern)!=len(other):
    return False
  corp=pattern*2
  return (other in corp)
