include("common.jl")

# Algorithm A: Minimum Point Removal
# This algorithm starts with all points and finds all lines.
# It then removes as few points as possible so that no line remains.
# The remaining points form a maximum cap set.


# Finds all lines by calculating the third point for every pair
# of distinct points. Duplicate lines are not added.

function find_lines3(cards)

    lines = []

    for x in 1:length(cards)
        for i in cards[x+1:length(cards)]

            c1 = cards[x]
            c2 = i

            c3 = fill(0.1, length(c1))

            for j in 1:length(c1)
                c3[j] = mod(-c1[j] - c2[j], 3)
            end

            if c3 in cards
                line = sort([c1, c2, c3])

                if line ∉ lines
                    push!(lines, line)
                end
            end
        end
    end

    return lines
end


# Selects a line and creates three branches, one for each
# possible point to remove. All lines containing the removed
# point are deleted. This process is repeated recursively
# until no line remains. Branches that remove more points
# than the best solution found so far are stopped.

function min_remove(lines, removed, best)

    if length(removed) > length(best)
        return best
    end

    if length(lines) == 0
        return removed
    end

    line = lines[1]

    for point in line

        new_removed = []

        push!(new_removed, point)

        for old_point in removed
            push!(new_removed, old_point)
        end

        new_lines = []

        for i in lines
            if point ∉ i
                push!(new_lines, i)
            end
        end

        x = min_remove(new_lines, new_removed, best)

        if length(x) < length(best)
            best = x
        end
    end

    return best
end


# Finds all lines and determines the smallest collection
# of points that must be removed. It then returns all
# remaining points, which form a maximum cap set.

function find_max_cap_A3(cards)

    lines = find_lines3(cards)

    removed = min_remove(lines, [], cards)

    list = []

    for point in cards
        if point ∉ removed
            push!(list, point)
        end
    end

    return list
end


# INPUT:
# totalcards = cards(3, 2)
# @time result = find_max_cap_A3(totalcards)
# println(result)
# println(length(result))
