Inverse Wishart distribution
============================

A inverse Wishart random variable.


Notes
-----

The inverse Wishart distribution is often denoted:

.. math::

    W^{-1}_{p}(\nu , \Psi  )

where :math:`\nu` is the degrees of freedom and :math:`\Psi ` is the :math:`p \times p` scale matrix, and 
:math:`scale` must be a symmetric positive definite matrix.

if :math:`S \sim W^{-1}_{p}(\nu , \Sigma )`, its PDF is given by:

.. math::

    f(S)=\frac{|\Sigma|^{\frac{\nu}{2} }}{2^{\frac{\nu p}{2}} |S|^{\frac{\nu + p +1}{2}} \Gamma_{p}(\frac{\nu}{2} )}
    \exp(-\operatorname{tr}(\Sigma S^{-1})/2) 

if :math:`S \sim W^{-1}_p(\nu , \Psi )`, then :math:`S^{-1} \sim W_{p}(\nu , \Psi ^{-1} )` (Wishart). and 
the inverse Wishart distribution :math:`W_1(\nu , 1)` collapses to to the inverse Gamma distribution with parameters 
shape :math:`= \frac{\nu }{2}` and scale :math:`= \frac{1 }{2}`.


Examples
--------
::

    let x = vector([0.24197072, 0.2186801, 0.17771369, 0.1375705])
    let res = invwishartLogPDF(x, 6, 1.0)
