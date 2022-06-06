Binned Scatter
==============

Similar to a scattering plot, but with the size (or color) of each scattered
point reflecting how much data is at that point. Suitable for scatter-plotting
a large amount of data.

Examples
--------

1. Comparison between scatter plot and binned scatter plot.

::

    var r: Random = Random(0)
    let x_reduced = randn(r, 1000, 0.0, 1.0)
    let y_reduced = x_reduced * 2.0 + rand(r, 1000)
    subplot(1, 2, 0)
    scatter(x_reduced, y_reduced)
    title("Scatter plot (n=1000)")

    let x = randn(r, 500000, 0.0, 1.0)
    let y = x * 2.0 + rand(r, 500000)
    subplot(1, 2, 1)
    binscatter(x, y)
    axis(Tight)
    title("Binned Scatter plot (n=500000)")

Result:

.. image:: ../../../tests/imgs/bin_scatter/bin_scatter_1.svg

2. Comparison between different bin scatter styles.

::

    var r: Random = Random(0)
    let x: Vector<Float64> = randn(r, 100000, 0.0, 1.0)
    let y: Vector<Float64> = x * 2.0 + rand(r, 100000)

    let x_line = x[0..1000]
    let y_line = y[0..1000]

    subplot(2,3,0)
    scatter(x_line, y_line)
    title("Scatter")

    subplot(2,3,1)
    binscatter(x, y, bin_scatter_style:Point_size)
    title("Bin Scatter: Point Size")

    subplot(2,3,2)
    binscatter(x, y, bin_scatter_style:Point_alpha)
    title("Bin Scatter: Point Alpha")

    subplot(2,3,3)
    binscatter(x, y, bin_scatter_style:Point_colormap)
    title("Bin Scatter: Point Colormap")

    subplot(2,3,4)
    binscatter(x, y, bin_scatter_style:Heatmap)
    title("Bin Scatter: Heatmap")

    subplot(2,3,5)
    binscatter(x, y, bin_scatter_style:Jitter)
    title("Bin Scatter: Jitter")

Result:

.. image:: ../../../tests/imgs/bin_scatter/bin_scatter_2.svg


Methods
-------

======================================================== ===========================
Method                                                                                                                                              Description
======================================================== ===========================
binscatter_ (x, y, binning_algorithm, bin_scatter_style) Plot a binned scatter plot.
======================================================== ===========================

Classes
-------

AxesObject
**********

====================================================== =================================
Method                                                 Description
====================================================== =================================
init(ptr: CPointer<Unit>)                              Constructor
====================================================== =================================

Description
-----------

.. _binscatter:

.. function:: binscatter(x, y, binning_algorithm, bin_scatter_style)

    :module: matplot
    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param binning_algorithm: BinningAlgorithm, named parameter, default to Automatic.
    :param bin_scatter_style: BinScatterStyle, named parameter, default to Automatic
    :return: AxesObject

    Produce a binned scatter plot using data ``x`` and ``y``.
