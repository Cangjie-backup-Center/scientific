Multivariate normal distribution
=====================================

A multivariate normal random variable.


Notes
-----

The probability density function for multivariate_normal is

.. math::

    f(x)=\frac{1}{\sqrt{(2\pi)^{k}det\Sigma}} exp(-\frac{1}{2}(x-\mu)^{T}\Sigma^{-1}(x-\mu) ) 

where :math:`\mu` is the mean, :math:`\Sigma` the covariance matrix, and :math:`k` is the dimension of the space 
where :math:`x` takes values.


Examples
--------
::

    let x = Vector.fromList([0.24197072, 0.2186801, 0.17771369, 0.1375705])
    let res = wishartLogPDF(x, 3, 1.0)

::

Methods
-------

======================================================================================================= =================================
Method                                                                                                  Description
======================================================================================================= =================================
multiNormLogPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64               Log of Probability density function of the multivariate normal distribution.
multiNormPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64                  Probability density function.
multiNormSample(r: Random, mean: Vector<Float64>, cov: Matrix<Float64>): Vector<Float64>                Draw random samples from a multivariate normal distribution.
======================================================================================================= =================================
