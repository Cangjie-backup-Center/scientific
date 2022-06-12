import numpy
from numpy import transpose
from scipy import matmul
from scipy.linalg import lu,inv,pinv,svd,eigvals

#A = numpy.array([[2,5,8,7],[5,2,2,8],[7,5,6,6],[5,4,4,8]])
#A = numpy.array([[4,2,1,5],[8,7,2,10],[4,8,3,6],[6,8,4,9]])
#A = numpy.array([[1.80,  2.88, 2.05, -0.89], [5.25, -2.95, -0.95, -3.80], [1.58, -2.69, -2.90, -1.04], [-1.11, -0.66, -0.59, 0.80]])
#A = numpy.array([[1.0,2.0,3.0],[4.0,5.0,6.0]])

#A = numpy.array([[1.0, 4.0, 2.0, 4.0], [0.25, 1.0, 0.5, 1.0], [0.5, 2.0, 1.0, 0.5], [0.25, 1.0, 2.0, 1.0]])
A = numpy.array([[0.0, -1.0], [1.0, 0.0]])
# u,s,v = svd(A)
# print(u)
# print(s)
# print(v)
# s2=numpy.array([[9.508032,0,0],[ 0,  0.77286964,0]])

# result = matmul(matmul(u,s2),v)
# print(result)
# t=numpy.array([[0.105174,0,0],[ 0, 1.293879,0]])
# svdInva = matmul(matmul(transpose(v),transpose(t)),transpose(u))
#t=numpy.array([0.105174, 0.105174])
#svdInva = v * transpose(t) * transpose(u)
#print(svdInva)
# p,l,u = lu(A)
# print(p)
# print(l)
#print(u)
#print(inv(A))
#print(pinv(A))
#print(matmul(matmul(A,pinv(A)),A))

print(eigvals(A))
