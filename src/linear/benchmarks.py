import numpy as np
import scipy.linalg as la
import time
import platform
from timeit import timeit


# print("Multiplication of two matrices")
dim =5000
# for dim in dims:
#     total_ms = 0.0
#     repeat = 1000 if dim <= 200 else 100
#     for _ in range(repeat):
#         a = np.random.randn(dim, dim)
#         b = np.random.randn(dim, dim)
#         total_ms += timeit(lambda: np.dot(a, b), number=1) * 1000
#     avg_ms = total_ms / repeat
#     print("dim = %d: %.3f ms" % (dim, avg_ms))

# print("Solution of a linear system")
# total_ms = 0.0
# repeat = 1
# a = np.random.randn(dim, dim)
# b = np.random.randn(dim)

# t0 = time.clock()
# la.lu(a)

# t1 = time.clock()


# np.linalg.solve(a,b)
# t2 = time.clock()

# print("dim = %d" % dim)
# print("lu factorization...costs = %.3f ms" % ( (t1-t0)*1000))
# print("linear solve...costs = %.3f ms" % ( (t2-t1)*1000))
# print("total costs = %.3f ms" % ((t2-t0)*1000))

# print("Test cholesky")
# for dim in dims:
#     total_ms = 0.0
#     repeat = 1
#     for _ in range(repeat):
#         a = np.random.randn(dim, dim)
#         at = a.transpose()
#         b = a + at
#         neyen = np.eye(dim,dim) * dim
#         c = b + neyen
#         b = np.random.randn(dim)
#         total_ms += timeit(lambda: np.linalg.cholesky(c), number=1) * 1000
#     avg_ms = total_ms / repeat
#     print("dim = %d: %.3f ms" % (dim, avg_ms))

a= np.array([[1,0,0],[1,1,1],[0,0,1]])
q,r = np.linalg.qr(a)
pp = np.dot(q,r)
print(r)

print(q)

print(pp)