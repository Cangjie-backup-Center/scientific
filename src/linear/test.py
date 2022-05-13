import numpy
from scipy.linalg import lu

#A = numpy.array([[2,5,8,7],[5,2,2,8],[7,5,6,6],[5,4,4,8]])
A = numpy.array([[4,2,1,5],[8,7,2,10],[4,8,3,6],[6,8,4,9]])
p,l,u = lu(A)
print(p)
print(l)
print(u)
