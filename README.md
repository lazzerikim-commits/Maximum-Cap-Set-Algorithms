# Maximum Cap Set Algorithms

## Overview

This repository accompanies the mathematical research project
"Maximum Cap Set Algorithms", inspired by the card game SET.

The goal is to find the largest possible collection of points
in F₃ⁿ without containing an affine line.

The project compares different algorithms, investigates the
hyperplane conjecture and calculates the probability of forming
a line.

The source code is written in Julia and Python.

## Mathematical Background

A cap set is a subset of a finite affine space containing
no three distinct collinear points.

In F₃ⁿ, three distinct points a, b and c are collinear
if and only if

a + b + c = 0.

The objective is to determine the maximum possible
cardinality of a cap set in a given dimension.

## Algorithms

| Algorithm | Description |
| --- | --- |
| A | Minimum point removal |
| B | Recursive backtracking with line checking |
| C | Recursive backtracking with blocked points |
| D | Search space reduction using affine symmetries |
| E | Extension of a cap set embedded in a hyperplane |
| ChatGPT | AI-assisted optimization using bitmasks, precomputation, greedy construction, graph colouring and branch-and-bound |

## Repository Structure

| File | Description |
| --- | --- |
| `common.jl` | Shared mathematical functions |
| `algorithm_A.jl` | Algorithm A |
| `algorithm_B.jl` | Algorithm B |
| `algorithm_C.jl` | Algorithm C |
| `algorithm_D.jl` | Algorithm D |
| `algorithm_E.jl` | Algorithm E |
| `algorithm_chatgpt.jl` | AI-generated optimization |
| `hyperplanes.jl` | Generation of affine hyperplanes |
| `probability.jl` | Probability of forming an affine line |
| `python_algorithms.py` | Original Python implementations |

## Requirements

- Julia
- No additional Julia packages required
- Python (for the original Python implementations)

## Running the Algorithms

Download or clone this repository and open Julia in
the repository directory.

For example, to execute Algorithm D in dimension 3:

```julia
include("algorithm_D.jl")

totalcards = cards(3, 3)

@time result = find_max_cap_D3(totalcards, 3)

println(result)
println(length(result))
println(is_there_line3(result))
```

The final line checks whether the resulting set contains
three distinct collinear points. A valid cap set returns false.

Additional execution examples are provided in the
individual algorithm files.

## Hyperplane Conjecture

The project investigates whether, in every dimension n,
there exists a maximum cap set whose intersection with
an affine hyperplane is a maximum cap set of dimension n-1.

Algorithm E is motivated by this conjecture.

The conjecture is not assumed to be proven in general.

## Probability of Forming an Affine Line

The repository also investigates the probability that
a uniformly selected subset of F₃ⁿ contains at least
one affine line.

## Known Maximum Cap Set Sizes

| Dimension | Maximum cardinality |
| --- | --- |
| 1 | 2 |
| 2 | 4 |
| 3 | 9 |
| 4 | 20 |
| 5 | 45 |
| 6 | 112 |

## AI-Assisted Optimization

The implementation in `algorithm_chatgpt.jl` was generated
with the assistance of OpenAI's ChatGPT and is included
for computational comparison with the original algorithms.

## Purpose

This repository is intended for mathematical research,
computational experimentation, reproducibility and
educational purposes.
