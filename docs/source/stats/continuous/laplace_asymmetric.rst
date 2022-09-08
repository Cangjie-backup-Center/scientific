Asymmetric Laplace distribution
===============================
The probability density function for the `asymmetric Laplace distribution` is:

if :math:`x \ge 0`:

.. math::

    f(x, k) &= \frac{1}{k+k^{-1}}\exp(-xk),

else if :math:`x < 0`:

.. math::

    f(x, k) &= \frac{1}{k+k^{-1}}\exp(x/k),

where :math:`x > 0` and :math:`a > 0`.

The following plots show the pdf and cdf:

.. image:: ../../../../tests/imgs/stats/continuous/laplace_asymmetric/laplace_asymmetricpdf.png
    :align: center
    :width: 480

.. image:: ../../../../tests/imgs/stats/continuous/laplace_asymmetric/laplace_asymmetriccdf.png
    :align: center
    :width: 480