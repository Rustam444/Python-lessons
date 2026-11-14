def harflar(harf:str)->str:
    vowels = ['a', 'e', 'i', 'o', 'u']
    target_code = ord(harf)
    
    nearest_vowel = vowels[0]
    min_distance = abs(target_code - ord(vowels[0]))
    
    for vowel in vowels:
        distance = abs(target_code - ord(vowel))
        
        if distance < min_distance:
            min_distance = distance
            nearest_vowel = vowel
            
    print(nearest_vowel)

x=input("kichik harf kirit:")
while x==x.lower().isalpha():
    x=input("faqat farf kichkina bo'lsin:")
    break
harflar(x)