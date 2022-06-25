Line Plot
=========

Methods
-------

======================= =================================
Method                  Description
======================= =================================
plot  *8 methods*       Plot y versus x as lines.
======================= =================================

Description
-----------

.. function:: plot(x,  y, line_spec!): Line

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot y versus x as lines.

.. function:: plot(y, line_spec!)

    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot y as lines.

.. function:: plot(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line
.. function:: plot(axes: AxesType, y: Vector<Float64>, line_spec!:String = ""): Line
.. function:: plot<T>(axes: AxesType, x: Vector<T>, y: Vector<T>, line_spec!:String = ""): Line
.. function:: plot<T>(axes: AxesType, y: Vector<T>, line_spec!:String = ""): Line
