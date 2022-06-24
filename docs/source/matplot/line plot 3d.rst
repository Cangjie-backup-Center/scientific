Line Plot 3d
============

Methods
-------

================================================================================================================== ================================================================================================
Method                                                                                                             Description
================================================================================================================== ================================================================================================
plot3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, line_spec!:String = ""): Line                    Plot a 3d line with x, y, z.
plot3(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, line_spec!:String = ""): Line    Plot a 3d line with x, y, z in the given axes.
zlabel(str: String)                                                                                                Set the label of z axis.
zlabel(axes: AxesType, str: String)                                                                                Set the label of z axis.
grid(v: Bool)                                                                                                      Set the on/off status of grid.
================================================================================================================== ================================================================================================


Description
-----------

.. function:: plot3(x, y, z, line_spec!)

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param z: Vector<Float64>
    :param line_spec: String

    Plot a 3d line with x, y, z.

.. function:: plot3(axes, x, y, z, line_spec!)

    :param axes: AxesType
    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param z: Vector<Float64>
    :param line_spec: String

    Plot a 3d line with x, y, z.

.. function:: zlabel(str)

    :param str: String

    Set the label of z axis.

.. function:: zlabel(axes, str)

    :param axes: AxesType
    :param str: String

    Set the label of z axis.

.. function:: grid(v)
    
    :param v: Bool

    Set the on/off status of grid.