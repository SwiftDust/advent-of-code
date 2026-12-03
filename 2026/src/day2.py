from collections import Counter

from utils import find_distance

input: str
coordinates = "roygbv"
current_position: str = "r"

with open("../input/2.txt", encoding="utf-8") as file:
    input = " ".join(file.read().split())

def part_1():
    print(find_distance(input, current_position, coordinates))

def part_2():
    freq_dict = dict(Counter(input))
    modified_input: str = "r" * freq_dict["r"]
    freq_dict["r"] = 0
    for coordinate in reversed(coordinates):
        if coordinate not in freq_dict: continue
        for _ in range(freq_dict[coordinate]): modified_input += coordinate

    print(find_distance(modified_input, current_position, coordinates))

part_1()
part_2()
