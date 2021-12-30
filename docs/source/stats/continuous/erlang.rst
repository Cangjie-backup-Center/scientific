Erlang distribution
===================

Notes
-----

The probability density function for `Erlang distribution` is:

.. math::
    f(x)=\left\{\begin{matrix}
    \frac{\beta ^{-m}x^{m-1}}{(m-1)!}e^{-\frac{x}{\beta }} & \mbox{if } x\ge 0,\beta > 0\\ 
    0 & \mbox{if } x < 0
    \end{matrix}\right.

The mean of the Erlang distribution is :math:`m\beta`, the variance is :math:`m\beta^2`,
obviously, when :math:`m = 1`, this is the probability density function of the
exponential distribution with parameter :math:`\beta`.


Examples
--------



Methods
-------

=========================================================== =================================
Method                                                      Description
=========================================================== =================================
erlangPDF(x: Float64, m: Float64, beta: Float64): Float64   Probability density function.
erlangSample(r: Random, m: Float64, beta: Float64): Float64 Random variates.
=========================================================== =================================
