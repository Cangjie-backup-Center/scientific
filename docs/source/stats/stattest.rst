Statistical tests
=================

This module contains various statistical tests.

Methods
-------

================================================= ===========
Method                                            Description
================================================= ===========
chisquare_ (f_obs[, f_exp, ddof]                  Chi-square test
power_divergence_ (f_obs[, f_exp, ddof, method])  Cressie-Read power divergence test
rankdata_ (a[, method])                           Compute rank in data
tiecorrect_ (a)                                   Compute adjustment due to ties
================================================= ===========

Description
-----------

.. _chisquare:

.. function:: chisquare(f_obs[, f_exp, ddof])

    :module: stats.stattest
    :param f_obs: Vector<Float64>, observed frequencies
    :param f_exp: Vector<Float64>, expected frequencies, optional, default to uniform distribution
    :param ddof: Int64, difference in degree of freedom
    :return: (Float64, Float64), statistics and goodness-of-fit

    Perform the chi-square test.

    Example:

    1. Simple chi-square test, with expected frequency set to uniform.

    ::

        let (stat, prob) = chisquare(
            Vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0])
        )

    Result: stat = :math:`2.0`, prob = :math:`0.84914503608460956`.

    2. Test with both observed and expected frequencies.

    ::

        let (stat, prob) = chisquare(
            Vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            Vector<Float64>([16.0, 16.0, 16.0, 16.0, 16.0, 8.0])
        )

    Result: stat = :math:`3.5`, prob = :math:`0.62338762774958223`.

    3. Test with custom degree of freedom.

    ::

        let (stat, prob) = chisquare(
            Vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]), ddof:1
        )

    Result: stat = :math:`2.0`, prob = :math:`0.73575888234288467`.

.. _power_divergence:

.. function:: power_divergence(f_obs[, f_exp, ddof, method])

    :module: stats.stattest
    :param f_obs: Vector<Float64>, observed frequencies
    :param f_exp: Vector<Float64>, expected frequencies, optional, default to uniform distribution
    :param ddof: Int64, difference in degree of freedom
    :param method: String, see below
    :return: (Float64, Float64), statistics and goodness-of-fit

    Perform the Cressie-Read power divergence test.

    Example:

    1. Test log-likelihood with expected frequency set to uniform.

    ::

        let (stat, prob) = power_divergence(
            Vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            method:"log-likelihood"
        )

    Result: stat = :math:`2.006573162632538`, prob = :math:`0.84823476779463769`.

    2. Test log-likelihood with expected frequencies.

    ::

        let (stat, prob) = power_divergence(
            Vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            Vector<Float64>([16.0, 16.0, 16.0, 16.0, 16.0, 8.0]),
            method:"log-likelihood"
        )

    Result: stat = :math:`3.3281031458963746`, prob = :math:`0.6495419288047497`.

.. _rankdata:

.. function:: rankdata(a[, method])

    :module: stat.stattest
    :param T: type parameter, implements Real, Comparable, Hashable.
    :param a: Vector<T>
    :param method: String, see below
    :return: Vector<Float64>, rank of each element in ``a``.

    Compute rank of each element in a vector.

    Example:

    1. Result on a simple vector according to each method.

    ::

        let a1 = Vector<Int64>([0, 2, 3, 2])
        let r1 = rankdata(a1)
        let r2 = rankdata(a1, method: "min")
        let r3 = rankdata(a1, method: "max")
        let r4 = rankdata(a1, method: "dense")
        let r5 = rankdata(a1, method: "ordinal")

    Result:
    
    * r1 = :math:`[1.0, 2.5, 4.0, 2.5]`.
    * r2 = :math:`[1.0, 2.0, 4.0, 2.0]`.
    * r3 = :math:`[1.0, 3.0, 4.0, 3.0]`.
    * r4 = :math:`[1.0, 2.0, 3.0, 2.0]`.
    * r5 = :math:`[1.0, 2.0, 4.0, 3.0]`.

.. _tiecorrect:

.. function:: tiecorrect(a)

    :module: stat.stattest
    :param a: Vector<Float64>, ranks returned by function ``rankdata``.
    :return: Adjustment due to ties

    Example:

    ::

        let a1 = Vector<Float64>([1.0, 2.5, 2.5, 4.0])
        tie_correct(a1)

    Result: :math:`0.9`.

    ::

        let a2 = Vector<Int64>([1, 3, 2, 4, 5, 7, 2, 8, 4])
        let r2 = rankdata(a2)
        tie_correct(r2)

    Result: :math:`0.9833333333333333`.
