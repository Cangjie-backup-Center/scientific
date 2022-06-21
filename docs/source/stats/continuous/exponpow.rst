Exponential power distribution
==============================

The probability density function for the `exponential power distribution` is

.. math::

    f(x,b) = bx^{b-1}\exp(1+x^b-\exp(x^b))

for :math:`x\ge 0, b>0`. Here :math:`b` is a shape parameter.

The cumulative distribution function is

.. math::

    F(x,b) = 1-\exp(1-\exp(x^k))

The following plots shown the pdf and cdf:

.. image:: ../../../../tests/imgs/stats/continuous/exponpow/exponpowpdf.svg

.. image:: ../../../../tests/imgs/stats/continuous/exponpow/exponpowcdf.svg
