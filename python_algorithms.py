import time
from itertools import combinations
from math import comb


# GENERATION OF POINTS
# We generate all possible points by appending each possible value for every coordinate.

def cards(value, attributes):
    if attributes == 0:
        return [[]]

    cards = []
    for i in range(value):
        cards.append([i])

    for i in range(attributes - 1):
        new_cards = []
        for i in cards:
            for j in range(value):
                new_cards.append(i + [j])
        cards = new_cards

    return cards


# ALGORITHM A: MINIMUM POINT REMOVAL
# We start with all points and remove the smallest possible number of points such that no line remains.

def find_lines3(cards):
    lines = []
    for x in range(len(cards)):
        for i in cards[x+1:len(cards)]:
            c1 = cards[x]
            c2 = i
            c3 = [0.1] * len(c1)

            for j in range(len(c1)):
                c3[j] = (-c1[j] - c2[j]) % 3

            if c3 in cards:
                # Sort points to avoid duplicates
                line = sorted([c1, c2, c3])
                if line not in lines:
                    lines.append(line)

    return lines


# Generalization to other prime numbers

def find_lines(cards, value):
    lines = []

    for x in range(len(cards)):
        for i in cards[x+1:len(cards)]:
            c1 = cards[x]
            c2 = i
            needed_line = []

            for z in range(value):
                needed_card = [0.1] * len(c1)

                for j in range(len(c1)):
                    needed_card[j] = (
                        c1[j] + z*(c2[j]-c1[j])
                    ) % value

                needed_line.append(needed_card)

            inside = True

            for i in needed_line:
                if i not in cards:
                    inside = False
                    break

            if inside:
                needed_line = sorted(needed_line)

                if needed_line not in lines:
                    lines.append(needed_line)

    return lines


def min_remove(lines, removed, best):

    # Stop if the current solution is already worse
    if len(removed) > len(best):
        return best

    # Stop if all lines are destroyed
    if len(lines) == 0:
        return removed

    line = lines[0]

    for point in line:
        new_removed = []
        new_removed.append(point)

        for old_point in removed:
            new_removed.append(old_point)

        new_lines = []

        for i in lines:
            if point not in i:
                new_lines.append(i)

        x = min_remove(new_lines, new_removed, best)

        if len(x) < len(best):
            best = x

    return best


def find_max_cap_A3(cards, value=3):
    lines = find_lines3(cards)
    removed = min_remove(lines, [], cards)

    list = []

    for point in cards:
        if point not in removed:
            list.append(point)

    return list


# ALGORITHM B: BACKTRACKING WITH LINE CHECKING
# We add points one by one and check whether a line has been formed after each addition. If a line is formed, we reject the branch.

def is_there_line3(cards):

    for a in cards:
        for b in cards:
            for c in cards:

                # Only three distinct points form a line
                if a != b and b != c and c != a:
                    inside = True

                    for j in range(len(a)):
                        if (a[j]+b[j]+c[j]) % 3 != 0:
                            inside = False
                            break

                    if inside:
                        return True

    return False


# Generalization to other prime numbers

def is_there_line(cards, value):

    for a in cards:
        for b in cards:

            if a != b:
                inside = True

                for z in range(2, value):
                    point = []

                    for j in range(len(a)):
                        point.append(
                            (a[j]+z*(b[j]-a[j])) % value
                        )

                    if point not in cards:
                        inside = False
                        break

                if inside:
                    return True

    return False


def find_max_cap_B3(current, total, value, best):

    if len(current) > len(best):
        best = current.copy()

    if len(total) == 0:
        return best

    for a in total:
        new_current = []

        for point in current:
            new_current.append(point)

        new_current.append(a)

        if not is_there_line3(new_current):
            new_total = total[1:]

            best = find_max_cap_B3(
                new_current, new_total, value, best
            )

        # All combinations involving a have been explored
        total = total[1:]

    return best


# ALGORITHM C: BACKTRACKING WITH BLOCKED POINTS
# Instead of checking for lines after adding a point, we calculate which points would complete a line and remove them from the available points.

def collinear_points(cards, a1, value):
    collinear = []

    for a2 in cards:
        for z in range(value):

            if z != 0 and z != 1:
                col_point = []

                for j in range(len(a1)):
                    col_point.append(
                        (a1[j]+z*(a2[j]-a1[j])) % value
                    )

                if col_point != a1 and col_point not in collinear:
                    collinear.append(col_point)

    return collinear


def collinear_points_3(cards, a1):
    collinear = []

    for a2 in cards:
        z = 2
        col_point = []

        for j in range(len(a1)):
            col_point.append(
                (a1[j]+z*(a2[j]-a1[j])) % 3
            )

        if col_point != a1 and col_point not in collinear:
            collinear.append(col_point)

    return collinear


def find_max_cap_C3(current, total, value, best):

    if len(current) > len(best):
        best = current.copy()

    if len(total) == 0:
        return best

    for a in total:
        new_current = []

        for point in current:
            new_current.append(point)

        new_current.append(a)

        new_total = total[1:]

        blocked = collinear_points_3(current, a)

        # Remove all blocked points
        for i in blocked:
            if i in new_total:
                new_total.remove(i)

        best = find_max_cap_C3(
            new_current, new_total, value, best
        )

        total = total[1:]

    return best


# PROBABILITY OF FORMING A LINE
# We calculate the probability that randomly selected points contain at least one affine line.


def probability_line(value, attribute):
    total = value**attribute
    return 100 / (total-(value-1))


def theoretical_probability_line(value, attribute):
    total = value**attribute
    probability = 1

    for i in range(2, value):
        probability *= (value-i) / (total-i)

    return probability * 100


def computational_probability_line(cards, value):

    list = []

    for i in cards:
        list.append([i])

    for x in range(value-1):
        combinations = []

        for card in list:
            for i in range(
                cards.index(card[-1])+1, len(cards)
            ):
                combinations.append(card + [cards[i]])

        list = combinations

    lines = 0

    for i in list:
        if is_there_line(i, value):
            lines += 1

    return 100 * lines / len(list)


def computational_probability_line3(totalcards, selectedcards):

    if selectedcards < 3:
        return 0.0

    combinations = []

    for i in totalcards:
        combinations.append([i])

    for x in range(selectedcards-1):
        new_combinations = []

        for i in combinations:
            for j in range(
                totalcards.index(i[-1])+1, len(totalcards)
            ):
                new_combinations.append(i + [totalcards[j]])

        combinations = new_combinations

    lines = 0

    for i in combinations:
        if is_there_line(i, 3):
            lines += 1

    return 100 * lines / len(combinations)


def probability_at_least_one_line(totalcards, k):

    N = len(totalcards)

    if k < 3:
        return 0.0

    total_subsets = comb(N, k)
    cap_sets = 0

    for subset in combinations(totalcards, k):
        if not is_there_line3(subset):
            cap_sets += 1

    probability = 1 - cap_sets / total_subsets

    return probability * 100


# INPUT

# totalcards = cards(3, 2)

# Algorithm A
# find_max_cap_A3(totalcards)

# Algorithm B
# find_max_cap_B3([], totalcards, 3, [])

# Algorithm C
# find_max_cap_C3([], totalcards, 3, [])

# Probability
# probability_at_least_one_line(totalcards, 3)
