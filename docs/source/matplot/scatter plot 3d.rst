Scatter Plot 3d
===============

Examples
--------

4. Make scattered plot with filled circles.

::

    let r: Random = Random(1)
    let z = linspace(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cos) * 2.0 + rand(r, 250)
    let y = z.apply(sin) * 2.0 + rand(r, 250)
    scatter3(x, y, z, line_spec: "filled")

Result:

.. image:: ../../../tests/imgs/scatter3_plot/scatter3Plot_4.png
    :align: center
    :width: 360

5. Make scattered plot with x-markers.

::

    let r: Random = Random(1)
    let z = linspace(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cos) * 2.0 + rand(r, 250)
    let y = z.apply(sin) * 2.0 + rand(r, 250)
    scatter3(x, y, z, line_spec: "*")

Result:

.. image:: ../../../tests/imgs/scatter3_plot/scatter3Plot_5.png
    :align: center
    :width: 360

Methods
-------

======================================================================================================================= ================================================================================================
Method                                                                                                                  Description
======================================================================================================================= ================================================================================================
scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, line_spec!:String = ""):Line                       Plot a 3d scatter line with x, y, z.
scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, sz: Vector<Float64>, line_spec!:String = ""):Line  Plot a 3d scatter line with x, y, z with size of every single point.
======================================================================================================================= ================================================================================================

Description
-----------

.. function:: scatter3(x, y, z, line_spec!)

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param z: Vector<Float64>
    :line_spec: String

    Plot a 3d scatter line with x, y, z.

.. function:: scatter3(x, y, z, sz, line_spec!)

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param z: Vector<Float64>
    :param sz: ector<Float64>
    :line_spec: String

    Plot a 3d scatter line with x, y, z with size of every single point.