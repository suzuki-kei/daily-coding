import random


def main() -> None:
    print(selection_without_replacement(20, 0, 9))
    print(selection_without_replacement(20, 10, 99))


def selection_without_replacement(n: int, min: int, max: int) -> list[int]:
    values: list[int] = []

    for value in range(min, max + 1):
        n_remaining = n - len(values)
        n_candidates_remaining = max - value + 1
        selection_probability = n_remaining / n_candidates_remaining

        if random.random() < selection_probability:
            values.append(value)

    return values


if __name__ == "__main__":
    main()

