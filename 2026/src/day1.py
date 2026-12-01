import math
from collections import Counter

input: list[int] = []

with open("../input/1a.txt", encoding="utf-8") as file:
    for line in file:
        if line != "": input.append(int(line))

def part_1():
    most_common: list[int] = []
    freq = Counter(input)
    input.sort(key=lambda x: -freq[x])

    for item in input:
        if item not in most_common and len(most_common) < 3: most_common.append(item)
    print(math.prod(most_common))

def part_2():
    least_common: list[int] = []
    freq = Counter(input)
    input.sort(key=lambda x: freq[x])

    for item in input:
        if item not in least_common and len(least_common) < 3: least_common.append(item)
    print(math.prod(least_common))

part_1()
part_2()
