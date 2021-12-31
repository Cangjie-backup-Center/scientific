import numpy as np
from timeit import timeit

print("Multiplication of two matrices")
dims = [100, 200, 300, 400, 500]
for dim in dims:
    total_ms = 0.0
    repeat = 1000 if dim <= 200 else 100
    for _ in range(repeat):
        a = np.random.randn(dim, dim)
        b = np.random.randn(dim, dim)
        total_ms += timeit(lambda: np.dot(a, b), number=1) * 1000
    avg_ms = total_ms / repeat
    print("dim = %d: %.3f ms" % (dim, avg_ms))

print("Solution of a linear system")
for dim in dims:
    total_ms = 0.0
    repeat = 100
    for _ in range(repeat):
        a = np.random.randn(dim, dim)
        b = np.random.randn(dim)
        total_ms += timeit(lambda: np.linalg.solve(a, b), number=1) * 1000
    avg_ms = total_ms / repeat
    print("dim = %d: %.3f ms" % (dim, avg_ms))
