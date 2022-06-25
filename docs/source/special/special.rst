Special functions
=================

Computation of special functions.

Methods
-------

================================== =================================
Method                             Description
================================== =================================
besselJ_ (x, n)                    Bessel function of the first kind :math:`J_n(x)`
================================== =================================

Description
-----------

.. _besselJ:

.. function:: besselJ(x, n)

    :param x: Float64
    :param n: Int64, order of Bessel function
    :return: Float64

    Compute Bessel function of the first kind. They are defined as solutions
    to the Bessel differential equation:

    .. math::

        x^2\frac{d^2y}{dx^2} + x\frac{dy}{dx} + (x^2-n^2)y = 0

    The functions are plotted as follows.

    .. image:: ../../../tests/imgs/special/besselj.png
        :align: center
        :width: 480

    Reference: https://mathworld.wolfram.com/BesselFunctionoftheFirstKind.html
