def wordlar(words:list[str])->list[str]:
   t=[ i for i in words if i[-4:]=="gram"]
   return t

words = ["telegram", "Instagram", "hello", "program", "diagram", "world"]
natija=wordlar(words)
print(natija)