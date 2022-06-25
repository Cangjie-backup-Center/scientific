LogLog
==========

Methods
-------

=================================== =============================================================
Method                              Description
=================================== =============================================================
loglog(x, y, line_spec)             Plot a loglog line with y versus x.
loglog(x1, y1, x2, y2, line_spec)   Plot two loglog lines with y1 versus x1 and y2 versus x2.
loglog(y, line_spec)                Plot a loglog line with y.
loglog(y, line_spec)                Plot loglog lines with y.
loglog(axes, x, y, line_spec)       Plot a loglog line with y versus x in given axes.
=================================== =============================================================


Description
-----------

.. function:: loglog(x, y, line_spec!)

    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot a loglog line with :math:`y` versus :math:`x`.

.. function:: loglog(x1, y1, x2, y2, line_spec!)

    :param x1: Vector<Float64>
    :param y1: Vector<Float64>
    :param x2: Vector<Float64>
    :param y2: Vector<Float64>
    :param line_spec: String

    Plot two loglog lines with :math:`y_1` versus :math:`x_1` and :math:`y_2` versus :math:`x_2`.

.. function:: loglog(y, line_spec!)

    :param y: Vector<Float64>
    :param line_spec: String

    Plot a loglog line with :math:`y`.

.. function:: loglog(y, line_spec!)

    :param y: Matrix<Float64>
    :param line_spec: String

    Plot loglog lines with :math:`y`.

.. function:: loglog(axes, x, y, line_spec!)

    :param axes: AxesType
    :param x: Vector<Float64>
    :param y: Vector<Float64>
    :param line_spec: String
    :return: Line

    Plot a loglog line with :math:`y` versus :math:`x` in given axes.
