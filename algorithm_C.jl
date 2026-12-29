include("common.jl")

# Algorithm C: Backtracking with Blocked Points
# This algorithm adds points one by one and removes available
# points that would form a line with already selected points.
# This avoids checking for lines after each addition.


# Selects an available point and adds it to the current
# collection. It calculates all newly blocked points and
# removes them from the available points for this branch.
# The search continues recursively, and the largest cap set
# found is stored in best and returned at the end.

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
