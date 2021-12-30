Log normal distribution
=======================

A log normal continuous random variable.


Notes
-----

The probability density function for `log normal distribution` is:

.. math::

    f(x)=\left\{\begin{matrix}
        \frac{1}{x\sqrt{2\pi}\sigma }\exp\left ( - \frac{(\ln x-\mu )^{2}}{2\sigma ^{2}} \right ) & \mbox{if } x > 0\\ 
        0 & \mbox{if } x \le 0
        \end{matrix}\right.

for a real number :math:`x` and :math:`\sigma > 0`.


Examples
--------


Methods
-------

================================================================= =================================
Method                                                            Description
================================================================= =================================
lognormalPDF(x: Float64, sigma: Float64, mu: Float64): Float64    Probability density function.
lognormmalSample(m: Random, sigma: Float64, mu: Float64): Float64 Random variates.
================================================================= =================================
