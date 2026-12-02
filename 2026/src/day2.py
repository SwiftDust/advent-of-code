from collections import Counter


input: str
coordinates = "roygbv"

with open("../input/2.txt", encoding="utf-8") as file:
    input = " ".join(file.read().split())

def part_1():
    print(find_distance(input))

def part_2():
    freq_dict = dict(Counter(input))
    modified_input: str = "r" * freq_dict["r"]
    freq_dict["r"] = 0
    for coordinate in reversed(coordinates):
        if coordinate not in freq_dict: continue
        for _ in range(freq_dict[coordinate]): modified_input += coordinate

    print(find_distance(modified_input))

def find_distance(input: str) -> int:
    counter = 0
    current_position: str = "r"

    for new_position in input:
        dist = abs(coordinates.find(new_position) - coordinates.find(current_position))
        if coordinates.find(new_position) < coordinates.find(current_position):
            dist = coordinates.find(new_position) + 6 - coordinates.find(current_position)
        if dist == 0: dist = 6

        counter += dist
        current_position = new_position

    return counter

part_1()
part_2()
