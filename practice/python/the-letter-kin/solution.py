def group_anagrams(words: list) -> list:
  op_dict = {}
  for w in words:
    op_dict.setdefault(''.join(\
      sorted(w)), []).append(w)
  return [value for value in op_dict.values()]
