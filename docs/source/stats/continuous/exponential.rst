Exponential distribution
========================

Notes
-----

The probability density function for `exponential` is:

.. math::

    f(x, \lambda) = \lambda\exp(-\lambda x)

for :math:`x \ge 0`, :math:`\lambda > 0`.



Examples
--------



Methods
-------

=================================================================== =================================
Method                                                              Description
=================================================================== =================================
exponentialPDF(x: Float64, lambda: Float64): Float64                Probability density function.
exponentialCDF(x: Float64, lambda: Float64): Float64                Cumulative distribution function.
exponentialCDF(x1: Float64, x2: Float64,  lambda: Float64): Float64 Cumulative distribution function between x1, x2.
exponentialSample(lambda: Float64): Float64                         Random variates.
=================================================================== =================================
