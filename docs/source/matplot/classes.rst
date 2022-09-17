Classes
=======

Class Line
----------

============================== =================================
Method                         Description
============================== =================================
marker_indices(indices)        Set markers in the line.
color *2 methods*              Set color of line.
line_width(line_width)         Set width of line.
marker *2 methods*             Set style of marker.
marker_size(marker_size)       Set size of marker.
marker_color *2 methods*       Set color of marker.
marker_face_color *2 methods*  Set color of marker face.
============================== =================================

Class FigureType
----------------

Methods
^^^^^^^

==================== =================================
Method               Description
==================== =================================
width()              Get width of the figure.
width(w)             Set width of the figure.
x_position(x)        Set position of x in figure.
y_position(x)        Set position of y in figure.
==================== =================================


Description
^^^^^^^^^^^

.. function:: FigureType.width()

    :return: Int32

    Get width of the figure.

.. function:: FigureType.width(w)

    :param w: UInt32

    Set width of the figure.

.. function:: FigureType.x_position(x)

    :param x_position: UInt32

    Set position of x in figure.

.. function:: FigureType.y_position(x)

    :param y_position: UInt32
    
    Set position of y in figure.


Class BoxChart
--------------

Methods
^^^^^^^

====================================================== =================================
Method                                                 Description
====================================================== =================================
box_style(style: BoxStyleOption)                       Get style of the box chart.
====================================================== =================================

Description
^^^^^^^^^^^

.. function:: BoxChart.box_style()

    :param style: BoxStyleOption
    
    Get style of the box chart.
