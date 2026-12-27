include("common.jl")

# Algorithm C: Backtracking with Blocked Points

function find_max_cap_C3(current, total, best)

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

        new_total = total[2:end]

        blocked = collinear_points_3(current, a)

        for i in blocked
            if i in new_total
                deleteat!(new_total, findfirst(isequal(i), new_total))
            end
        end

        best = find_max_cap_C3(new_current, new_total, best)

        total = total[2:end]

    end

    return best
end


# INPUT:
# totalcards = cards(3, 2)
# @time result = find_max_cap_C3([], totalcards, [])
# println(result)
# println(length(result))
