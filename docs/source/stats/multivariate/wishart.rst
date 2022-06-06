Wishart distribution
======================

A Wishart random variable.


Notes
-----

The Wishart distribution is often denoted:

.. math::

    W_p(\nu , \Sigma )

where :math:`\nu` is the degrees of freedom and :math:`\Sigma` is the :math:`p \times p` scale matrix, and 
:math:`scale` must be a symmetric positive definite matrix.

if :math:`S \sim W_p(\nu , \Sigma )`, its PDF is given by:

.. math::

    f(S) = \frac{|S|^{\frac{\nu -p-1}{2} }}{2^{\frac{\nu p}{2}} |\Sigma|^{\frac{\nu}{2} \Gamma _p(\frac{\nu}{2} )}}
    exp(-tr(\Sigma^{-1}S)/2) 

if :math:`S \sim W_p(\nu , \Sigma )`, then :math:`S^{-1} \sim W^{-1}_{p}(\nu , \Sigma^{-1} )` (inverse Wishart). and 
the Wishart distribution :math:`W_1(\nu , 1)` collapses to the :math:`\chi ^{2}(\nu)` distribution.


Examples
--------
::

    let x = Vector.fromList([0.24197072, 0.2186801, 0.17771369, 0.1375705])
    let res = wishartLogPDF(x, 3, 1.0)

::

Methods
-------

======================================================================================================= =================================
Method                                                                                                  Description
======================================================================================================= =================================
wishartLogPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64                             Log of Probability density function of the Wishart distribution.
wishartPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64                                Probability density function.
wishartLogPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64>                             Log of Probability density function of the Wishart distribution.
wishartPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64>                                Probability density function.
======================================================================================================= =================================
