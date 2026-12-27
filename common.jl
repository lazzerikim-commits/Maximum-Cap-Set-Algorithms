# Generate all points in F_p^n

function cards(value, attributes)

    if attributes == 0
        return [[]]
    end

    cards = []

    for i in 0:value-1
        push!(cards, [i])
    end

    for i in 1:attributes-1
        new_cards = []

        for i in cards
            for j in 0:value-1
                push!(new_cards, vcat(i, [j]))
            end
        end

        cards = new_cards
    end

    return cards
end


# Check whether a collection contains a line

function is_there_line3(cards)

    for a in cards
        for b in cards
            for c in cards

                if a != b && b != c && c != a
                    inside = true

                    for j in 1:length(a)
                        if mod(a[j] + b[j] + c[j], 3) != 0
                            inside = false
                            break
                        end
                    end

                    if inside
                        return true
                    end
                end
            end
        end
    end

    return false
end


# Calculate blocked points

function collinear_points_3(cards, a1)

    collinear = []

    for a2 in cards
        z = 2
        col_point = []

        for j in 1:length(a1)
            push!(col_point, mod(a1[j] + z*(a2[j]-a1[j]), 3))
        end

        if col_point != a1 && col_point ∉ collinear
            push!(collinear, col_point)
        end
    end

    return collinear
end
