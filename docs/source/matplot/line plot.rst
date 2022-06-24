Line Plot
=========

Methods
-------

============================================================================================ =================================
Method                                                                                       Description
============================================================================================ =================================
save(filename: String, format: String): Bool                                                 Save the image with specified format.
plot(x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line                   Plot y versus x as lines.
plot(y: Vector<Float64>, line_spec!:String = ""): Line                                       Plot y as lines.
plot<T>(x: Vector<T>, y: Vector<T>, line_spec!:String = ""): Line                            Plot y versus x as lines.
plot<T>(y: Vector<T>, line_spec!:String = ""): Line                                          Plot y as lines.
hold(v: Bool): Unit
show(): Unit                                                                                 Display all open figures.
clear(): Unit
subplot(rows: Int64, cols: Int64, plot_id: Int64): AxesType                                  Get a handle of subplot.
title(str: String): Unit                                                                     Set a title for a figure.
xlabel(str: String): Unit                                                                    Set the label for the x-axis.
ylabel(str: String): Unit                                                                    Set the label for the y-axis.
xrange(start: Float64, end: Float64): Unit                                                   Set the x-axis range.
yrange(start: Float64, end: Float64): Unit                                                   Set the y-axis range.
xticks(ticks: Vector<Float64>): Unit                                                         Set the current tick locations of the x-axis.
xticklabels(ticks: Array<String>): Unit                                                      Set the current tick labels of the x-axis.
yticks(ticks: Vector<Float64>): Unit                                                         Set the current tick locations of the y-axis.
yticklabels(ticks: Array<String>): Unit                                                      Set the current tick labels of the y-axis.
axis(style: AxisStyle): Unit                                                                 Build a subplot layout.
tiledlayout(rows: Int64, cols: Int64): Unit                                                  Build a layout of Axes.
nexttile(): AxesType                                                                         Get the handle of next Axes.
plot(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line   Plot y versus x as lines in the given Axes.
plot(axes: AxesType, y: Vector<Float64>, line_spec!:String = ""): Line                       Plot y as lines in the given Axes.
plot<T>(axes: AxesType, x: Vector<T>, y: Vector<T>, line_spec!:String = ""): Line            Plot y versus x as lines in the given Axes.
plot<T>(axes: AxesType, y: Vector<T>, line_spec!:String = ""): Line                          Plot y as lines in the given Axes.
title(axes: AxesType, str: String): Unit                                                     Set a title for a figure in the given Axes.
xlabel(axes: AxesType, str: String): Unit                                                    Set the label for the x-axis in the given Axes.
ylabel(axes: AxesType, str: String): Unit                                                    Set the label for the y-axis in the given Axes.
============================================================================================ =================================

Classes
-------

Line

====================================================== =================================
Method                                                 Description
====================================================== =================================
marker_indices(indices: Vector<Int64>)                 Set markers in the line.
color(c: String)                                       Set color of line.
color(r: Float32, g: Float32, b: Float32)              Set color of line.
line_width(line_width: Float32)                        Set width of line.
marker(c: String)                                      Set style of marker.
marker(style: MarkerStyle)                             Set style of marker.
marker_size(marker_size: Float32)                      Set size of marker.
marker_color(c: String)                                Set color of marker.
marker_color(r: Float32, g: Float32, b: Float32)       Set style of marker.
marker_face_color(c: String)                           Set color of marker face.
marker_face_color(r: Float32, g: Float32, b: Float32)  Set color of marker face.
====================================================== =================================

Description
-----------

.. function:: save(filename, format): Bool

    :param filename: String
    :param format: String
    :return: Bool

    Save the image with specified format.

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

.. function:: hold(v: Bool)

    :param v: Bool


.. function:: show()

    Display all open figures.

.. function:: clear()

.. function:: subplot(rows: Int64, cols: Int64, plot_id: Int64): AxesType

    :param rows: Int64
    :param cols: Int64
    :param plot_id: Int64
    :return: AxesType

    Get a handle of subplot.

.. function:: title(str: String): Unit                  
.. function:: xlabel(str: String): Unit 
.. function:: ylabel(str: String): Unit
.. function:: xrange(start: Float64, end: Float64): Unit
.. function:: yrange(start: Float64, end: Float64): Unit
.. function:: xticks(ticks: Vector<Float64>): Unit
.. function:: xticklabels(ticks: Array<String>): Unit
.. function:: yticks(ticks: Vector<Float64>): Unit
.. function:: yticklabels(ticks: Array<String>): Unit
.. function:: axis(style: AxisStyle): Unit
.. function:: tiledlayout(rows: Int64, cols: Int64): Unit
.. function:: nexttile(): AxesType
.. function:: plot(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line
.. function:: plot(axes: AxesType, y: Vector<Float64>, line_spec!:String = ""): Line
.. function:: plot<T>(axes: AxesType, x: Vector<T>, y: Vector<T>, line_spec!:String = ""): Line
.. function:: plot<T>(axes: AxesType, y: Vector<T>, line_spec!:String = ""): Line
.. function:: title(axes: AxesType, str: String): Unit
.. function:: xlabel(axes: AxesType, str: String): Unit
.. function:: ylabel(axes: AxesType, str: String): Unit
.. function:: Line.marker_indices(indices: Vector<Int64>)
.. function:: Line.color(c: String)
.. function:: Line.color(r: Float32, g: Float32, b: Float32) 
.. function:: Line.line_width(line_width: Float32)
.. function:: Line.marker(c: String)
.. function:: Line.marker(style: MarkerStyle)

.. function:: Line.marker_size(marker_size: Float32)
.. function:: Line.marker_color(c: String)
.. function:: Line.marker_color(r: Float32, g: Float32, b: Float32)
.. function:: Line.marker_face_color(c: String)
.. function:: Line.marker_face_color(r: Float32, g: Float32, b: Float32)
