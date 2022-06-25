Fatigue-life distribution
=========================

The probability density function for the `fatigue-life distribution` is:

.. math::

    f(x, c) = \frac{x+1}{2c\sqrt{2\pi x^3}} \exp(-\frac{(x-1)^2}{2x c^2})

where :math:`x \ge 0, c > 0`.

The cumulative distribution function is:

.. math::

    F(x, c) = {\rm NormCDF}(\frac{1}{c}(\sqrt{x} - \frac{1}{\sqrt{x}}))

where NormCDF is the cumulative density function of the standard normal distribution.

The following plots show the pdf and cdf:

.. image:: ../../../../tests/imgs/stats/continuous/fatiguelife/fatiguelifepdf.png
    :align: center
    :width: 480

.. image:: ../../../../tests/imgs/stats/continuous/fatiguelife/fatiguelifecdf.png
    :align: center
    :width: 480
