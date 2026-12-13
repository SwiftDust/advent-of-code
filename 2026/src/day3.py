from typing import NamedTuple

from utils import to_grid


class Square(NamedTuple):
    root: tuple[int, int]
    resolution: int

with open("../input/3.txt", encoding="utf-8") as file:
    input = to_grid(file.read().strip())

def part_1():
    queue: list[tuple[int, int]] = []
    squares_found: list[Square] = []

    for i in range(len(input)):
        for j in range(len(input[i])):
            if input[i][j] == "#":
                queue.append((i, j))

    while queue:
        position_to_check = queue.pop()
        # Assuming the rows are always shorter of length than the columns
        for i in range(1, len(input[0]) - position_to_check[1]):
            square: Square = Square(position_to_check, i)
            coords: tuple[int, int] = (position_to_check[0], i + position_to_check[1])
            if coords[0] + i >= len(input): break
            if (input[coords[0]][coords[1]] == "#"
                and position_to_check != coords
                and input[coords[0] + i][position_to_check[1]] == "#"
                and input[coords[0] + i][coords[1]] == "#"
                and square not in squares_found):
                        squares_found.append(square)

    print(len(squares_found))

part_1()
