Matrix normal distribution
=============================

A matrix normal random variable.


Notes
-----

The :math:`mean` keyword specifies the mean. The :math:`rowcov` keyword specifies the among-row covariance matrix. 
The :math:`colcov` keyword specifies the among-column covariance matrix.

The covariance matrices specified by rowcov and colcov must be (symmetric) positive definite. If the samples in :math:`X`
are :math:`m \times n`, then :math:`rowcov` must be :math:`m \times m` and :math:`colcov` must be :math:`n \times n`. 
:math:`mean` must be the same shape as :math:`X`.


its PDF is given by:

.. math::

    f(X)=(2\pi)^{-\frac{mn}{2}}|U|^{-\frac{n}{2}}|V|^{-\frac{m}{2}}exp(-\frac{1}{2}tr[U^{-1}(X-M)V^{-1}(X-M)^{T}])

where :math:`M` is the mean, :math:`U` the among-row covariance matrix, :math:`V` the among-column covariance matrix.


Examples
--------
::

    let x = Matrix.fromMatrix([[0.1, 1.1], [2.1, 3.1], [4.1, 5.1]])
    let mean = Matrix.fromMatrix([[0.0, 1.0], [2.0, 3.0], [4.0, 5.0]])
    let u = diag(Vector.fromList([1.0, 2.0, 3.0]))
    let v = diag(Vector.fromList([0.3, 0.3]))
    let res = matrixNormalPDF(x, mean, u, v)

::

Methods
-------

======================================================================================================================= =================================
Method                                                                                                                  Description
======================================================================================================================= =================================
matrixNormLogPDF(x: Matrix<Float64>, mean: Matrix<Float64>, rowcov: Matrix<Float64>, colcov: Matrix<Float64>): Float64  Log of Probability density function of the matrix normal distribution.
matrixNormPDF(x: Matrix<Float64>, mean: Matrix<Float64>, rowcov: Matrix<Float64>, colcov: Matrix<Float64>): Float64     Probability density function.
======================================================================================================================= =================================
