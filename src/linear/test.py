import numpy
from numpy import dtype
import scipy
from numpy import transpose
from scipy import matmul
from scipy.linalg import lu,inv,pinv,svd,eigvals,lu_factor,lu_solve,svdvals,orth,null_space,polar,cho_solve,cho_factor

# A = numpy.array([[2,5,8,7],[5,2,2,8],[7,5,6,6],[5,4,4,8]])
# b = numpy.array([1,1,1,1])
#A = numpy.array([[4,2,1,5],[8,7,2,10],[4,8,3,6],[6,8,4,9]])

# A = numpy.array([[0.0, 0.0, 0.0, 0.0, 0.0],
#          [0.0, 0.0, -1.0, -1.0, -1.0],
#          [0.0, 2.0, 2.0, 2.0, 2.0],
#          [5.0, 4.0, 3.0, 2.0, 1.0],
#          [1.0, 1.0, 1.0, 1.0, 0.0]])
#print(bandwidth(A))
#A = numpy.array([[2.0,0.0,1.0],[-2.0,0.0,0.0]])
#A = numpy.array([[1.0,2.0,3.0],[4.0,5.0,6.0]])
#A = numpy.array([[1,0,1],[-1,-2,0],[0,1,-1]])
#A = numpy.array([[1.0,2.0,3.0],[4.0,5.0,6.0],[7.0,8.0,9.0]])
#A = numpy.array([[0.0,1.0,2.0,4.0],[1.0,2.0,3.0,4.0]])
#A = numpy.array([[0.5,1.0,2.0],[1.5,3.0,4.0]])
A = numpy.array([[9,3,1,5],[3,7,5,1],[1,5,9,2],[5,1,2,6]])
c,low = cho_factor(A)
x = cho_solve((c,low),[1,1,1,1])
print(x)
# u, s, vh = svd(A, False)
# u3, s3, vh3 = svd(A)
# num = sum(s > 1e-13)
# print(num)
# ns = null_space(A)
# print(u)
# print(s)
# print(vh)
# print(u3)
# print(s3)
# print(vh3)
#print(vh.T.conj())
#print(vh.T.conj() * s) 
# print((vh.T.conj() * s).dot(vh))
# u2,p2 = polar(A)
# print(u2)
# print(p2)
# print(ns)
#print(orth(A))
#print(eigvals(A))
# lu,piv = lu_factor(A)
# x = lu_solve((lu,piv), b)
# ax = A @ x
# print(lu)
# print(piv)
# print(x)
# print(ax)