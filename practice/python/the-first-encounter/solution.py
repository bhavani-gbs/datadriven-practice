def string_to_number_mapping(s: str) -> dict:
  dic={}
  for i in range(len(s)):
    if s[i] not in dic:
      dic[s[i]]=i
  return dic
