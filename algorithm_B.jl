include("common.jl")

# Algorithm B: Backtracking with Line Checking
# This algorithm starts with an empty collection and adds
# points one by one. After each addition, it checks whether
# a line is formed. If so, the branch is rejected.
# Otherwise, the search continues recursively.


# Tries each available point and checks whether adding it
# forms a line. Only points appearing after the selected
# point are considered to avoid exploring the same subset
# in different orders. The largest cap set found is stored
# in best and returned at the end of the search.

function find_max_cap_B3(current, total, best)

    if length(current) > length(best)
        best = copy(current)
    end

    if length(total) == 0
        return best
    end

    for a in total

        new_current = []

        for point in current
            push!(new_current, point)
        end

        push!(new_current, a)

        if !is_there_line3(new_current)

            new_total = total[2:end]

            best = find_max_cap_B3(new_current, new_total, best)

        end

        total = total[2:end]

    end

    return best
end


# INPUT:
# totalcards = cards(3, 2)
# @time result = find_max_cap_B3([], totalcards, [])
# println(result)
# println(length(result))
