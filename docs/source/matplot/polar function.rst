Polar Function
==============

Examples
--------

1. Plotting a polar function represented as string.

::

    ezpolar("1 + cos(t)")
    save("./tests/imgs/polar/polarFunction_1.svg", "svg")

Result:

.. image:: ../../../tests/imgs/polar/polarFunction_1.png
    :align: center
    :width: 360

2. Plotting a polar function represented as lambdas.

::

    ezpolar({t => 1.0 + cos(t)})
    save("./tests/imgs/polar/polarFunction_2.svg", "svg")

Result:

.. image:: ../../../tests/imgs/polar/polarFunction_2.png
    :align: center
    :width: 360
