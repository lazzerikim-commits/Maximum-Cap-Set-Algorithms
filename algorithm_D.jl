include("algorithm_C.jl")

# Algorithm D: Using Affine Symmetries
# This algorithm reduces the search space by fixing
# n+1 affinely independent points at the beginning.
# It then uses Algorithm C to find the largest possible
# extension of these points.


# Creates the fixed starting points and calculates all
# points that would form a line with two fixed points.
# These blocked points are excluded from the available
# points. Algorithm C then continues the search and
# returns a maximum cap set.

function find_max_cap_D3(cards, attributes)

    # Fix zero and all standard basis vectors

    current = [fill(0, attributes)]

    for i in 1:attributes

        point = fill(0, attributes)
        point[i] = 1

        push!(current, point)

    end

    # Remove points completing a line with two fixed points

    blocked = []

    for i in 1:length(current)
        for j in i+1:length(current)

            point = mod.(-current[i] .- current[j], 3)

            if point ∉ blocked
                push!(blocked, point)
            end

        end
    end

    # Remaining available points

    total = []

    for point in cards

        if point ∉ current && point ∉ blocked
            push!(total, point)
        end

    end

    best = copy(current)

    return find_max_cap_C3(current, total, best)

end


# INPUT:
# totalcards = cards(3, 3)
# @time result = find_max_cap_D3(totalcards, 3)
# println(result)
# println(length(result))
