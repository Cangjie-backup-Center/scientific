Chisq distribution
==================

A chisq continuous random variable.


Notes
-----

The probability density function for `chisq distribution` is:

.. math::

    f(x, k) = \frac{1}{2^{k/2} \Gamma \left( k/2 \right)}
           x^{k/2-1} \exp \left( -x/2 \right)

for :math:`x > 1` and :math:`k > 0` (degrees of freedom)

Examples
--------


Methods
-------

==================================================== =================================
Method                                               Description
==================================================== =================================
chisqPDF(df: Float64, rval: Float64): Float64        Probability density function.
chisqCDF(df: Float64, rval: Float64): Float64        Cumulative distribution function.
chisqPPF(df: Float64, p: Float64): Float64           Percent point function.
chisqSample(df: Float32): Float32                    Random variates.
==================================================== =================================
