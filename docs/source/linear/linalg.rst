Linear algebra
==============

Methods
-------

Array Creation
^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
empty_ *3 methods*               Empty vector, matrix or tensor
zeros_ *3 methods*               Zero vector, matrix or tensor
vector_ *3 methods*              Create a vector
matrix_ *3 methods*              Create a matrix
tensor_ *2 methods*              Create a tensor
eye_ (size)                      Identity matrix
diag_ (a)                        Diagonal matrix
arange_ (start, stop, step)      Evenly spaced values in an interval
linspace_ (start, stop[, num])   Evenly spaced numbers
logspace_ (start, stop[, num])   Evenly spaced numbers on a log scale
geomspace_ (start, stop[, num])  Evenly spaced numbers on a log scale
meshgrid_ (x, y[, f])            Coordinate matrices from coordinate vectors
tri_ (rows, cols[, k])           Matrix with ones below a given diagonal
tril_ (a[, k])                   Lower triangle of a matrix
triu_ (a[, k])                   Upper triangle of a matrix
================================ ============

Array Operation
^^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
trace_ (a)                       Trace of a matrix
reshape_ *2 methods*             Reshaping a vector or matrix
flatten_ (a[, order])            Flatten a matrix into a vector
concat_ *2 methods*              Concatenation of vectors
conjugate_ (a)                   Conjugate of a vector or matrix
htranspose_ (a)                  Hermitian transpose of a matrix
hstack_ (a, b)                   Stack matrices horizontally
vstack_ (a, b)                   Stack matrices vertically
================================ ============

Solving Equations
^^^^^^^^^^^^^^^^^
================================ ============
Method                           Description
================================ ============
inv_ (A)                         Inverse
solve_ (A, b)                    Solve equation for general matrix
solveBanded_ (kl, ku, ab, b)     Solve equation for banded matrix
solveHBanded_ (AB, b[, lower])   Solve equation for symmetric banded matrix
solveTriangular_ (A, b, lower)   Solve equation for triangular matrix
det_ (A)                         Determinant
norm_ (A, norm)                  Norm of a matrix
lstsq_ (A, b[, cond])            Least-squares solution
pinv_ (A)                        Moore-Penrose pseudoinverse
kron_ (A, B)                     Kronecker product
orthogonalProcrustes_ (A, B)     Solution to the orthogonal Procrustes problem
subspaceAngles_ (A, B)           Subspace angles
bandwidth_ (A)                   Lower and upper bandwidth
issymmetric_ (A[, atol])         Check symmetric condition
ishermitian_ (A[, atol])         Check hermitian condition
================================ ============

Eigenvalue Problems
^^^^^^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
eig_ (A)                         Eigenvalue and eigenvectors
eigvals_ (A)                     Eigenvalues
eigh_ (A)                        Eigenvalue and eigenvectors for hermitian/symmetric matrix
eigvalsh_ (A)                    Eigenvalues for hermitian/symmetric matrix
eig_banded_ (A)                  Eigenvalue and eigenvectors for banded matrix
eigvals_banded_ (A)              Eigenvalues for banded matrix
eigh_tridiagonal_ (d, e)         Eigenvalue and eigenvectors for tridiagonal matrix
eigvalsh_tridiagonal_ (d, e)     Eigenvalues for tridiagonal matrix
================================ ============

Decompositions
^^^^^^^^^^^^^^
================================ ============
Method                           Description
================================ ============
lu_ (A)                          LU decomposition
luFactor_ (A)                    LU factors for solving equations
luSolve_ (lu, piv, b)            Solve equations using LU decomposition
svd_ (a[, full_matrices])        Singular value decomposition
svdvals_ (a)                     Compute singular values of a matrix
diagsvd_ (s, M, N)               Construct sigma matrix from singular values
orth_ (a)                        Construct orthonormal basis for range of A using SVD
nullSpace_ (a)                   Construct orthonormal basis for null space of A using SVD
cholesky_ (a[, lower])           Cholesky decomposition
cholesky_banded_ (a)             Cholesky decomposition for banded matrices
choFactor_ (a[, lower])          Cholesky factor for solving equations
choSolve_ (a, b[, lower])        Solve equations using Cholesky decomposition
cho_solve_banded_ (a, b)         Solve equations using Cholesky decomposition for banded matrices
polar_ (a)                       Compute the polar decomposition
qr_ (a)                          QR decomposition
qrMultiply_ (a, c)               QR decomposition, with Q multiplied by a matrix
qrDelete_ (q, r, k, p[, alter])  QR downdate on row or column deletions
rq_ (a)                          RQ decomposition
schur_ (a)                       Schur decomposition
================================ ============

Matrix Functions
^^^^^^^^^^^^^^^^

================================ ============
Method                           Description
================================ ============
expm_ (A)                        Exponential of a matrix
logm_ (A)                        Logarithm of a matrix
cosm_ (A)                        Cosine of a matrix
sinm_ (A)                        Sine of a matrix
tanm_ (A)                        Tangent function of a matrix
coshm_ (A)                       Hyperbolic cosine of a matrix
sinhm_ (A)                       Hyperbolic sine of a matrix
tanhm_ (A)                       Hyperbolic tangent of a matrix
signm_ (A)                       Sign of a matrix
sqrtm_ (A)                       Square root of a matrix
================================ ============

Special Matrices
^^^^^^^^^^^^^^^^

=================================== ============
Method                              Description
=================================== ============
vander_ (x, N)                      Vandermonde matrix
block_diag_ (a)                     Block-diagonal marix
circulant_ (x)                      Circulant matrix
companion_ (x)                      Companion matrix
convolution_matrix_ (a, n[, mode])  Convolution matrix
dft_ (n)                            Discrete fourier transform matrix
fiedler_ (x)                        Symmetric Fiedler matrix
hadamard_ (n)                       Hadamard matrix
hankel_ (x)                         Hankel matrix
helmert_ (n)                        Helmert matrix
hilbert_ (N)                        Hilbert matrix
leslie_ (f, s)                      Leslie matrix
pascal_ (n, kind)                   Pascal matrix
toeplitz_ (c, r)                    Toeplitz matrix
=================================== ============

Description
-----------

.. _empty:

.. function:: empty(size)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :return: Vector<T>

    Create an empty vector with the given size. Note the vector is *not*
    initialized, hence may contain arbitrary content.

.. function:: empty(rows, cols)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :return: Matrix<T>

    Create an empty matrix with the given number of rows and columns. Note
    the matrix is *not* initialized, hence may contain arbitrary content.

.. function:: empty(dims)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :return: Tensor<T>

    Create an empty tensor with the given dimensions. Note the tensor is
    *not* initialized, hence may contain arbitrary content.

.. _zeros:

.. function:: zeros(size)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :return: Vector<T>

    Create a vector with the given size, initialized to zeros.

.. function:: zeros(rows, cols)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :return: Matrix<T>

    Create a matrix with the given number of rows and columns,
    initialized to zeros.
    
.. function:: zeros(dims)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :return: Tensor<T>

    Create a tensor with the given dimensions, initialized to zeros.

.. _vector:

.. function:: vector(size, x)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :param x: T, initial value

    Create a vector with the given size, with each element initialized
    to the given value.

.. function:: vector(size, f)

    :param T: type parameter, implements ``Number``
    :param size: Int64, size of the vector
    :param f: (Int64) -> T, initialization function (mapping index to value).

    Create a vector with the given size, with each element initialized
    according to the provided function.

.. function:: vector(a)

    :param T: type parameter, implements ``Number``
    :param a: Array<T>, initialization array.

    Create a vector with the same content as the input array.

.. _matrix:

.. function:: matrix(rows, cols, x)

    :param T: type paramter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :param x: T, initial value

    Create a matrix with the given number of rows and columns, with each
    element initialized to the given value.

.. function:: matrix(rows, cols, f)

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :param f: (Int64, Int64) -> T, initialization function (mapping a pair
        of indices to value).

    Create a matrix with the given number of rows and columns, with each
    element initialized according to the provided function.

.. function:: matrix(a)

    :param T: type parameter, implements ``Number``
    :param a: Array<Array<T>>, initialization array

    Create a matrix with the same content as the input two-dimensional array.

.. _tensor:

.. function:: tensor(dims, x)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :param x: T, initial value

    Create a tensor with the given size, with each element initialized
    to the given value.

.. function:: tensor(dims, f)

    :param T: type parameter, implements ``Number``
    :param dims: Array<Int64>, list of dimensions of the tensor
    :param f: (Array<Int64>) -> T, initialization function, (mapping a list
        of indices to value).

    Create a tensor with the given size, with each element initialized
    according to the provided function.

.. _eye:

.. function:: eye(size)

    :param T: type parameter, implements ``Number``
    :param size: Int64, number of rows (and columns) of the matrix

    Create the identity matrix with the given size.

.. _diag:

.. function:: diag(a)

    :param T: type parameter, implements ``Number``
    :param a: Vector<T>, values on the diagonal
    :return: Matrix<T>

    Return a diagonal matrix with given values on the diagonal.

.. _arange:

.. function:: arange(start, stop, step)

    :param T: type parameter, implements ``Real``
    :param start: T, starting value
    :param stop: T, ending value
    :param step: T, step size
    :return: Vector<T>

    Creates a range of values from ``start`` to ``stop``, with the given step size.
    The function will continue to enumerate values until reaching a value greater
    than or equal to ``stop`` (not including this value in the returned vector).

    **Note**: be careful of round-off errors when ``T`` has floating point type.
    In such cases using :ref:`linspace <linspace>` is suggested.

.. _linspace:

.. function:: linspace(start, stop[, num])

    :param T: type parameter, implements ``Float``
    :param start: T, starting value
    :param stop: T, ending value
    :param num: Int64, number of values in the returned vector. Optional, defaulting
        to 100.
    :return: Vector<T>

    Create evenly-spaced values from ``start`` to ``stop``, with ``num`` giving the
    number of values to be returned.

.. _logspace:

.. function:: logspace(start, stop[, num])

    :param T: type parameter, implements ``Float``
    :param start: T, base-10 logarithm of the starting value
    :param stop: T, base-10 logarithm of the ending value
    :param num: Int64, number of values in the returned vector. Optional, defaulting
        to 50.
    :return: Vector<T>

    Create evenly-spaced values on the log scale, from base-10 logarithm of ``start``
    to base-10 logarithm of ``stop``, with ``num`` giving the number of values to be
    returned.
    
    **Note**: use :ref:`geomspace <geomspace>` if it is more convenient to provide
    starting and ending values directly.

.. _geomspace:

.. function:: geomspace(start, stop[, num])

    :param T: type parameter, implements ``Float``
    :param start: T, starting value
    :param stop: T, ending value
    :param num: Int64, number of values in the returned vector. Optional, defaulting
        to 50.
    :return: Vector<T>

    Create evenly-spaced values on the log scale, from ``start`` to ``stop``, with
    ``num`` giving the number of values to be returned.

    **Note**: use :ref:`logspace <logspace>` if it is more convenient to provide
    logarithms of starting and ending values.

.. _meshgrid:

.. function:: meshgrid(x, y)

    :param T: type parameter, implements ``Number``
    :param x: Vector<T>, values on the :math:`x`-axis
    :param y: Vector<T>, values on the :math:`y`-axis
    :return: (Matrix<T>, Matrix<T>)

    Return two matrices :math:`X` and :math:`Y` used for plotting two-dimensional
    functions. Let :math:`c` be the size of ``x``, and :math:`r` be the size of ``y``,
    then both :math:`X` and :math:`Y` are :math:`r`-by-:math:`c` matrices. Each column
    in :math:`X` is constant, corresponding to a value in ``x``. Each row in :math:`Y`
    is constant, corresponding to a value in ``y``.

.. function:: meshgrid(x, y, f)

    :param T: type parameter, implements ``Number``
    :param x: Vector<T>, values on the :math:`x`-axis
    :param y: Vector<T>, values on the :math:`y`-axis
    :param f: (T, T) -> T, function to apply to values in ``x`` and ``y``.
    :return: (Matrix<T>, Matrix<T>, Matrix<T>)

    Similar to ``meshgrid<T>(x, y)``, except also apply the provided function to
    the values in ``x`` and ``y``. The returned triple :math:`X, Y, Z` can be used
    directly for plotting the function ``f``.

.. _tri:

.. function:: tri(rows, cols[, k])

    :param T: type parameter, implements ``Number``
    :param rows: Int64, number of rows of the matrix
    :param cols: Int64, number of columns of the matrix
    :param k: Int64, index of the sub-diagonal. Optional, default to 0.
    :return: Matrix<T>

    Return a matrix with ones at and below the given diagonal and zeros elsewhere.

.. _tril:

.. function:: tril(a[, k])

    :param T: type parameter, implements ``Number``
    :param a: Matrix<T>, the original matrix
    :param k: Int64, index of the sub-diagonal. Optional, default to 0.
    :return: Matrix<T>

    Return a copy of the given matrix, with elements above the diagonal ``k`` set to zero.

.. _triu:

.. function:: triu(a[, k])

    :param T: type parameter, implements ``Number``
    :param a: Matrix<T>, the original matrix
    :param k: Int64, index of the sub-diagonal. Optional, default to 0.
    :return: Matrix<T>

    Return a copy of the given matrix, with elements below the diagonal ``k`` set to zero.

.. _trace:

.. function:: trace(a)

    :param T: type parameter, implements ``Number``
    :param a: Matrix<T>
    :return: T

    Return the trace of the matrix.

.. _reshape:

.. _flatten:

.. function:: flatten(a[, order])

    :param T: type parameter, implements ``Number``
    :param a: Matrix<T>
    :param order: Bool, default to true
    :return: Vector<T>

    Flatten a matrix into a vector. If ``order`` is true, flattening
    is by row. Otherwise it is by column.

.. _concat:

.. function:: concat(left, right)

    :param T: type parameter, implements ``Number``
    :param left: Vector<T>
    :param right: Vector<T>
    :return: Vector<T>

    Concatenate two vectors.

.. function:: concat(a)

    :param T: type parameter, implements ``Number``
    :param a: Array<Vector<T>>
    :return: Vector<T>

    Concatenate an array of vectors.

.. _conjugate:

.. function:: conjugate(a)

    :param T: type parameter, implements ``Complex``
    :param a: Vector<T>
    :return: Vector<T>

    Compute conjugate of a vector.

.. function:: conjugate(a)

    :param T: type parameter, implements ``Complex``
    :param a: Matrix<T>
    :return: Matrix<T>

    Compute conjugate of a matrix.

.. _htranspose:

.. function:: htranspose(a)

    :param T: type parameter, implements ``Complex``
    :param a: Matrix<T>
    :return: Matrix<T>

    Compute the hermitian transpose of a matrix.

.. _hstack:

.. _vstack:

.. _inv:

.. function:: inv(a)

    :param a: Matrix<Float64>
    :return: Matrix<Float64>

    Compute the inverse of a matrix.

.. _solve:

.. function:: solve(A, b)

    :param A: Matrix<Float64>
    :param b: Matrix<Float64>
    :return: Matrix<Float64>

    Solve the equation :math:`Ax=b`, where :math:`A` is a general matrix.

.. _solveBanded:

.. function:: solveBanded(kl, ku, A, b)

    :param kl: Int64, Number of sub-diagonals in the lower-triangle
    :param ku: Int64, Number of sub-diagonals in the upper-triangle
    :param A: Matrix<Float64>
    :param b: Matrix<Float64>
    :return: Matrix<Float64>

    Solve the equation :math:`Ax=b`, where :math:`A` is a banded matrix.

.. _solveHBanded:

.. function:: solveHBanded(AB, b[, lower])

    :param AB: Matrix<Float64>
    :param b: Matrix<Float64>
    :param lower: Bool
    :return: Matrix<Float64>

    Solve the equation :math:`Ax=b`, where :math:`A` is a symmetric banded matrix.

.. _solveTriangular:

.. function:: solveTriangular(A, b, lower)

    :param A: Matrix<Float64>
    :param b: Matrix<Float64>
    :param lower: Bool
    :return: Matrix<Float64>

    Solve the equation :math:`Ax=b`, where :math:`A` is a triangular matrix.

.. _det:

.. function:: det(A)

    :param A: Matrix<Float64>
    :return: Float64

    Compute the determinant of a matrix.

.. _norm:

.. function:: norm(A, norm)

    :param A: Matrix<Float64>
    :param norm: Char, type of norm to compute. One of `F`, `I`, `1` and `M`.
    :return: Float64

    Compute the norm of a matrix.

.. _lstsq:

.. function:: lstsq(A, b[, cond])

    :param A: Matrix<Float64>
    :param b: Vector<Float64>
    :param cond: Float64. Cutoff for singular values. Optional, default to 0.0. 
    :return: Vector<Float64>

    Compute least-squares solution to the equation :math:`Ax=b`.

    Let :math:`A` be the Moore-Penrose pseudoinverse of :math:`A` (computed by
    :ref:`pinv <pinv>`), then the least-squares is :math:`x=A^+b`.

    Example:

    1. Suppose we wish to fit the following two vectors:

    .. math::

        x = [1.0, 2.5, 3.5, 4.0, 5.0, 7.0, 8.5]

        y = [0.3, 1.1, 1.5, 2.0, 3.2, 6.6, 8.6]

    to the equation :math:`y=a+bx^2`. Construct the 7-by-2 matrix :math:`M`, whose
    first column are 1's, and second column are squares of :math:`x`. Then the
    least-squares solution to the equation :math:`Mp=y` gives the coefficients as
    vector :math:`p`.

    ::

        let x = vector([1.0, 2.5, 3.5, 4.0, 5.0, 7.0, 8.5])
        let y = vector([0.3, 1.1, 1.5, 2.0, 3.2, 6.6, 8.6])
        let M = empty<Float64>(x.size(), 2)
        for (i in 0..x.size()) {
            M[i,0] = 1.0
            M[i,1] = pow(x[i], 2.0)
        }
        let p = lstsq(M, y)

    Result: :math:`[0.209258, 0.120139]`

.. _pinv:

.. function:: pinv(A[, atol, rtol])

    :param A: Matrix<Float64>
    :param atol: absolute tolerance
    :param rtol: relative tolerance
    :return: Matrix<Float64>, the Moore-Penrose pseudoinverse of :math:`A`.

    Compute the Moore-Penrose pseudoinverse of :math:`A`.

    First, compute the singular value decomposition :math:`A=USV^T`, then
    take the :math:`T` to be the diagonal matrix that inverts every nonzero
    value on the diagonal of :math:`S`. Here a singular value is determined
    to be nonzero if it is greater than ``atol + max(s) * rtol``. If ``rtol``
    is set to zero, it is considered to be floating point eps multiplied by
    the maximum dimension of :math:`A`.

    Example:

    1. The pseudoinverse of the following matrix :math:`A` is itself:

    .. math::

        \begin{bmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{bmatrix}

    ::

        var A = matrix<Float64>(
            [[1.0, 0.0, 0.0],
             [0.0, 1.0, 0.0],
             [0.0, 0.0, 0.0]]
        )
        let pinvA = pinv(A)

.. _kron:

.. function:: kron(A, B)

    :param T: type parameter, implements ``Number``
    :param A: Matrix<T>
    :param B: Matrix<T>
    :return: Matrix<T>

    Compute the Kronecker product of two matrices.

.. _orthogonalProcrustes:

.. function:: orthogonalProcrustes(A, B)

    :param A: Matrix<Float64>
    :param B: Matrix<Float64>
    :return: (Matrix<Float64>, Float64)

    Compute the solution to the orthogonal Procrustes problem.

    Find the orthogonal matrix :math:`R` that minimizes the Frobenius norm
    of :math:`AR-B`. Let :math:`A^TB=USV^T` be the singular value decomposition
    of :math:`A^TB`. Then :math:`R=UV^T`. The returned scale is the sum of
    singular values in :math:`S`.

    Example:

    1. The following problem has an exact solution. Consider two matrices as follows:

    .. math::

        A = \begin{bmatrix} 2 & 0 & 1 \\ -2 & 0 & 0 \end{bmatrix}

        B = \begin{bmatrix} 1 & 0 & 2 \\ 0 & 0 & -2 \end{bmatrix}

    Then :math:`A` can be transformed to :math:`B` by swapping the first and third
    coordinates. This can be verified as follows:

    ::

        var a = matrix<Float64>(
            [[ 2.0, 0.0, 1.0],
            [-2.0, 0.0, 0.0]]
        )
        var b = matrix<Float64>(
            [[1.0, 0.0,  2.0],
            [0.0, 0.0, -2.0]]
        )
        var (R, sca) = orthogonalProcrustes(a, b)

    Result: sca = 9.0 and

    .. math::

        R = \begin{bmatrix} 0 & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 0 \end{bmatrix}

.. _subspaceAngles:

.. function:: subspaceAngles(A, B)

    :param A: Matrix<Float64>
    :param B: Matrix<Float64>
    :return: Vector<Float64>, the list of angles between subspaces.

    Compute the subspace angles between :math:`A` and :math:`B`. The two
    input matrices should have the same number of rows.

    Example:

    1. The angles between first two columns and last two columns of size-4
    Hadamard matrix should be :math:`\frac{\pi}{2}`.

    ::

        var A = matrix<Float64>(
            [[1.0,  1.0],
             [1.0, -1.0],
             [1.0,  1.0],
             [1.0, -1.0]]
        )
        var B = matrix<Float64>(
            [[ 1.0,  1.0],
             [ 1.0, -1.0],
             [-1.0, -1.0],
             [-1.0,  1.0]]
        )
        let angles = subspaceAngles(A, B)

    Result: :math:`[1.570796, 1.570796]`

    2. The angles between first two columns of size-4 Hadamard matrix and itself
    should be zero.

    ::

        var A = matrix<Float64>(
            [[1.0,  1.0],
             [1.0, -1.0],
             [1.0,  1.0],
             [1.0, -1.0]]
        )
        let angles = subspaceAngles(A, A)

    Result: :math:`[0.0, 0.0]`

.. _bandwidth:

.. function:: bandwidth(A)

    :param A: Matrix<Float64>
    :return: (Int64, Int64), the lower and upper bandwidth.

    Compute the lower and upper bandwidth of :math:`A`. This is the number of
    non-zero subdiagonals below and above the main diagonal in :math:`A`.

.. _issymmetric:

.. function:: issymmetric(A[, atol])

    :param A: Matrix<Float64>
    :param atol: Float64, absolute tolerance. Optional, default to 0.
    :return: Bool

    Return whether the matrix :math:`A` is symmetric up to the given tolerance.

.. _ishermitian:

.. function:: ishermitian(A[, atol])

    :param A: Matrix<Complex64>
    :param atol: Float64, absolute tolerance. Optional, default to 0.
    :return: Bool

    Return whether the matrix :math:`A` is hermitian up to the given tolerance.

.. _eig:

.. function:: eig(A[, right])

    :param A: Matrix<Float64>
    :param right: Bool, whether to find right or left eigenvectors. Default to true.
    :return: (Vector<Complex64>, Matrix<Complex64>)

    Compute eigenvalues and eigenvectors of a matrix.

.. function:: eig(A[, right])

    :param A: Matrix<Float32>
    :param right: Bool, whether to find right or left eigenvectors. Default to true.
    :return: (Vector<Complex32>, Matrix<Complex32>)

.. function:: eig(A[, right])

    :param A: Matrix<Complex64>
    :param right: Bool, whether to find right or left eigenvectors. Default to true.
    :return: (Vector<Complex64>, Matrix<Complex64>)

.. function:: eig(A[, right])

    :param A: Matrix<Complex32>
    :param right: Bool, whether to find right or left eigenvectors. Default to true.
    :return: (Vector<Complex32>, Matrix<Complex32>)

.. _eigvals:

.. function:: eigvals(A)

    :param A: Matrix<Float64>
    :return: Vector<Complex64>

    Compute eigenvalues of a matrix.

.. function:: eigvals(A)

    :param A: Matrix<Float32>
    :return: Vector<Complex32>

.. function:: eigvals(A)

    :param A: Matrix<Complex64>
    :return: Vector<Complex64>

.. function:: eigvals(A)

    :param A: Matrix<Complex32>
    :return: Vector<Complex32>

.. _eigh:

.. _eigvalsh:

.. _eig_banded:

.. _eigvals_banded:

.. _eigh_tridiagonal:

.. _eigvalsh_tridiagonal:

.. _lu:

.. function:: lu(A)

    :param A: Matrix<Float64>
    :return: (Matrix<Float64>, Matrix<Float64>, Matrix<Float64>)

    Compute the LU decomposition :math:`A=PLU`. The three returned matrices
    are :math:`P, L, U`, respectively.

.. _luFactor:

.. function:: luFactor(A)

    :param A: Matrix<Float64>
    :return: (Matrix<Float64>, Vector<Int32>)

    Compute the LU decomposition. The first return value stores both :math:`L`
    and :math:`U`. The second matrix stores the pivot information. The return
    values can be sent to :ref:`luSolve <luSolve>` for equation solving.

.. _luSolve:

.. function:: luSolve(lu, piv, b)

    :param lu: Matrix<Float64>
    :param piv: Vector<Int32>
    :param b: Matrix<Float64>
    :return: Matrix<Float64>

    Solve the equation :math:`Ax=b` using LU decomposition. The input arguments
    should be obtained from :ref:`luFactor <luFactor>`.

.. _svd:

.. function:: svd(A[, full_matrices])

    :param A: Matrix<Float64>
    :param full_matrices: Bool
    :return: (Matrix<Float64>, Vector<Float64>, Matrix<Float64>), the triple :math:`(U,s,V^T)`
        for the singular value decomposition.

    Compute the singular value decomposition :math:`A=USV^T` of :math:`A`.

    Let :math:`A` has dimension :math:`M\times N` and let :math:`K=\min(M,N)`.
    If ``full_matrices`` is true, then both :math:`U` and :math:`V` are unitary,
    with dimensions :math:`M\times M` and :math:`N\times N`, respectively.
    If ``full_matrices`` is false, then :math:`U` has dimension :math:`M\times K`,
    with columns orthonormal, and :math:`V` has dimension :math:`K\times N`, with
    rows orthonormal. The singular values real and non-positive.

.. _svdvals:

.. function:: svdvals(A)

    :param A: Matrix<Float64>
    :return: Vector<Float64>, singular values of the matrix.

    Return the singular values of the matrix :math:`A`.

.. _diagsvd:

.. function:: diagsvd(s, m, n)

    :param s: Vector<Float64>, the singular values
    :param m: Int64, number of rows
    :param n: Int64, number of columns
    :return: Matrix<Float64>, sigma matrix in SVD

    Construct the sigma matrix in SVD from the vector of singular values, as well
    as the dimensions :math:`m` and :math:`n`.

    This is simply an :math:`m\times n` matrix with singular values on the diagonal.

.. _orth:

.. function:: orth(A[, rcond])

    :param A: Matrix<Float64>
    :param rcond: Float64, the relative condition number. Optional, default
        value 0.0 to be explained below.
    :return: Matrix<Float64>, the columns form an orthonormal basis for the
        range of :math:`A`.

    Compute an orthonormal basis for the range of :math:`A`.

    This is done by first taking singular value decomposition :math:`A=USV^T`,
    then take the columns of :math:`U` corresponding to "zero" singular
    values. Singular values ``s`` smaller than ``rcond * max(s)`` are considered
    zero. If ``rcond`` is set to zero, it is considered to be floating point eps
    multiplied by the maximum dimension of :math:`A`.

.. _nullSpace:

.. function:: nullSpace(A[, rcond])

    :param A: Matrix<Float64>
    :param rcond: Float64, the relative condition number. Optional, default
        value 0.0 to be explained below.
    :return: Matrix<Float64>, the columns form an orthonormal basis for the
        null space of :math:`A`.

    Compute an orthonormal basis for the null space of :math:`A`.
    
    This is done by first taking singular value decomposition :math:`A=USV^T`,
    then take the rows of :math:`V` corresponding to "zero" singular
    values. Singular values ``s`` smaller than ``rcond * max(s)`` are considered
    zero. If ``rcond`` is set to zero, it is considered to be floating point eps
    multiplied by the maximum dimension of :math:`A`.
    
.. _cholesky:

.. function:: cholesky(A[, lower])

    :param A: Matrix<Float64>
    :param lower: Bool, whether to compute upper- or lower-triangular Cholesky
        decomposition. Default to false for upper-triangular.
    :return: Matrix<Float64>

    Compute the Cholesky factorization of a symmetric/Hermitian positive-definite
    matrix. If ``lower`` is true, the decomposition is :math:`A=LL^*`, Otherwise
    the decomposition is :math:`A=U^*U`.

.. _cholesky_banded:

.. function:: cholesky_banded(A)

.. _choFactor:

.. function:: choFactor(A[, lower])

    :param A: Matrix<Float64>
    :param lower: Bool, whether to compute upper- or lower-triangular Cholesky
        decomposition. Default to false for upper-triangular.
    :return: Matrix<Float64>

    Compute the Cholesky factorization of a symmetric/Hermitian positive-definite
    matrix. If ``lower`` is true, the decomposition is :math:`A=LL^*`, Otherwise
    the decomposition is :math:`A=U^*U`.

    This function *does not* zero-out the part of the result that is unused. That part
    may contain arbitrary data. Hence the result should only be used as input to
    :ref:`choSolve <choSolve>`.

.. _choSolve:

.. function:: choSolve(C, b, [, lower])

    :param C: Matrix<Float64>, the Cholesky factor obtained from
        :ref:`choFactor <choFactor>`.
    :param b: Matrix<Float64>, right side of the equation.
    :param lower: Bool, whether the Cholesky factor is lower-triangular or
        upper triangular.
    :return: Matrix<Float64>

    Solve equation :math:`Ax=b` using the Cholesky factor :math:`C` of :math:`A`.

.. _cho_solve_banded:

.. function:: cho_solve_banded(a, b)

.. _polar:

.. function:: polar(A)

    :param A: Matrix<Float64>
    :return: (Matrix<Float64>, Matrix<Float64>), the pair of matrices U and P.

    Compute the polar decomposition of a matrix :math:`A=UP`. Suppose :math:`A`
    has dimension :math:`m\times n`, then :math:`U` has dimension :math:`m\times n`
    and :math:`P` has dimension :math:`n\times n`. If :math:`A` is a square matrix,
    then :math:`U` is unitary. If :math:`m > n`, then the columns of :math:`U` are
    orthonormal. If :math:`m < n`, then the rows of :math:`U` are orthonormal. The
    matrix :math:`P` is positive semi-definite. If :math:`A` is nonsingular, then
    :math:`P` is positive definite.

    Let :math:`A=WSV^T` be the singular value decomposition of :math:`A`, then the
    polar decomposition is given by :math:`U=WV^T` and :math:`P=VSV^T`.

    Example:

    1. Compute polar decomposition of the following square matrix.

    .. math::
        
        A = \begin{bmatrix} 1 & -1 \\ 2 & 4 \end{bmatrix}

    ::

        var A = matrix<Float64>([[1.0, -1.0], [2.0, 4.0]])
        var (U, P) = polar(A)

    The result is:

    .. math::

        U = \begin{bmatrix} 0.857493 & -0.514496 \\ 0.514496 & 0.857493 \end{bmatrix}

        P = \begin{bmatrix} 1.886484 & 1.200490 \\ 1.200490 & 3.944467 \end{bmatrix}

    2. Case when the input matrix has :math:`m < n`.

    3. Case when the input matrix has :math:`m > n`.

.. _qr:

.. function:: qr(a)

    :param a: Matrix<Float64>
    :return: (Matrix<Float64>, Matrix<Float64>)

    Compute the QR decomposition :math:`A=QR`, where :math:`Q` is unitary/orthogonal,
    and :math:`R` is upper triangular. The two matrices :math:`Q` and :math:`R` are
    returned.

.. _qrMultiply:

.. function:: qrMultiply(a, c)

    :param a: Matrix<Float64>
    :param c: Matrix<Float64>
    :return: (Matrix<Float64>, Matrix<Float64>)

    Compute the QR decomposition :math:`A=QR`, where :math:`Q` multiplied by
    another matrix :math:`C` is returned. The two returned matrices are :math:`QC` and
    :math:`R`.

.. _qrDelete:

.. _rq:

.. _schur:

.. _expm:

.. _logm:

.. _cosm:

.. _sinm:

.. _tanm:

.. _coshm:

.. _sinhm:

.. _tanhm:

.. _signm:

.. _sqrtm:

.. _vander:

.. _block_diag:

.. _circulant:

.. _companion:

.. _convolution_matrix:

.. _dft:

.. _fiedler:

.. _hadamard:

.. _hankel:

.. _helmert:

.. _hilbert:

.. _leslie:

.. _pascal:

.. _toeplitz:
