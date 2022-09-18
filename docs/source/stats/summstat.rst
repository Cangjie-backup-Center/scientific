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
describe_ (a)                      Collection of summary statistics
mode_ (a)                          Mode
gmean_ (a[, b])                    Geometric mean
hmean_ (a[, b])                    Harmonic mean
tmean_ (a[, limits, inclusive])    Trimmed mean
moment_ (a, K)                     nth moment
kstat_ (a, k)                      nth k-statistic
kstatvar_ (a, k)                   Unbiased estimator for variance of k-statistic
tmin_ (a[, lowerlimit, inclusive]) Trimmed minimum
tmax_ (a[, upperlimit, inclusive]) Trimmed maximum
tvar_ (a[, limits, inclusive])     Trimmed variance
tstd_ (a[, limits, inclusive])     Trimmed standard deviation
tsem_ (a[, limits, inclusive])     Trimmed standard error of the mean
variation_ (a[, ddof])             Coefficient of variation
skew_ (a)                          Skewness
kurtosis_ (a)                      Kurtosis
percentile_ (a, percent)           Percentile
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

.. function:: variance(a[, ddof])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param ddof: Int64, optional, default to 0

    Compute the variance of a vector.

.. _std:

.. function:: std(a[, ddof])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param ddof: Int64, optional, default to 0

    Compute the standard deviation of a vector.

.. _covariance:

.. function:: covariance(a, b)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param b: Vector<T>

    Compute the covariance between two vectors.

.. _describe:

.. function:: describe(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: DescribeResult<T>

    Return a collection of summary statistics.

.. _mode:

.. function:: mode(a)

    :module: stats.summary
    :param T: type parameter, implements Number, Hashable
    :param a: Vector<T>
    :return: (T, Int64)

    Return a value that appears most frequently in ``a``, together with its
    number of repetition.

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

        gmean(vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0]))

    Result: :math:`3.3800151591412964`

.. function:: gmean(a, b)

    :module: stats.summary
    :param a: Vector<Float64>
    :param b: Vector<Float64>
    :return: Float64

    Compute the weighted geometric mean of a vector.

    Example: compute weighted geometric mean.

    ::

        let weight = vector([3.0, 1.0, 3.0])
        gmean(vector([1.0, 4.0, 7.0]), weight)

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

        hmean(vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0]))

    Result: :math:`2.6997245179063363`

.. _tmean:

.. function:: tmean(a[, limits, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param limits: Array<T>, upper and lower limits
    :param inclusive: Array<Bool>, whether the limits are inclusive
    :return T:

    Compute the trimmed mean of a vector.

.. _moment:

.. function:: moment(a, k)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param k: Int64
    :return: T

    Compute the :math:`k`-th moment of a vector.

.. _kstat:

.. function:: kstat(a, k)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param k: Int64
    :return: T

    Compute the :math:`k`-th statistic of a vector.

.. _kstatvar:

.. function:: kstatvar(a, k)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param k: Int64
    :return: T

    Compute the *unbiased estimator* for the variance of the :math:`k`-th statistic
    of a vector.

.. _tmin:

.. function:: tmin(a[, lowerlimit, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param lowerlimit: T
    :param inclusive: Bool
    :return: T

    Compute the trimmed minimum of a vector.

.. _tmax:

.. function:: tmax(a[, upperlimit, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param upperlimit: T
    :param inclusive: Bool
    :return: T

    Compute the trimmed maximum of a vector.

.. _tvar:

.. function:: tvar(a[, limits, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param limits: Array<T>
    :param inclusive: Array<Bool>
    :return: T

    Compute the trimmed variance of a vector.

.. _tstd:

.. function:: tstd(a[, limits, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param limits: Array<T>
    :param inclusive: Array<Bool>
    :return: T

    Compute the trimmed sample standard deviation of a vector.

.. _tsem:

.. function:: tsem(a[, limits, inclusive])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param limits: Array<T>
    :param inclusive: Array<Bool>
    :return: T

    Compute the trimmed standard error of the mean of a vector.

.. _variation:

.. function:: variation(a[, ddof])

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param ddof: Int64, optional, default to 0
    :return: T

    Compute the variation (standard deviation divided by the mean) of a vector.

.. _skew:

.. function:: skew(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: T

    Compute the skewness of a vector.

.. _kurtosis:

.. function:: kurtosis(a)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :return: T

    Compute the kurtosis of a vector.

.. _percentile:

.. function:: percentile(a, percent)

    :module: stats.summary
    :param T: type parameter, implements Float
    :param a: Vector<T>
    :param percent: T
    :return: T

    Compute the value in a vector at the given percentile.
