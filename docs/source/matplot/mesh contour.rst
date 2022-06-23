Mesh with Contour
=================

Examples
--------

1. Plotting the peaks function as a mesh, with contour below.

::

    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    meshc(X, Y, Z)

Result:

.. image:: ../../../tests/imgs/mesh_contour/mesh_contour_1.png
    :align: center
    :width: 360

2. Plotting the peaks function as a mesh, with contour below,
with custom coloring and color-bar shown.

::

    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    meshc(X, Y, Z, C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/mesh_contour/mesh_contour_2.png
    :align: center
    :width: 360

3. Plotting with custom edge color and contour line color.

::

    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    let s: Surface = meshc(X, Y, Z)
    s.edge_color("r")
    s.contour_line_spec().color("b")

Result:

.. image:: ../../../tests/imgs/mesh_contour/mesh_contour_3.png
    :align: center
    :width: 360
