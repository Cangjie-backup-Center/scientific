Poisson distribution
====================

A poisson discrete random variable.


Notes
-----

The probability mass function for `poisson distribution` is:

.. math::

    f(k) = \exp(-\mu) \frac{\mu^k}{k!}

for :math:`k \ge 0`.


Examples
--------


Methods
-------

============================================== =================================
Method                                         Description
============================================== =================================
poissonPDF(lambda: Float64, x: Int64): Float64 Probability density function.
poissonCDF(lambda: Float64, x: Int64): Float64 Cumulative distribution function.
poissonSample(m: Random, k: Float64): Int64    Random variates.
============================================== =================================
