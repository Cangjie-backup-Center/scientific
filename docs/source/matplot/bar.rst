Bar Plot
========

Examples
--------

1. Basic bar plot

::

    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0, 179.0,
                            203.0, 226.0, 249.0, 281.5])
    bar(y)

Result:

.. image:: ../../../tests/imgs/bar_plot/bar_1.png
    :align: center
    :width: 360

2. Basic bar plot (providing :math: `x,y` values).

::

    let x = linspace(1900.0, 2000.0, num: 11)
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0, 179.0,
                             203.0, 226.0, 249.0, 281.5])
    bar(x, y)

Result:

.. image:: ../../../tests/imgs/bar_plot/bar_2.png
    :align: center
    :width: 360
