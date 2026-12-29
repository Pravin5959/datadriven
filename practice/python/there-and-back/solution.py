def the_mirror_test(s: str):
  res = ''
  for letter in list(s):
    if ord(letter) in range(48, 58)\
       or ord(letter) in range(65, 91)\
       or ord(letter) in range(97, 123):
         res += letter.lower()
  return res == res[::-1]
