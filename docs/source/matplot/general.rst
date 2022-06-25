General Methods
===============

Global Methods
--------------

============================== =================================
Method                         Description
============================== =================================
save(filename, format)         Save the image with specified format
hold(v)                        Hold existing figures
show()                         Display all open figures
clear()                        Clear all figures
subplot(rows, cols, plot_id)   Get a handle of subplot
title(str)                     Set a title for a figure
xlabel(str)                    Set the label for the x-axis
ylabel(str)                    Set the label for the y-axis
xrange(start, end)             Set the x-axis range
yrange(start, end)             Set the y-axis range
xticks(ticks)                  Set the current tick locations of the x-axis
xticklabels(ticks)             Set the current tick labels of the x-axis
yticks(ticks)                  Set the current tick locations of the y-axis
yticklabels(ticks)             Set the current tick labels of the y-axis
axis(style)                    Build a subplot layout
tiledlayout(rows, cols)        Build a layout of Axes
nexttile()                     Get the handle of next Axes
zlabel(str)                    Set the label of z axis.
grid(v)                        Set the on/off status of grid.
figure()                       Obtain current figure.
============================== =================================


Description
^^^^^^^^^^^

.. function:: save(filename, format): Bool

    :param filename: String
    :param format: String
    :return: Bool

    Save the image with specified format.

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

.. function:: figure()

class Line
----------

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
^^^^^^^^^^^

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
