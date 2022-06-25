Box Plot
==========

Methods
-------

====================== =================================
Method                 Description
====================== =================================
boxplot *2 methods*    Plot a box chart with x.
====================== =================================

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
-----------

.. function:: boxplot(x)

    :param x: Vector<Float64>
    :return: BoxChart

    Plot a box chart with x.

.. function:: boxplot(x)

    :param x: Matrix<Float64>
    :return: BoxChart

    Plot a box chart with x.

.. function:: BoxChart.box_style()

    :param style: BoxStyleOption
    
    Get style of the box chart.
