include("common.jl")

# Generate all combinations of n distinct points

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
