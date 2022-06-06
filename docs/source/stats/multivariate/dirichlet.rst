Dirichlet distribution
======================

A Dirichlet random variable.


Notes
-----

The probability density function for `dirichlet distribution` is:

.. math::

    f(x) = \frac{1}{B(\alpha )} \prod_{i=1}^{K}x_{i}^{\alpha _{i}-1} 

where 

.. math::
    B(\alpha )=\frac{  {\textstyle \prod_{i=1}^{K} \Gamma(\alpha_i)}  }{\Gamma ({\textstyle \sum_{i=1}^{K}\alpha _i})} 

and :math:`\sum_{i=1}^{K} x_i=1`, :math:`0<x_{i}<1`; :math:`\alpha =(\alpha_1, ...,\alpha _K)`, :math:`\alpha_{i}> 0` 
where :math:`K` is the dimension of the space where :math:`x` takes values.. 

Examples
--------
::

    let x = Vector.fromList([0.2, 0.2, 0.6])
    let alpha = Vector.fromList([0.4, 5.0, 15.0])
    dirichletLogPDF(x, alpha)

::

Methods
-------

======================================================================================================= =================================
Method                                                                                                  Description
======================================================================================================= =================================
dirichletLogPDF(x: Vector<Float64>, alpha: Vector<Float64>): Float64                                    Log of Probability density function of the Dirichlet distribution.
dirichletPDF(x: Vector<Float64>, alpha: Vector<Float64>): Float64                                       Probability density function of the Dirichlet distribution.
dirichletMean(alpha: Vector<Float64>): Vector<Float64>                                                  The mean of the Dirichlet distribution.
dirichletVar(alpha: Vector<Float64>): Vector<Float64>                                                   The variance of the Dirichlet distribution.
======================================================================================================= =================================
