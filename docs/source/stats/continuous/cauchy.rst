Cauchy distribution
===================

A Cauchy continuous random variable.

Notes
-----

The probability density function for `cauchy` is:

.. math::

    f(x, \alpha, \beta) = \frac{\beta}{\pi [\beta^2 + (x-\alpha)^2]}\quad\beta > 0

for a real number :math:`x`.


Examples
--------


Methods
-------

========================================================  =================================
Method                                                    Description
========================================================  =================================
cauchyPDF(x: Float64, a: Float64, b: Float64): Float64    Probability density function.
cauchyCDF(x: Float64, a: Float64, b: Float64): Float64    Cumulative distribution function.
cauchySample(r: Random, a: Float64, b: Float64): Float64  Random variates.
========================================================  =================================
