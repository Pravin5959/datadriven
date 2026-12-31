def squares_with_digit(digit, count):
  op_res = []
  num = 1
  while(count != 0):
    if str(digit) in str(num*num):
      op_res.append(num*num)
      count -= 1
    num += 1
  return op_res
