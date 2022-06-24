Histograms
==========

Plot histograms of a data set, used for visualizing the distribution of
the data.

The examples correspond to
https://alandefreitas.github.io/matplotplusplus/plot-types/data-distribution/histogram/.

Examples
--------

1. A simple histogram.

::
    
    var m: Random = Random(0)
    let x = randn(m, 10000, 0.0, 1.0)
    var h1 = hist(x)

Result:

.. image:: ../../../tests/imgs/histogram/histogram_1.png
    :align: center
    :width: 360

2. Comparison of different binning algorithms.

::

    var m: Random = Random(0)
    let x = randn(m, 10000, 0.0, 1.0)

    subplot(2, 3, 0)
    hist(x, algorithm:BinningAlgorithm.Automatic)
    title("Automatic binning")

    subplot(2, 3, 1)
    hist(x, algorithm:Scott)
    title("Scott's rule")

    subplot(2, 3, 2)
    hist(x, algorithm:FD)
    title("Freedman-Diaconis rule")

    subplot(2, 3, 3)
    hist(x, algorithm:Integers)
    title("Integers rule")

    subplot(2, 3, 4)
    hist(x, algorithm:Sturges)
    title("Sturges' rule")

    subplot(2, 3, 5)
    hist(x, algorithm:Sqrt)
    title("Square root rule")

Result:

.. image:: ../../../tests/imgs/histogram/histogram_2.png
    :align: center
    :width: 360

3. Comparison of different normalization methods.

::

    var m: Random = Random(0)
    let x = randn(m, 10000, 0.0, 1.0)
    
    subplot(2, 3, 0)
    hist(x, normalization_alg:Count)
    title("Count (c_i)")

    subplot(2, 3, 1)
    hist(x, normalization_alg:Probability)
    title("Probability (c_i/N)")

    subplot(2, 3, 2)
    hist(x, normalization_alg:CumulativeCount)
    title("Cummulative count (∑_{j=1}^i c_j)")

    subplot(2, 3, 3)
    hist(x, normalization_alg:CountDensity)
    title("Count density (c_i/w_i)")

    subplot(2, 3, 4)
    hist(x, normalization_alg:Pdf)
    title("PDF (c_i/(N w_i))")

    subplot(2, 3, 5)
    hist(x, normalization_alg:Cdf)
    title("CDF (∑_{j=1}^i c_j/N)")

Result:

.. image:: ../../../tests/imgs/histogram/histogram_3.png
    :align: center
    :width: 360

Methods
-------

=========================================================================================================== =================================
Method                                                                                                      Description
=========================================================================================================== =================================
hist(x: Tensor<Float64>, algorithm!:BinningAlgorithm = Automatic, normalization_alg!:Normalization = Count) Plot a histogram.
=========================================================================================================== =================================


Description
-----------

.. function:: hist(x, algorithm!, normalization_alg!)

    :param x: Tensor<Float64>
    :param algorithm: BinningAlgorithm
    :param normalization_alg: Normalization

    Plot a histogram.

