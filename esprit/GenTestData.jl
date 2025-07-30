using BeamLib
using LinearAlgebra
using StatsBase
using JSON
using Format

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

if  "--welford" in ARGS || "--all" in ARGS
P = [1.0 0.5 0.2 0.1
     0.5 1.3 0.5 0.2
     0.2 0.5 1.0 0.5
     0.1 0.2 0.5 1.4]
N = 4
M = Int(500)
s = ComplexF32.(unconditional_signals(P, M, norm=false))
Rss = welford_covariance(s)

fmt = 
raw"#ifndef __TEST_WELFORD_COVARIANCE_DATA_HPP__
#define __TEST_WELFORD_COVARIANCE_DATA_HPP__

constexpr int N = {:d};
constexpr int M = {:d};

constexpr float X_real[N][M] = {:s};
constexpr float X_imag[N][M] = {:s};

constexpr float R_real[N][N] = {:s};
constexpr float R_imag[N][N] = {:s};

#endif //__TEST_WELFORD_COVARIANCE_DATA_HPP__"

content = format(fmt,
    N,
    M,
    wrap_long_line(format_cpp_array(real.(s))),
    wrap_long_line(format_cpp_array(imag.(s))),
    wrap_long_line(format_cpp_array(real.(Rss))),
    wrap_long_line(format_cpp_array(imag.(Rss))),
)

open(joinpath(@__DIR__,"test_welford_covariance_data.hpp"), "w") do file
    write(file, content)
end
end


########################################################
#  Generate Test Data for EWMA Covariance Calculation  #
########################################################
function ewma_covariance(X, N=1e3)
    λ = exp(log(0.5)/N)
    μ = zeros(size(X,1))
    R = zeros(size(X,1), size(X,1))
    for i in 1:size(X, 2)
        μ = (1-λ)*X[:,i] + λ*μ
        R = (1-λ)*(X[:,i]-μ)*(X[:,i]-μ)' + λ*R
    end
    return R
end

if  "--ewma" in ARGS || "--all" in ARGS
P = [1.0 0.5 0.2 0.1
     0.5 1.3 0.5 0.2
     0.2 0.5 1.0 0.5
     0.1 0.2 0.5 1.4]
N = 4
M = Int(500)
s = ComplexF32.(unconditional_signals(P, M, norm=false))
Rss = ewma_covariance(s, 100)

fmt = 
raw"#ifndef __TEST_EWMA_COVARIANCE_DATA_HPP__
#define __TEST_EWMA_COVARIANCE_DATA_HPP__

constexpr int N = {:d};
constexpr int M = {:d};

constexpr float X_real[N][M] = {:s};
constexpr float X_imag[N][M] = {:s};

constexpr float R_real[N][N] = {:s};
constexpr float R_imag[N][N] = {:s};

#endif //__TEST_EWMA_COVARIANCE_DATA_HPP__"

content = format(fmt,
    N,
    M,
    wrap_long_line(format_cpp_array(real.(s))),
    wrap_long_line(format_cpp_array(imag.(s))),
    wrap_long_line(format_cpp_array(real.(Rss))),
    wrap_long_line(format_cpp_array(imag.(Rss))),
)

open(joinpath(@__DIR__,"test_ewma_covariance_data.hpp"), "w") do file
    write(file, content)
end
end



#########################################################
# Generate Test Data for Eigenvalue Decomposition (EVD) #
#########################################################
function generate_evd_test_matrix(size, range)
    max = maximum(range)
    min = minimum(range)

    # random sorted eigenvalues
    vals = complex.(rand(min:max, size), rand(min:max, size))
    sort!(vals, by=abs, rev=true)

    # orthonormal random eigenvectors
    vecs = Matrix(qr(complex.(rand(min:max, size, size), rand(min:max, size, size))).Q)

    # random matrix with our generated eigenvalues and vectors
    A = vecs*diagm(vals)*vecs'

    return A, vals
end

if "--evd" in ARGS || "--all" in ARGS
N = 4
A, Avals = generate_evd_test_matrix(N, [-10 10])

fmt = 
raw"#ifndef __TEST_EVD_DATA_HPP__
#define __TEST_EVD_DATA_HPP__

constexpr int N = {:d};

constexpr float A_real[N][N] = {:s};
constexpr float A_imag[N][N] = {:s};

constexpr float Avals_real[N] = {:s};
constexpr float Avals_imag[N] = {:s};

#endif //__TEST_EVD_DATA_HPP__"

content = format(fmt, 
    N,
    wrap_long_line(format_cpp_array(real.(A))),
    wrap_long_line(format_cpp_array(imag.(A))),
    wrap_long_line(format_cpp_array(real.(Avals))),
    wrap_long_line(format_cpp_array(imag.(Avals))),
)

open(joinpath(@__DIR__,"test_evd_data.hpp"), "w") do file
    write(file, content)
end
end

#########################################################
#   Generate Test Data for Least Squares (LS) Solver    #
#########################################################
function generate_ls_test_matrix(N, M, range; noise_strength = 0.1, noise_digits = 3)
    max = maximum(range)
    min = minimum(range)

    # random least squares system
    A = rand(min:max, N, M) + 1im*rand(min:max, N, M)
    X = rand(min:max, M, M) + 1im*rand(min:max, M, M)
    E = round.(randn(N, M) * noise_strength, digits=noise_digits) + 1im*round.(randn(N, M) * noise_strength, digits=noise_digits)
    B = A*X + E

    # use QR to solve the least squares system
    Q, R = qr(A)
    X = inv(R)*Q'*B
    
    return A, B, X
end

if  "--ls" in ARGS || "--all" in ARGS

N = 3
A, B, X = generate_ls_test_matrix(N, N, [-10 10])

fmt = 
raw"#ifndef __TEST_LS_DATA_HPP__
#define __TEST_LS_DATA_HPP__

constexpr int N = {:d};

constexpr float A_real[N][N] = {:s};
constexpr float A_imag[N][N] = {:s};

constexpr float B_real[N][N] = {:s};
constexpr float B_imag[N][N] = {:s};

// Least Squares Solution to: AX=B
constexpr float X_real[N][N] = {:s};
constexpr float X_imag[N][N] = {:s};

#endif //__TEST_LS_DATA_HPP__"

content = format(fmt,
    N,
    wrap_long_line(format_cpp_array(real.(A))),
    wrap_long_line(format_cpp_array(imag.(A))),
    wrap_long_line(format_cpp_array(real.(B))),
    wrap_long_line(format_cpp_array(imag.(B))),
    wrap_long_line(format_cpp_array(real.(X))),
    wrap_long_line(format_cpp_array(imag.(X))),
)

open(joinpath(@__DIR__,"test_ls_data.hpp"), "w") do file
    write(file, content)
end
end

#########################################################
#   Generate Test Data for DoA retrieval from phasors   #
#########################################################
function generate_doa_test_vector(angles, Δ, f, c, range)
    max = maximum(range)
    min = minimum(range)

    amplitudes = rand(min:max, length(angles))

    k = 2π*f/c
    ψ = sind.(angles)*k*Δ
    Φ = amplitudes.*exp.(1im*ψ)
    return Φ
end

if  "--doa" in ARGS || "--all" in ARGS
N = 10
angles = rand(-90:90, N)
Δ = 0.04
f = 3750000000.0
c0 = 299792458.0

Φ = generate_doa_test_vector(angles, Δ, f, c0, 0.7:0.1:1.3)
# calculate the directions of arrival (DoAs) from Φ
k = (2π*f)/c0
# for displacement along y-axis:
angles_est = rad2deg.(asin.(angle.(Φ)/(k*norm(Δ))))

fmt = 
raw"#ifndef __TEST_DOA_RETRIEVAL_DATA_HPP__
#define __TEST_DOA_RETRIEVAL_DATA_HPP__

constexpr int N = {:d};
constexpr float Delta = {:.12f};
constexpr float frequency = {:.12f};
constexpr float c0 = {:.12f};

constexpr float phasors_real[N] = {:s};
constexpr float phasors_imag[N] = {:s};

// for reference
constexpr float angles[N] = {:s};

// for actual comparison
constexpr float angles_est[N] = {:s};

#endif //__TEST_DOA_RETRIEVAL_DATA_HPP__"

content = format(fmt,
    N,
    Δ,
    f,
    c0,
    wrap_long_line(format_cpp_array(real.(Φ))),
    wrap_long_line(format_cpp_array(imag.(Φ))),
    wrap_long_line(format_cpp_array(angles)),
    wrap_long_line(format_cpp_array(angles_est)),
)

open(joinpath(@__DIR__,"test_doa_retrieval_data.hpp"), "w") do file
    write(file, content)
end
end

#########################################################
#   Generate Test Data for Minimum Description Length   #
#########################################################
function internal_mdl(λ, K)
    # mdl with sorted eigenvalues and snapshotsize as input
    # (--> formula: Van Trees)
    N = size(λ, 1)
    λ = real(λ)
    λ = max.(λ, 1e-6)

    mdl = zeros(N)

    for d in 0:N-1
        λ_n = λ[d+1:end]
        L = ((N-d)K)*log(mean(λ_n)/StatsBase.geomean(λ_n))
        mdl[d+1] = L + 0.5*(d*(2N-d)+1)log(K)
    end
    
    return (0:N-1)[argmin(mdl)]
end

function snr2σ²(SNR) 
    return 10^-(SNR/10)
end

function qr_eigvals(A; iters = 180)
# 180 as default to match HLS code 
    U = I(size(A,1))
    for _ in 1:iters
        Q, R = qr(A)
        A = R*Q
        U = U*Q
    end
    return diag(A)
end

if  "--mdl" in ARGS || "--all" in ARGS

pa = IsotropicArray([0 0 0 0; -6e-2 -2e-2 2e-2 6e-2])
Δ = [0, 4e-2, 0]
f = 3.75e9
N = Int(500)
SNR = 10 #dB

# 3 sources
A = steer(pa, f, deg2rad.([-20 -35 5]))
P = [1.0 0.5 0.7
     0.5 1.0 0.5
     0.7 0.5 1.0]
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n
Rxx = X*X'/N
λ_3_sources = qr_eigvals(Rxx)
mdl_3_sources = internal_mdl(λ_3_sources, N)

# 2 sources
A = steer(pa, f, deg2rad.([-20 -35]))
P = [1.0 0.3; 0.3 1.0]
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n
Rxx = X*X'/N
λ_2_sources = qr_eigvals(Rxx)
mdl_2_sources = internal_mdl(λ_2_sources, N)

# 1 sources
A = steer(pa, f, deg2rad.(-20))
P = I(1)
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n
Rxx = X*X'/N
λ_1_sources = qr_eigvals(Rxx)
mdl_1_sources = internal_mdl(λ_1_sources, N)

fmt = 
raw"#ifndef __TEST_MDL_DATA_HPP__
#define __TEST_MDL_DATA_HPP__

constexpr int N = {:d};
constexpr int numberSnapshots = {:d};

constexpr float eigvals_3_sources_real[N] = {:s};
constexpr float eigvals_3_sources_imag[N] = {:s};

constexpr float eigvals_2_sources_real[N] = {:s};
constexpr float eigvals_2_sources_imag[N] = {:s};

constexpr float eigvals_1_sources_real[N] = {:s};
constexpr float eigvals_1_sources_imag[N] = {:s};

// compare to result of mdl - not true value
constexpr int mdl_3_sources = {:d};
constexpr int mdl_2_sources = {:d};
constexpr int mdl_1_sources = {:d};

#endif //__TEST_MDL_DATA_HPP__"

content = format(fmt,
    length(pa),
    N,
    wrap_long_line(format_cpp_array(real.(λ_3_sources))),
    wrap_long_line(format_cpp_array(imag.(λ_3_sources))),
    wrap_long_line(format_cpp_array(real.(λ_2_sources))),
    wrap_long_line(format_cpp_array(imag.(λ_2_sources))),
    wrap_long_line(format_cpp_array(real.(λ_1_sources))),
    wrap_long_line(format_cpp_array(imag.(λ_1_sources))),
    mdl_3_sources,
    mdl_2_sources,
    mdl_1_sources,
)

open(joinpath(@__DIR__,"test_mdl_data.hpp"), "w") do file
    write(file, content)
end
end


#########################################################
#  Generate Test Data for ESPRIT DoA Estimation Length  #
#########################################################
function qr_esprit(X, Δ, f; vec_iters=180, val_iters=180, loading_val=1e-9, clipping_tol = 1e-9)
    c = 299792458.0
    # number of sensors in the array (p)
    # and the subarrays (ps)
    p = size(X, 1)
    ps = size(X, 1)-1

    Rxx = X*X'/N

    A = Rxx
    U = I(p)
    # even for 10 iterations relatively stable
    for _ in 1:vec_iters
        Q, R = qr(A)
        A = R*Q
        U = U*Q
    end

    d = internal_mdl(diag(A), size(X, 2))
    #U = eigvecs(Rxx, sortby= λ -> -abs(λ))

    Es = U[:,1:d]

    # Append zeros so always same size can be used
    Es = [Es zeros(p, ps-d)]

    # Van Trees - Optimum Array Processing
    # Eq. (9.117) and (9.118)
    J1 = [I(ps) zeros(ps,1)]
    J2 = [zeros(ps,1) I(ps)]
    Ex = J1*Es
    Ey = J2*Es

    # LS-ESPRIT
    # diagonal loading, so R is not singular
    # 1e-9 seems to give best results
    #R = R + 1e-9*I
    Q, R = qr(Ex+loading_val*I)
    Ψ = inv(R)*Q'*Ey

    A = Ψ
    for _ in 1:val_iters
        Q, R = qr(A)
        A = R*Q
    end
    Φ = diag(A)
    #println(Φ)
    
    # clip small values to 0.0
    Φ = [abs(val) < clipping_tol ? 0.0 + 0.0im : val for val in Φ]

    #Φ = eigvals(Ψ, sortby= λ -> -abs(λ))

    # calculate the directions of arrival (DoAs) from Φ
    k = (2π*f)/c

    # for displacement along y-axis:
    asin.(min.(max.(angle.(Φ)/(k*norm(Δ)), -1), 1))
end

if  "--esprit" in ARGS || "--all" in ARGS

DoAs = [-20.0 -35.0 5.0];
pa = IsotropicArray([0 0 0 0; -6e-2 -2e-2 2e-2 6e-2])
Δ = norm([0, 4e-2, 0])
f = 3.75e9
c0 = 299792458.0
N = Int(250)
SNR = 10 #dB

vec_iters = 25
val_iters = 50
loading_val = 1e-6
clipping_tol = 1e-6

# 0 Sources #
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = n

X0 = X
DoAs_est0 = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))

# 1 Source  #
A = steer(pa, f, deg2rad.(-20))
P = I(1)
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n

X1 = X
DoAs_est1 = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))

# 2 Sources #
A = steer(pa, f, deg2rad.([-20 -35]))
P = [1.0 0.5; 0.5 1.0]
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n

X2 = X
DoAs_est2 = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))

# 3 Sources #
A = steer(pa, f, deg2rad.([-20 -35 5]))
P = [1.0 0.5 0.8
     0.5 1.0 0.5
     0.8 0.5 1.0]
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n

X3 = X
DoAs_est3 = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))

# 3 Sources Uncorrelated #
A = steer(pa, f, deg2rad.([-20 -35 5]))
P = I(3)
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n

X4 = X
DoAs_est4 = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))

fmt = 
raw"#ifndef __TEST_ESPRIT_DATA_HPP__
#define __TEST_ESPRIT_DATA_HPP__

constexpr int N = {:d};
constexpr int numberSnapshots = {:d};
constexpr float Delta = {:.12f};
constexpr float frequency = {:.12f};
constexpr float c0 = {:.12f};

// ESPRIT Settings
constexpr int vec_iters = {:d};
constexpr int val_iters = {:d};
constexpr float loading_val = {:.12f};
constexpr float clipping_tol = {:.12f};

// True DoAs 
constexpr float DoAs[N-1] = {:s};

// Estimations for Test Cases 0-4
// 0: 0 Sources
// 1: 1 Source (first value in DoAs)
// 2: 2 Sources (first two values in DoAs)
// 3: 3 Sources (partially correlated)
// 4: 3 Sources (fully uncorrelated)
constexpr float DoAs_est0[N-1] = {:s};
constexpr float DoAs_est1[N-1] = {:s};
constexpr float DoAs_est2[N-1] = {:s};
constexpr float DoAs_est3[N-1] = {:s};
constexpr float DoAs_est4[N-1] = {:s};

constexpr float X0_real[N][numberSnapshots] = {:s};
constexpr float X0_imag[N][numberSnapshots] = {:s};

constexpr float X1_real[N][numberSnapshots] = {:s};
constexpr float X1_imag[N][numberSnapshots] = {:s};

constexpr float X2_real[N][numberSnapshots] = {:s};
constexpr float X2_imag[N][numberSnapshots] = {:s};

constexpr float X3_real[N][numberSnapshots] = {:s};
constexpr float X3_imag[N][numberSnapshots] = {:s};

constexpr float X4_real[N][numberSnapshots] = {:s};
constexpr float X4_imag[N][numberSnapshots] = {:s};

#endif //__TEST_ESPRIT_DATA_HPP__"

content = format(fmt,
    length(pa),
    N,
    Δ,
    f,
    c0,
    vec_iters,
    val_iters,
    loading_val,
    clipping_tol,
    wrap_long_line(format_cpp_array(DoAs[:])),
    wrap_long_line(format_cpp_array(DoAs_est0)),
    wrap_long_line(format_cpp_array(DoAs_est1)),
    wrap_long_line(format_cpp_array(DoAs_est2)),
    wrap_long_line(format_cpp_array(DoAs_est3)),
    wrap_long_line(format_cpp_array(DoAs_est4)),
    wrap_long_line(format_cpp_array(real.(X0))),
    wrap_long_line(format_cpp_array(imag.(X0))),
    wrap_long_line(format_cpp_array(real.(X1))),
    wrap_long_line(format_cpp_array(imag.(X1))),
    wrap_long_line(format_cpp_array(real.(X2))),
    wrap_long_line(format_cpp_array(imag.(X2))),
    wrap_long_line(format_cpp_array(real.(X3))),
    wrap_long_line(format_cpp_array(imag.(X3))),
    wrap_long_line(format_cpp_array(real.(X4))),
    wrap_long_line(format_cpp_array(imag.(X4))),
)

open(joinpath(@__DIR__,"test_esprit_data.hpp"), "w") do file
    write(file, content)
end
end

#########################################################
#     Generate Test Data for top-level HLS function     #
#########################################################
using PythonCall
jl = pyimport("juliacall")
fxp = pyimport("fxpmath")
to_julia_complexf32(x) = pyconvert(ComplexF32, x.get_val())

if  "--top" in ARGS || "--all" in ARGS

DoAs = [-20 -35 5];
pa = IsotropicArray([0 0 0 0; -6e-2 -2e-2 2e-2 6e-2])
Δ = norm([0, 4e-2, 0])
f = 3.75e9
c0 = 299792458.0
N = Int(2e3)
SNR = 10 #dB

vec_iters = 50
val_iters = 100
loading_val = 1e-6
clipping_tol = 1e-6
axis_packet_size = 4

# 3 Sources #
A = steer(pa, f, deg2rad.(DoAs))
P = [1.0 0.4 0.8
     0.4 1.0 0.4
     0.8 0.4 1.0]
s = unconditional_signals(P, N)
n = sqrt(snr2σ²(SNR)/2)*(randn(length(pa), N) + 1im*randn(length(pa), N))
X = A*s+n

# normalize X before quantization
# as overflows / huge saturation would 
# impact estimation quality drastically 
X = X/maximum(abs.(X))

# Quantize to input data format

X = fxp.Fxp.(X, signed=true, n_word=16, n_frac=15, overflow="saturate")
X = to_julia_complexf32.(X)

X1 = X[:, 1:Int(N/4)]
DoAs_est0 = rad2deg.(qr_esprit(X1, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))
num_sources_est0 = internal_mdl(qr_eigvals(X1*X1'/N; iters = vec_iters), N)

X2 = X[:, 1:Int(N/4) + Int(N/4)]
DoAs_est1 = rad2deg.(qr_esprit(X2, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))
num_sources_est1 = internal_mdl(qr_eigvals(X2*X2'/N; iters = vec_iters), N)

X3 = X[:, 1:Int(N/4) + 2*Int(N/4)]
DoAs_est2 = rad2deg.(qr_esprit(X3, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))
num_sources_est2 = internal_mdl(qr_eigvals(X3*X3'/N; iters = vec_iters), N)

X4 = X[:, 1:Int(N/4) + 3*Int(N/4)]
DoAs_est3 = rad2deg.(qr_esprit(X4, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))
num_sources_est3 = internal_mdl(qr_eigvals(X4*X4'/N; iters = vec_iters), N)

fmt = 
raw"#ifndef __TEST_TOP_DATA_HPP__
#define __TEST_TOP_DATA_HPP__

constexpr int N = {:d};
constexpr int numberSnapshots = {:d};
constexpr float Delta = {:.12f};
constexpr float frequency = {:.12f};
constexpr float c0 = {:.12f};
constexpr int vec_iters = {:d};
constexpr int val_iters = {:d};
constexpr int axis_packet_size = {:d};

// True DoAs 
constexpr float DoAs[N-1] = {:s};

// Estimations for Snapshot Blocks:
constexpr float DoAs_est0[N-1] = {:s};
constexpr float DoAs_est1[N-1] = {:s};
constexpr float DoAs_est2[N-1] = {:s};
constexpr float DoAs_est3[N-1] = {:s};
constexpr int number_sources_est0 = {:s};
constexpr int number_sources_est1 = {:s};
constexpr int number_sources_est2 = {:s};
constexpr int number_sources_est3 = {:s};

constexpr float X_real[N][numberSnapshots] = {:s};
constexpr float X_imag[N][numberSnapshots] = {:s};

#endif //__TEST_TOP_DATA_HPP__"

content = format(fmt,
    length(pa),
    N,
    Δ,
    f,
    c0,
    vec_iters,
    val_iters,
    axis_packet_size,
    wrap_long_line(format_cpp_array(DoAs[:])),
    wrap_long_line(format_cpp_array(DoAs_est0)),
    wrap_long_line(format_cpp_array(DoAs_est1)),
    wrap_long_line(format_cpp_array(DoAs_est2)),
    wrap_long_line(format_cpp_array(DoAs_est3)),
    num_sources_est0,
    num_sources_est1,
    num_sources_est2,
    num_sources_est3,
    wrap_long_line(format_cpp_array(real.(X))),
    wrap_long_line(format_cpp_array(imag.(X))),
)

open(joinpath(@__DIR__,"test_top_data.hpp"), "w") do file
    write(file, content)
end
end

#########################################################
#     Generate Test Data for top-level HLS function     #
#     with actual measured data                         #
#########################################################
if  "--measured" in ARGS || "--all" in ARGS

using CodecZlib

function read_gzipped_json(filepath)
    open(filepath, "r") do f
        gz_stream = GzipDecompressorStream(f)
        json_string = read(gz_stream, String)
        close(gz_stream)
        data = JSON.parse(json_string)
        return data
    end
end

#data = read_gzipped_json("measurement_004.json.gz")
#angles = -data["pos_degree"]
#amplitudes = zeros(ComplexF64, 4, length(angles))
#for idx in 1:length(angles)
#    amplitudes[1, idx] = mean(data["data"][idx]["adca_real"] + 1im*data["data"][idx]["adca_imag"])
#    amplitudes[2, idx] = mean(data["data"][idx]["adcb_real"] + 1im*data["data"][idx]["adcb_imag"])
#    amplitudes[3, idx] = mean(data["data"][idx]["adcc_real"] + 1im*data["data"][idx]["adcc_imag"])
#    amplitudes[4, idx] = mean(data["data"][idx]["adcd_real"] + 1im*data["data"][idx]["adcd_imag"])
#end
#pa = PhasedArray(SampledArrayManifold(transpose(amplitudes); coords_grid = AzEl(deg2rad.(angles)')))


data = read_gzipped_json("measurement_003.json.gz")

# DoA is -position as we rotate counter clockwise
# So the 30 degree position should be found as -30
DoA_idx = findfirst(>=(-141), data["pos_degree"])
DoA_true = -data["pos_degree"][DoA_idx]
X = zeros(ComplexF64, 4, data["num_snapshots"])
X[1, :] = data["data"][DoA_idx]["adca_real"] + 1im*data["data"][DoA_idx]["adca_imag"]
X[2, :] = data["data"][DoA_idx]["adcb_real"] + 1im*data["data"][DoA_idx]["adcb_imag"]
X[3, :] = data["data"][DoA_idx]["adcc_real"] + 1im*data["data"][DoA_idx]["adcc_imag"]
X[4, :] = data["data"][DoA_idx]["adcd_real"] + 1im*data["data"][DoA_idx]["adcd_imag"]

Δ = norm([0, 1.75e-2, 0])
f = 2.4e9
c0 = 299792458.0
N = Int(data["num_snapshots"])

vec_iters = 90
val_iters = 180
loading_val = 1e-6
clipping_tol = 1e-6
axis_packet_size = 1

DoAs_est = rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol))
num_sources_est = internal_mdl(qr_eigvals(X*X'/N; iters = vec_iters), N)

## Prints all datasets to console. Best set has been chosen for generated .hpp-file
#for idx in 1:length(data["pos_degree"])
#    DoA = -data["pos_degree"][idx]
#    display("True DoA: $(DoA)")
#    if DoA > 90
#        DoA = 180 - DoA
#    elseif DoA < -90
#        DoA = -180 - DoA
#    end
#    display("Wrapped DoA: $(DoA)")
#    X[1, :] = data["data"][idx]["adca_real"] + 1im*data["data"][idx]["adca_imag"]
#    X[2, :] = data["data"][idx]["adcb_real"] + 1im*data["data"][idx]["adcb_imag"]
#    X[3, :] = data["data"][idx]["adcc_real"] + 1im*data["data"][idx]["adcc_imag"]
#    X[4, :] = data["data"][idx]["adcd_real"] + 1im*data["data"][idx]["adcd_imag"]
#    Z = [X[1:3,:]; X[2:4,:]]
#    Rzz = 1/size(Z)[2] * Z*Z'
#    display("BeamLib estimate: $(rad2deg.(esprit(Rzz, [0, 1.75e-2, 0], 1, f; side=:right, TLS=false)))")
#    display("FPGA estimate: $(rad2deg.(qr_esprit(X, Δ, f; vec_iters=vec_iters, val_iters=val_iters, loading_val=loading_val, clipping_tol = clipping_tol)))")
#    display("")
#end

fmt = 
raw"#ifndef __TEST_MEASURED_DATA_HPP__
#define __TEST_MEASURED_DATA_HPP__

constexpr int N = {:d};
constexpr int numberSnapshots = {:d};
constexpr float Delta = {:.12f};
constexpr float frequency = {:.12f};
constexpr float c0 = {:.12f};
constexpr int vec_iters = {:d};
constexpr int val_iters = {:d};
constexpr int axis_packet_size = {:d};

// True DoAs 
constexpr float DoA_true = {:.12f};

// Estimations for Snapshot Blocks:
constexpr float DoAs_est[N-1] = {:s};
constexpr int number_sources_est = {:s};

constexpr float X_real[N][numberSnapshots] = {:s};
constexpr float X_imag[N][numberSnapshots] = {:s};

#endif //__TEST_MEASURED_DATA_HPP__"

content = format(fmt,
    size(X, 1),
    N,
    Δ,
    f,
    c0,
    vec_iters,
    val_iters,
    axis_packet_size,
    DoA_true,
    wrap_long_line(format_cpp_array(DoAs_est)),
    num_sources_est,
    wrap_long_line(format_cpp_array(real.(X))),
    wrap_long_line(format_cpp_array(imag.(X))),
)


open(joinpath(@__DIR__,"test_measured_data.hpp"), "w") do file
    write(file, content)
end
end