def reverse_each_word(sentence):
  res = ''
  for index, word in enumerate(sentence.split(' ')):
    res += word[::-1] if index == 0 else (' ' + word[::-1])
  return res
