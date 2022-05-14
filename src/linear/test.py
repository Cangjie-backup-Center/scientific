import numpy
from scipy.linalg import lu,inv

#A = numpy.array([[2,5,8,7],[5,2,2,8],[7,5,6,6],[5,4,4,8]])
#A = numpy.array([[4,2,1,5],[8,7,2,10],[4,8,3,6],[6,8,4,9]])
A = numpy.array([[1.80,  2.88, 2.05, -0.89], [5.25, -2.95, -0.95, -3.80], [1.58, -2.69, -2.90, -1.04], [-1.11, -0.66, -0.59, 0.80]])
# p,l,u = lu(A)
# print(p)
# print(l)
# print(u)
print(inv(A))
