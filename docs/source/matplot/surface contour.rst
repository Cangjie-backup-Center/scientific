Surface with Contour
====================

Examples
--------

1. Plotting a fast-changing surface with contour below.

::

    let x = linspace(-5.0, 5.0, num: 70)
    let y = linspace(-5.0, 5.0, num: 70)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 =>
        20.0 + pow(x, 2.0) - 10.0 * cos(2.0 * PI64 * x) +
               pow(y, 2.0) - 10.0 * cos(2.0 * PI64 * y)})
    surfc(X, Y, Z)

Result:

.. image:: ../../../tests/imgs/surface_contour/surface_contour_1.png
    :align: center
    :width: 360

2. Plotting the :math:`sin(x)+cos(x)` function with contour below.

::

    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    surfc(X, Y, Z)

Result:

.. image:: ../../../tests/imgs/surface_contour/surface_contour_2.png
    :align: center
    :width: 360

3. Plotting the peaks function with contour below.

::

    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    surfc(X, Y, Z, C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/surface_contour/surface_contour_3.png
    :align: center
    :width: 360

4. Plotting with custom edge color and color map.

::

    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    surfc(X, Y, Z).edge_color(0.0, 1.0, 0.0, 0.0)
    colormap(0.0, 0.0, 1.0)

Result:

.. image:: ../../../tests/imgs/surface_contour/surface_contour_4.png
    :align: center
    :width: 360
