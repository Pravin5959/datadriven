def flatten_generator(nested: list) -> list:
  inner_list = []
  next_list = []
  for element in nested:
    if isinstance(element, list) and len(element) > 0:
      next_list = flatten_generator(element)
      inner_list += next_list 
    elif isinstance(element, int):
      inner_list.append(element)
  return inner_list
