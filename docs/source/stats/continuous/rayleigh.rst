Rayleigh distribution
=====================

A rayleigh continuous random variable.


Notes
-----

The probability density function for `rayleigh distribution` is:

.. math::

    f(x, \sigma) = \frac{x}{\sigma ^{2} }e^{-x^{2}/2\sigma ^{2}} \quad \mbox{when } x > 0

for a real number :math:`x > 0`, and :math:`\sigma > 0`.


Examples
--------



Methods
-------

================================================== =================================
Method                                             Description
================================================== =================================
rayleighPDF(x: Float64, sigma: Float64): Float64   Probability density function.
rayleighSample(r: Random, sigma: Float64): Float64 Random variates.
================================================== =================================
