using BeamLib
using LinearAlgebra
using JSON
using Format

#######################################################
#  Generate Test Data for Welford welford_covariance  #
#######################################################
function welford_covariance(X; assume_zero_mean = false) 
    N, M = size(X)
    μ = zeros(eltype(X), N)
    R = zeros(eltype(X), N, N)
    for k = 1:size(X, 2)
        if assume_zero_mean
            μ_next = zeros(eltype(X), N)
        else
            μ_next = μ + 1/k * (X[:, k] - μ)
        end
        R = R + (X[:, k]-μ)*(X[:, k]-μ_next)'
        μ = μ_next
    end
    return R/M
end

P = [1 0.5 0.2
     0.5 1.3 0.5
     0.2 0.5 1.0]
N = size(P, 1)
M = Int(500)
s = ComplexF32.(unconditional_signals(P, M, norm=false))
Rss = welford_covariance(s)

function format_cpp_array(V::AbstractVector)
    return "{" * join(V, ", ") * "}"
end

function format_cpp_array(A::AbstractMatrix)
    row_strings  = ["{" * join(row, ", ") * "}" for row in eachrow(A)] 
    return "{" * join(row_strings, ", ") * "}"
end

function wrap_long_line(input_str; limit=100)
    delimiters = [", ", "; ", ") ", "] ", "} "]

    for delim in delimiters
        parts = split(input_str, delim)
        if length(parts) == 1
            continue  # Delimiter not present; try next
        end

        io = IOBuffer()
        print(io, parts[1])
        line_len = length(parts[1])

        for part in parts[2:end]
            segment = delim * part
            if line_len + length(segment) > limit
                print(io, delim, "\n  ", part)
                line_len = 2 + length(part)  # Reset line length (indentation + part)
            else
                print(io, segment)
                line_len += length(segment)
            end
        end

        return String(take!(io))  # Return first successful wrapping
    end

    return input_str  # Return unchanged if no wrapping occurred
end

fmt = 
raw"#ifndef __TEST_COVARIANCE_DATA_HPP__
#define __TEST_COVARIANCE_DATA_HPP__

constexpr int N = {:d};
constexpr int M = {:d};

constexpr float X_real[N][M] = {:s};
constexpr float X_imag[N][M] = {:s};

constexpr float R_real[N][N] = {:s};
constexpr float R_imag[N][N] = {:s};

#endif //__TEST_COVARIANCE_DATA_HPP__"

content = format(fmt, 
    N,
    M,
    wrap_long_line(format_cpp_array(real.(s))),
    wrap_long_line(format_cpp_array(imag.(s))),
    wrap_long_line(format_cpp_array(real.(Rss))),
    wrap_long_line(format_cpp_array(imag.(Rss))),
)

open(joinpath(@__DIR__,"test_covariance_data.hpp"), "w") do file
    write(file, content)
end