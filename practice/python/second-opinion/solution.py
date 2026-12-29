def compare_tags(tags_a, tags_b):
  res = {}
  tags_a = set(tags_a)
  tags_b = set(tags_b)
  res['both'] = sorted(list(tags_a & tags_b))
  res['only_a'] = sorted(list(tags_a - tags_b))
  res['only_b'] = sorted(list(tags_b - tags_a))
  return res
