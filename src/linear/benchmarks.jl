using Random
rng = MersenneTwister(1234)

dim = 500
for i = 1:10
    A = randn(rng, Float64, (dim, dim))
    B = randn(rng, Float64, dim);
    @time X = A \ B;
end
