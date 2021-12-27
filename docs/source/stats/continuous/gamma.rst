Gamma distribution
==================

A gamma continuous random variable.


Notes
-----

The probability density function for `gamma distribution` is:

.. math::

    f(x, \alpha, \beta) = \frac{\beta^\alpha x^{\alpha-1}e^{-\beta x}}
                          {\Gamma(\alpha)}

for :math:`\alpha > 0`, :math:`\beta > 0`, :math:`x > 0`, where :math:`\Gamma` is the gamma function.


Examples
--------



Methods
-------

=================================================================== =================================
Method                                                              Description
=================================================================== =================================
gammaPDF(x: Float64, alpha: Float64, beta: Float64): Float64        Probability density function.
gammaCDF(x: Float64, alpha: Float64, beta: Float64): Float64        Cumulative distribution function.
gammaPPF(p: Float64, alpha: Float64, beta: Float64): Float64        Percent point function.
gammaSample(alpha: Float32, beta: Float32): Float32                 Random variates.
=================================================================== =================================
