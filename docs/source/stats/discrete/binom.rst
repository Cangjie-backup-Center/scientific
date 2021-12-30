Binomial distribution
=====================

A binom discrete random variable.



Notes
-----

The probability mass function for `binomial distribution` is:

.. math::

    f(k) = \binom{n}{k} p^k (1-p)^{n-k}

for :math:`k \in \{0, 1, \dots, n\}` and :math:`0 \leq p \leq 1`.


Examples
--------



Methods
-------

=================================================== =================================
Method                                              Description
=================================================== =================================
binomPDF(k: Int64, n: Int64, p: Float64): Float64   Probability density function.
binomCDF(x: Int64, n: Int64, p: Float64): Float64   Cumulative distribution function.
binomSample(m: Random, p: Float64, n: Int64): Int64 Random variates.
=================================================== =================================
