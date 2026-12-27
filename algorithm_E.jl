include("algorithm_C.jl")

# Algorithm E: Starting from a Hyperplane

function find_max_cap_E3(cards_input, attributes)

    # Find a maximum cap in dimension n-1

    lower_cards = cards(3, attributes - 1)

    lower_cap = find_max_cap_C3([], lower_cards, [])

    # Embed it into dimension n

    current = []

    for point in lower_cap

        push!(current, vcat(point, [0]))

    end

    # Block points completing a line

    blocked = []

    for i in 1:length(current)
        for j in i+1:length(current)

            point = mod.(-current[i] .- current[j], 3)

            if point ∉ blocked
                push!(blocked, point)
            end

        end
    end

    # Remaining candidates

    total = []

    for point in cards_input

        if point ∉ current && point ∉ blocked
            push!(total, point)
        end

    end

    best = copy(current)

    return find_max_cap_C3(current, total, best)

end


# INPUT:
# totalcards = cards(3, 4)
# @time result = find_max_cap_E3(totalcards, 4)
# println(result)
# println(length(result))
