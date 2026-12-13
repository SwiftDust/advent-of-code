def find_distance(input: str, current_position: str, coordinates: str) -> int:
    """Finds a distance between two points given a repeating set of coordinates."""
    counter = 0

    for new_position in input:
        dist = abs(coordinates.find(new_position) - coordinates.find(current_position))
        if coordinates.find(new_position) < coordinates.find(current_position):
            dist = coordinates.find(new_position) + len(coordinates) - coordinates.find(current_position)
        if dist == 0: dist = 6

        counter += dist
        current_position = new_position

    return counter

def to_grid(input: str) -> list[list[str]]:
    output: list[list[str]] = []

    for item in input.split():
        output.append(list(item))

    return output
