Uniform distribution
====================

A uniform continuous random variable.



Notes
-----

The probability density function for `uniform distribution` is:

.. math::
    
    f(x)=\left\{\begin{matrix}
        \frac{1}{b-a} & \mbox{if } a\leq x\leq b \\
        0             & \mbox{otherwise}
        \end{matrix}\right.

Examples
--------



Methods
-------

==================================================================== =================================
Method                                                               Description
==================================================================== =================================
uniformSample(m: Random): Float64                                             Random variates.
nextUniformFloat64(m: Random, start: Float64, end: Float64): Float64 Random variates between start, end.
==================================================================== =================================
