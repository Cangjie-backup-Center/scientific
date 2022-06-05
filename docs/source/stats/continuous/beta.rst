Beta distribution
=================

A beta continuous random variable.


Notes
-----

The probability density function for `beta distribution` is:

.. math::

    f(x, a, b) = \frac{\Gamma(a+b) x^{a-1} (1-x)^{b-1}}
                      {\Gamma(a) \Gamma(b)}

for :math:`0 \le x \le 1`, :math:`a > 0`, :math:`b > 0`, where :math:`\Gamma`
is the gamma function.

See also: https://docs.scipy.org/doc//scipy/reference/generated/scipy.stats.beta.html

Examples
--------



Methods
-------

======================== =================================
Method                             Description
======================== =================================
betaPDF_ (x, a, b)       Probability density function.
betaCDF_ (x, a, b)       Cumulative distribution function.
betaPPF_ (p, a, b)       Percent point function.
betaSample_ (a, b)       Sampling function.
======================== =================================

Description
-----------

.. _betaPDF:

.. function:: betaPDF(x, a, b)

    :module: stats.continuous
    :param x: Float64, :math:`0 \le x \le 1`
    :param a: Float64, shape parameter, :math:`a > 0`
    :param b: Float64, shape parameter, :math:`b > 0`
    :return: Float64

    Compute the probability density function of beta distribution with shape parameter
    ``a`` and ``b`` at the point ``x``.

.. _betaCDF:

.. function:: betaCDF(x, a, b)

    :module: stats.continuous
    :param x: Float64, :math:`0 \le x \le 1`
    :param a: Float64, shape parameter, :math:`a > 0`
    :param b: Float64, shape parameter, :math:`b > 0`
    :return: Float64

    Compute the cumulative distribution function of beta distribution with shape
    parameter ``a`` and ``b`` at point ``x``.

.. _betaPPF:

.. function:: betaPPF(p, a, b)

    :module: stats.continuous
    :param p: Float64, probability, :math:`0 \le p \le 1`
    :param a: Float64, shape parameter, :math:`a > 0`
    :param b: Float64, shape parameter, :math:`b > 0`
    :return: Float64

    Compute the percent point function of beta distribution with shape parameter
    ``a`` and ``b`` for probability ``p``.

.. _betaSample:

.. function:: betaSample(a, b)

    :module: stats.continuous
    :param a: Float32, shape parameter, :math:`a > 0`
    :param b: Float32, shape parameter, :math:`b > 0`
    :return: Float32

    Sampling from beta distribution with shape paramter ``a`` and ``b``.
