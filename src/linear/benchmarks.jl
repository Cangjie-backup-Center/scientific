using Random
using LinearAlgebra
rng = MersenneTwister(1234)

# dim = 500
# for i = 1:10
#     A = randn(rng, Float64, (dim, dim))
#     B = randn(rng, Float64, dim);
#     @time X = A \ B;
# end

dim=5000

print("Test A/B")

    A = randn(rng, Float64, (dim, dim))

    @time lu(A)
    print("-------")
    B = randn(rng, Float64, dim);
    @time X = A \ B;


    print("Test A/B")

    A = randn(rng, Float64, (dim, dim))

    @time lu(A)
    print("2-------")
    B = randn(rng, Float64, dim);
    @time X = A \ B;


print("Test cholesky")

    A = randn(rng, Float64, (dim, dim))
    AT = transpose(A)
    B = A + AT
    NEYEN = I(dim) * dim
    C = NEYEN + B
    @time cholesky(C);
