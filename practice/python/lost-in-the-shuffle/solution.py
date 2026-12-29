from collections import Counter
def check_string_permutation(s1: str, s2: str) -> bool:
  return True if Counter(list(s1)) == Counter(list(s2)) else False
