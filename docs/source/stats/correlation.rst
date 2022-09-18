Correlation functions
=====================

This module provides various functions for estimating correlation between
two or more sets of data.

Methods
-------

================================== ===========
Method                             Description
================================== ===========
f_oneway_                          Perform one-way ANOVA
pearsonr_ (x, y)                   Pearson correlation coefficient
spearmanr_ (x, y, alternative)     Spearman correlation coefficient
kendalltau_ (x, y, alternative)    Kendall's tau coefficient
pointbiserialr_ (x, y)             Point biserial correlation
linregress_ (x, y, alternative)    Linear regression with coefficient
================================== ===========

Description
-----------

.. _f_oneway:

.. _pearsonr:

.. function:: pearsonr(x, y)

    :module: stats.correlation
    :param T: type parameter, implements Float
    :param x: Vector<T>
    :param y: Vector<T>

    Estimate correlation between two sets of data.

    Example:
    
    1. Compute Pearson correlation coefficient on hand-picked input.

    ::

        let (r, prob) = pearsonr(
            vector([1.0, 2.0, 3.0, 4.0, 5.0]),
            vector([10.0, 9.0, 2.5, 6.0, 4.0])
        )

    Result: r = :math:`-0.7426106572325057`, prob = :math:`0.1505558088534455`.

    2. Compute Pearson correlation coefficient on generated data according
    to equation :math:`y = x + e`.

    ::

        let r = Random(2)
        let s: Float64 = 0.5
        let x = randn(r, 500, 0.0, 1.0)
        let e = randn(r, 500, 0.0, 0.5)
        let y = x + e
        let (pr, prob) = pearsonr(x, y)

    Result: r = :math:`0.894537`, prob = :math:`0.0`.

.. _spearmanr:

.. _kendalltau:

.. _pointbiserialr:

.. _linregress:
