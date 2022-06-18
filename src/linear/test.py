import numpy
import scipy
from numpy import transpose
from scipy import matmul
from scipy.linalg import lu,inv,pinv,svd,eigvals,bandwidth,lu_factor,lu_solve

A = numpy.array([[2,5,8,7],[5,2,2,8],[7,5,6,6],[5,4,4,8]])
b = numpy.array([1,1,1,1])
#A = numpy.array([[4,2,1,5],[8,7,2,10],[4,8,3,6],[6,8,4,9]])

# A = numpy.array([[0.0, 0.0, 0.0, 0.0, 0.0],
#          [0.0, 0.0, -1.0, -1.0, -1.0],
#          [0.0, 2.0, 2.0, 2.0, 2.0],
#          [5.0, 4.0, 3.0, 2.0, 1.0],
#          [1.0, 1.0, 1.0, 1.0, 0.0]])
#print(bandwidth(A))
#A = numpy.array([[2.0,0.0,1.0],[-2.0,0.0,0.0]])
#print(eigvals(A))
lu,piv = lu_factor(A)
x = lu_solve((lu,piv), b)
ax = A @ x
print(lu)
print(piv)
print(x)
print(ax)