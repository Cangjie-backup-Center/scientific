import numpy as np
from timeit import timeit

# print("Multiplication of two matrices")
dims = [1000, 2000, 3000, 4000, 5000]
# for dim in dims:
#     total_ms = 0.0
#     repeat = 1000 if dim <= 200 else 100
#     for _ in range(repeat):
#         a = np.random.randn(dim, dim)
#         b = np.random.randn(dim, dim)
#         total_ms += timeit(lambda: np.dot(a, b), number=1) * 1000
#     avg_ms = total_ms / repeat
#     print("dim = %d: %.3f ms" % (dim, avg_ms))

print("Solution of a linear system")
for dim in dims:
    total_ms = 0.0
    repeat = 1
    for _ in range(repeat):
        a = np.random.randn(dim, dim)
        b = np.random.randn(dim)
        total_ms += timeit(lambda: np.linalg.solve(a, b), number=1) * 1000
    avg_ms = total_ms / repeat
    print("dim = %d: %.3f ms" % (dim, avg_ms))

print("Test cholesky")
for dim in dims:
    total_ms = 0.0
    repeat = 1
    for _ in range(repeat):
        a = np.random.randn(dim, dim)
        at = a.transpose()
        b = a + at
        neyen = np.eye(dim,dim) * dim
        c = b + neyen
        b = np.random.randn(dim)
        total_ms += timeit(lambda: np.linalg.cholesky(c), number=1) * 1000
    avg_ms = total_ms / repeat
    print("dim = %d: %.3f ms" % (dim, avg_ms))