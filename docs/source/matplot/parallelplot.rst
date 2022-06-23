Parallel Coordinates
====================

Examples
--------

1. Basic parallel plot, setting custom labels on the middle axis.

::

    let x = Matrix<Float64>(3, 100)
    var r: Random = Random(0)
    x[0] = concat(rand(r, 50, 78.0, 100.0), rand(r, 50, 65.0, 91.0))
    x[1] = concat(Vector<Float64>(50, 1.0), Vector<Float64>(50, 0.0))
    x[2] = concat(rand(r, 50, 122.0, 140.0), rand(r, 50, 105.0, 131.0))

    let p: ParallelLines = parallelplot(x)

    xticks(Vector<Float64>([1.0, 2.0, 3.0]))
    xticklabels(["f_1", "f_2", "f_3"])

    p.axis()[1].tick_values(Vector<Float64>([0.0, 1.0]))
    p.axis()[1].ticklabels(["false", "true"])

Result:

.. image:: ../../../tests/imgs/parallel_plot/parallel_plot1.png
    :align: center
    :width: 360

2. Parallel plot with four axes, setting custom labels on the second and fourth axes.

::

    let x = Matrix<Float64>(4, 100)
    var r: Random = Random(0)
    x[0] = concat(rand(r, 50, 78.0, 200.0), rand(r, 50, 65.0, 91.0))
    x[1] = concat(Vector<Float64>(50, 1.0), Vector<Float64>(50, 0.0))
    x[2] = concat(rand(r, 50, 122.0, 140.0), rand(r, 50, 105.0, 131.0))
    x[3] = concat([Vector<Float64>(25, 3.0), Vector<Float64>(50, 1.0),
                   Vector<Float64>(25, 2.0)])

    let p: ParallelLines = parallelplot(x, x[3])

    xticks(Vector<Float64>([1.0, 2.0, 3.0, 4.0]))
    xticklabels(["f_1", "f_2", "f_3", "f_4"])

    p.axis()[1].tick_values(Vector<Float64>([0.0, 1.0]))
    p.axis()[1].ticklabels(["false", "true"])

    p.axis()[3].tick_values(Vector<Float64>([1.0, 2.0, 3.0]))
    p.axis()[3].ticklabels(["low", "medium", "high"])

Result:

.. image:: ../../../tests/imgs/parallel_plot/parallel_plot2.png
    :align: center
    :width: 360
