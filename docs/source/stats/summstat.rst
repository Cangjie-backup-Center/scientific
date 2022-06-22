Summary statistics
==================

This module provides various summary statistics functions, such as mean, variance,
skew, kurtosis, etc, as well as order statistics functions, such as median and
percentile.

Methods
-------

================================== ===========
Method                             Description
================================== ===========
mean_ (a)                          Mean
variance_ (a[, ddof])              Variance
std_ (a[, ddof])                   Standard deviation
covariance_ (a, b)                 Covariance
gmean_ (a[, b])                    Geometric mean
hmean_ (a[, b])                    Harmonic mean
tmean(a[, limits, inclusive])      Trimmed mean
moment(a, K)                       nth moment
kstat(a, k)                        nth k-statistic
kstatvar(a, k)                     Unbiased estimator for variance of k-statistic
tmin(a[, lowerlimit, inclusive])   Trimmed minimum
tmax(a[, upperlimit, inclusive])   Trimmed maximum
tvar(a[, limits, inclusive])       Trimmed variance
tstd(a[, limits, inclusive])       Trimmed standard deviation
tsem(a[, limits, inclusive])       Trimmed standard error of the mean
variation(a[, ddof])               Coefficient of variation
skew(a)                            Skewness
kurtosis(a)                        Kurtosis
middle(a, begin, end)              Median
percentile(a, percent)             Percentile
================================== ===========

Description
-----------

.. _mean:

.. function:: mean(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: T

    Compute the mean (average) of a vector.

.. _variance:

.. _std:

.. _covariance:

.. _gmean:

.. function:: gmean(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: T

    Compute the geometric mean of a vector. The geometric mean of
    :math:`x_1,x_2,\dots,x_n` is :math:`(x_1x_2\cdots x_n)^{1/n}`.

    Example: compute geometric mean of numbers from 1 to 7.

    ::

        gmean(Vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0]))

    Result: :math:`3.3800151591412964`

.. function::noindex:: gmean(a, b)

    :module: stats.summary
    :param a: Vector<Float64>
    :param b: Vector<Float64>
    :return: Float64

    Compute the weighted geometric mean of a vector.

    Example: compute weighted geometric mean.

    ::

        let weight = Vector([3.0, 1.0, 3.0])
        gmean(Vector([1.0, 4.0, 7.0]), weight)

    Result: :math:`2.80668351922014`

.. _hmean:

.. function:: hmean(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: T

    Compute the harmonic mean of a vector.

    Example: compute harmonic mean of numbers from 1 to 7.

    ::

        hmean(Vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0]))

    Result: :math:`2.6997245179063363`

.. _tmean:

.. _moment:

.. _kstat:

.. _kstatvar:

.. _tmin:

.. _tmax:

.. _tvar:

.. _tstd:

.. _tsem:

.. _variation:

.. _skew:

.. _kurtosis:

.. _middle:

.. _percentile:
