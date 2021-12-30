Laplace distribution
====================

A laplace continuous random variable.


Notes
-----

The probability density function for `laplace distribution` is:

.. math::
    
    f(x, \lambda, \mu) = \frac{1}{2\lambda} \exp\left(-\frac{|x - \mu|}{\lambda}\right)

for a real number :math:`x`, and :math:`\lambda > 0` and :math:`\mu > 0`.



Examples
--------



Methods
-------

=============================================================== =================================
Method                                                          Description
=============================================================== =================================
laplacePDF(x: Float64, lambda: Float64, mu: Float64): Float64   Probability density function.
laplaceCDF(x: Float64, lambda: Float64, mu: Float64): Float64   Cumulative distribution function.
laplaceSample(r: Random, lambda: Float64, mu: Float64): Float64 Random variates.
=============================================================== =================================
