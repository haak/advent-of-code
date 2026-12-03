#!/usr/bin/env python3
"""Advent of Code 2026 — Day 1: TODO.

TODO: write the rules here while they are fresh.

Fill in EXPECTED_PART1 first, then EXPECTED_PART2 when you get there. A
value of None means "do not check this part yet".

Usage:
    python3 day01.py            # reads ./input.txt
    python3 day01.py other.txt
    python3 day01.py --test     # runs ./sample.txt
"""

import sys

# Worked-example answers. Usually ints, but any comparable value works.
EXPECTED_PART1 = 186276
EXPECTED_PART2 = 193050


def parse(text):
    return text.splitlines()


def part1old(data):
    # if you cannot find number in list, add it. if its already there increase count by 1. sort list first?
    totals = [((),())]
    data.sort()
    for i in data:
        print("i", i)
        for a in range(0,len(totals)):
            print("a", a)
            if totals[a][0] == i:
                current_amount = totals[a][1]
                print(current_amount)
            else: 
                totals.append((i,0))
    print(totals)


def part1a(data):
    totals = []
    # data.sort()
    for i in data:
        for a in totals:
            if i == a[0]:
                print(a)
                a[1] =  a[1] + 1
                # print(i, a)
            else:
                totals.append((i,0))
        if totals == []:
            print("first")
            totals.append((i,0))
    print(totals)

def part1(data):
    counts = {}
    for i in data:
        counts[i] = counts.get(i, 0) + 1
    print(counts)
    keys = list(counts)
    keys.sort(key=counts.get, reverse=True)
    product = 1
    for key in keys[:3]:
        product *= int(key)

    print(product)
    # values = list(counts.values())
    # values.sort(reverse=True)
    # top3 = values[:3]
    # total = sum(top3)
    # print(total)
    # top3 = sorted(counts.items(), key=lambda kv: kv[1], reverse=True)[:3]

    # for a in counts:
        # sum  += counts.get(a,0)
    # counts.sort()
    # return counts
    return product


def part2(data):
    counts = {}
    for i in data:
        counts[i] = counts.get(i, 0) + 1
    print(counts)
    keys = list(counts)
    keys.sort(key=counts.get, reverse=False)
    product = 1
    for key in keys[:3]:
        product *= int(key)
    
    return product


def show(label, value):
    print(f"{label}: {'not implemented' if value is None else value}")


def main(argv):
    if len(argv) > 1 and argv[1] == "--test":
        if EXPECTED_PART1 is None and EXPECTED_PART2 is None:
            raise SystemExit("fill in EXPECTED_PART1 / EXPECTED_PART2")

        with open("sample.txt") as f:
            data = parse(f.read())

        if EXPECTED_PART1 is not None:
            got = part1(data)
            assert got == EXPECTED_PART1, (
                f"sample part 1: {got}, expected {EXPECTED_PART1}")
            print(f"sample part 1: {got} OK")

        if EXPECTED_PART2 is not None:
            got = part2(data)
            assert got == EXPECTED_PART2, (
                f"sample part 2: {got}, expected {EXPECTED_PART2}")
            print(f"sample part 2: {got} OK")
        return 0

    path = argv[1] if len(argv) > 1 else "input.txt"
    with open(path) as f:
        data = parse(f.read())
    show("part 1", part1(data))
    show("part 2", part2(data))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
