def rle_decode(encoded):
  op_str = ''
  num = ''
  for letter in list(encoded):
    if ord(letter) in range(48, 58):
      num += letter
    else:
      op_str += int(num) * letter
      num = ''
  return op_str
