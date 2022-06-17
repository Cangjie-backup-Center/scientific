Linear algebra
==============

Methods
-------

Array creation
^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
empty_ *3 methods*               Empty vector, matrix or tensor
zeros_ *3 methods*               Zero vector, matrix or tensor
vector_ *3 methods*              Create a vector
matrix_ *3 methods*              Create a matrix
tensor_ *2 methods*              Create a tensor
eye(size)                        Identity matrix
arange(start, stop, step)        Evenly spaced values in an interval
linspace(start, stop[, num])     Evenly spaced numbers
logspace(start, stop[, num])     Evenly spaced numbers on a log scale
geomspace(start, stop[, num])    Evenly spaced numbers on a log scale
meshgrid(x, y[, f])              Coordinate matrices from coordinate vectors
diag(a)                          Diagonal matrix
================================ ============

Array operation
^^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
trace(a)                         Trace of a matrix
flatten(a[, order])              Flatten a matrix into a vector
matDet(a)                        Determinant
matInv(a)                        Inverse
kron(a, b)                       Kronecker product
norm(a, norm)                    Norm of a matrix
cholesky(a)                      Cholesky decomposition
solve_banded(kl, ku, ab, b)      Solve equation for banded matrix
solve_triangular(a, b, lower)    Solve equation for triangular matrix
eig(a)                           Eigenvalue and eigenvectors
eigvals(a)                       Eigenvalues
pinv(a)                          Moore-Penrose pseudoinverse
================================ ============

Description
-----------

.. _empty:

.. function:: empty<T>(size)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :return: Vector<T>

    Create an empty vector with the given size. Note the vector is *not*
    initialized, hence may contain arbitrary content.

.. function:: empty<T>(rows, cols)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :return: Matrix<T>

    Create an empty matrix with the given number of rows and columns. Note
    the matrix is *not* initialized, hence may contain arbitrary content.

.. function:: empty<T>(dims)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :return: Tensor<T>

    Create an empty tensor with the given dimensions. Note the tensor is
    *not* initialized, hence may contain arbitrary content.

.. _zeros:

.. function:: zeros<T>(size)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :return: Vector<T>

    Create a vector with the given size, initialized to zeros.

.. function:: zeros<T>(rows, cols)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :return: Matrix<T>

    Create a matrix with the given number of rows and columns,
    initialized to zeros.
    
.. function:: zeros<T>(dims)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :return: Tensor<T>

    Create a tensor with the given dimensions, initialized to zeros.

.. _vector:

.. function:: vector<T>(size, x)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :param x: T, initial value

    Create a vector with the given size, with each element initialized
    to the given value.

.. function:: vector<T>(size, f)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :param f: (Int64) -> T, initialization function (mapping index to value).

    Create a vector with the given size, with each element initialized
    according to the provided function.

.. function:: vector<T>(a)

    :param T: type parameter, implements ``Number``
    :param a: Array<T>, initialization array.

    Create a vector with the same content as the input array.

.. _matrix:

.. function:: matrix<T>(rows, cols, x)

    :param T: type paramter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :param x: T, initial value

    Create a matrix with the given number of rows and columns, with each
    element initialized to the given value.

.. function:: matrix<T>(rows, cols, f)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :param f: (Int64, Int64) -> T, initialization function (mapping a pair
        of indices to value).

    Create a matrix with the given number of rows and columns, with each
    element initialized according to the provided function.

.. function:: matrix<T>(a)

    :param T: type parameter, implements ``Number``
    :param a: Array<Array<T>>, initialization array

    Create a matrix with the same content as the input two-dimensional array.

.. _tensor:

.. function:: tensor<T>(dims, x)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :param x: T, initial value

    Create a tensor with the given size, with each element initialized
    to the given value.

.. function:: tensor<T>(dims, f)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :param f: (Array<Int64>) -> T, initialization function, (mapping a list
        of indices to value).

    Create a tensor with the given size, with each element initialized
    according to the provided function.

.. _eye:

.. _arange:

.. _linspace:

.. _logspace:

.. _geomspace:

.. _meshgrid:

.. _diag:

.. _trace:

.. _flatten:

.. _matDet:

.. _matInv:

.. _kron:

.. _norm:

.. _cholesky:

.. _solve_banded:

.. _solve_triangular:

.. _eig:

.. _eigvals:

.. _pinv:
