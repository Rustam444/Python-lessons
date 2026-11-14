def find_pair_slow(numbers, target):
    n = len(numbers)
    for i in range(n):
        for j in range(i + 1, n):
            if numbers[i] + numbers[j] == target:
                return numbers[i], numbers[j]
    return None
find_pair_slow(1000000,100)