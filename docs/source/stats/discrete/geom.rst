Geometric distribution
======================

A geom discrete random variable.


Notes
-----

The probability mass function for `geometric distribution` is:

.. math::
    
    f(k) = (1-p)^{k-1} p

for :math:`k \ge 1` and :math:`0 \leq p \leq 1`.


Examples
--------



Methods
-------

======================================== =================================
Method                                   Description
======================================== =================================
geomPDF(p: Float64, x: Int64): Float64   Probability density function.
geomCDF(p: Float64, x: Int64): Float64   Cumulative distribution function.
geomSample(m: Random, p: Float64): Int64 Random variates.
======================================== =================================
