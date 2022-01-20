using Random
using LinearAlgebra
rng = MersenneTwister(1234)

# dim = 500
# for i = 1:10
#     A = randn(rng, Float64, (dim, dim))
#     B = randn(rng, Float64, dim);
#     @time X = A \ B;
# end

dims = [100, 200, 300, 400, 500]
print("Test chelosky")
for dim in dims
    A = randn(rng, Float64, (dim, dim))
    AT = transpose(A)
    B = A + AT
    NEYEN = I(dim) * dim
    C = NEYEN + B
    @time cholesky(C);
end