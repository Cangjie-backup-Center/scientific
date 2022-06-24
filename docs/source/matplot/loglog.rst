LogLog
==========

Methods
-------

=================================================================================================================== =============================================================
Method                                                                                                              Description
=================================================================================================================== =============================================================
loglog(x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line                                        Plot a loglog line with y versus x.
loglog(x1: Vector<Float64>, y1: Vector<Float64>, x2: Vector<Float64>, y2: Vector<Float64>, line_spec!:String = "")  Plot two loglog lines with y1 versus x1 and y2 versus x2.
loglog(y: Vector<Float64>, line_spec!:String = "")                                                                  Plot a loglog line with y.
loglog(y: Matrix<Float64>, line_spec!:String = "")                                                                  Plot loglog lines with y.
loglog(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line                        Plot a loglog line with y versus x in given axes.
axis(x_start: Float64, x_end: Float64, y_start: Float64, y_end: Float64)                                            Set the range of axis.
=================================================================================================================== =============================================================


Description
-----------

.. function:: loglog(x, y, line_spec!)

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot a loglog line with y versus x.

.. function:: loglog(x1, y1, x2, y2, line_spec!)

    :param x1: Vector<Float64>
    :param y1: Vector<Float64>
    :param x2: Vector<Float64>
    :param y2: Vector<Float64>
    :param line_spec: String

    Plot two loglog lines with y1 versus x1 and y2 versus x2.

.. function:: loglog(y, line_spec!)

    :param y: Vector<Float64>
    :param line_spec: String

    Plot a loglog line with y.

.. function:: loglog(y, line_spec!)

    :param y: Matrix<Float64>
    :param line_spec: String

    Plot loglog lines with y.

.. function:: loglog(axes, x, y, line_spec!)

    :param axes: AxesType
    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot a loglog line with y versus x in given axes.

.. function:: axis(x_start: Float64, x_end: Float64, y_start: Float64, y_end: Float64)
    
    :param x_start: Float64
    :param x_end: Float64
    :param y_start: Float64
    :param y_end: Float64

    Set the range of axis.