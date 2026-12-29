include("common.jl")

# Generate all combinations of n distinct points
# Generates all points and recursively selects n distinct
# points. Only points appearing after the last selected
# point are considered to avoid duplicate combinations.
# Returns all possible combinations of n points.

function n_points(values, attributes, n)

    totalcards = cards(values, attributes)

    combinations = []

    function generate(current, start)

        # Store a complete combination

        if length(current) == n

            push!(combinations, Tuple(current))

            return

        end

        for i in start:length(totalcards)

            push!(current, totalcards[i])

            # Recursively select the remaining points

            generate(current, i + 1)

            # Backtrack to explore other combinations

            pop!(current)

        end

    end

    generate([], 1)

    return combinations

end


# Calculate the probability of containing at least one affine line in F_3^n
# Generates all possible combinations of n distinct points
# and checks whether each combination contains a line.
# Counts the total number of combinations and the number
# of combinations containing at least one line.
# The probability is obtained by dividing the second
# number by the first.
# Since the line check uses modulo 3, values must be 3.

function probability(values, attributes, n)

    total = 0

    positive = 0

    for i in n_points(values, attributes, n)

        total = total + 1

        if is_there_line3(i)

            positive = positive + 1

        end

    end

    return positive / total

end


# INPUT:
# @time result = probability(3, 2, 3)
# println(result)
