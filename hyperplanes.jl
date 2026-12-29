include("common.jl")

# Generate all distinct affine hyperplanes in F_3^n
# For every nonzero vector i and every value b in {0, 1, 2},
# collect all points x satisfying the equation i*x = b modulo 3,
# where i*x represents the dot product.
# Duplicate hyperplanes are not added.
# The function returns all distinct affine hyperplanes.

function hyperplanes(attributes)

    totalcards = cards(3, attributes)

    hyperplanes = []

    for i in totalcards

        # Exclude the zero vector

        if all(i .== 0)
            continue
        end

        for b in 0:2

            H = []

            for x in totalcards

                if mod(sum(i .* x), 3) == b

                    push!(H, x)

                end

            end

            # Avoid duplicate hyperplanes

            if H ∉ hyperplanes

                push!(hyperplanes, H)

            end

        end

    end

    return hyperplanes

end


# INPUT:
# H = hyperplanes(3)
# println(H)
# println(length(H))
