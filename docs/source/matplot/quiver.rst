Quiver
======

Examples
--------

1.

::

    let data1 = linspace(0.0, 2.0, num:11)
    let (x, y) = meshgrid(data1, data1)

    let u = apply2(x, y, {t1: Float64, t2:Float64 => cos(t1) * t2})
    let v = apply2(x, y, {t1: Float64, t2:Float64 => sin(t1) * t2})

    quiver(x, y, u, v)

.. image:: ../../../tests/imgs/quiver/quiver_1.png
    :align: center
    :width: 360
