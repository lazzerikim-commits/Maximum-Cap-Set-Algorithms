# Maximum Cap Set Algorithms

## Overview

This repository contains the code used in my mathematics project
"Maximum Cap Set Algorithms", based on the card game SET.

The main goal is to find the largest possible subset of F₃ⁿ
that does not contain an affine line.

In this project, I compare different algorithms, explore the
hyperplane conjecture and study the probability of finding
a line in a randomly chosen subset.

The algorithms are written in Python and Julia.

## Mathematical Background

A cap set is a set of points containing no three distinct
collinear points.

In F₃ⁿ, three distinct points a, b and c are collinear
if and only if

a + b + c = 0.

The aim is to find the largest cap set for a given dimension n.

## Algorithms

| Algorithm | Description |
| --- | --- |
| A | Minimum point removal |
| B | Backtracking with line checking |
| C | Backtracking with blocked points |
| D | Backtracking using affine symmetries |
| E | Starting with a cap set in a hyperplane |
| ChatGPT | Optimized algorithm using bitmasks, precomputation, greedy construction, graph colouring and branch-and-bound |

## Files

| File | Content |
| --- | --- |
| `common.jl` | Functions used by multiple algorithms |
| `algorithm_A.jl` | Algorithm A |
| `algorithm_B.jl` | Algorithm B |
| `algorithm_C.jl` | Algorithm C |
| `algorithm_D.jl` | Algorithm D |
| `algorithm_E.jl` | Algorithm E |
| `algorithm_chatgpt.jl` | AI-assisted algorithm |
| `hyperplanes.jl` | Generation of affine hyperplanes |
| `probability.jl` | Probability calculations |
| `python_algorithms.py` | Original Python algorithms |

## Requirements

- Julia (no additional packages needed)
- Python (for the original implementations)

## How to Run the Code

Download the repository and open Julia in the corresponding
folder.

For example, to run Algorithm D in dimension 3:

```julia
include("algorithm_D.jl")

totalcards = cards(3, 3)

@time result = find_max_cap_D3(totalcards, 3)

println(result)
println(length(result))
println(is_there_line3(result))
```

The last line checks if the resulting set contains a line.
If the result is a cap set, it returns false.

More examples can be found in the individual algorithm files.

## Hyperplane Conjecture

The conjecture states that for every dimension n ≥ 2,
there exists a maximum cap set whose intersection with an
affine hyperplane is a maximum cap set of dimension n-1.

This idea is used in Algorithm E.

The conjecture is not proven in general.

## Probability

Another part of the project studies the probability that
a randomly chosen subset of a given size in F₃ⁿ contains
at least one affine line.

## Known Maximum Cap Set Sizes

| Dimension | Maximum size |
| --- | --- |
| 1 | 2 |
| 2 | 4 |
| 3 | 9 |
| 4 | 20 |
| 5 | 45 |
| 6 | 112 |

## Use of AI

ChatGPT was used to generate an optimized version of the
algorithm. This version is included in `algorithm_chatgpt.jl`
to compare its performance with the original algorithms.
