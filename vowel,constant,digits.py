def count_elements(input_string):
    vowels = "aeiouAEIOU"
    v, c, d = 0, 0, 0

    for char in input_string:
        if char.isalpha():
            if char in vowels:
                v += 1
            else:
                c += 1
        elif char.isdigit():
            d += 1

    return v, c, d

text = input("Enter a string: ")
v, c, d = count_elements(text)

print(f"Vowels: {v}")
print(f"Consonants: {c}")
print(f"Digits: {d}")