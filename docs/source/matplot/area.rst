Area
==========

Examples
--------

1. Basic area plot.

::

    let Y = matrix<Float64>(
        [[1.0, 3.0, 1.0, 2.0],
         [5.0, 2.0, 5.0, 6.0],
         [3.0, 7.0, 3.0, 1.0]])
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    area(Y)
    title("Stacked")

    subplot(1, 2, 1)
    area(Y, stacked: false)
    title("Not stacked")

Result:

.. image:: ../../../tests/imgs/area/area_1.png

2. Area plot with specified base.

::

    let Y = matrix<Float64>(
        [[1.0, 3.0, 1.0, 2.0],
         [5.0, 2.0, 5.0, 6.0],
         [3.0, 7.0, 3.0, 1.0]])
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    area(Y, base: -4.0)
    title("Stacked")

    subplot(1, 2, 1)
    area(Y, base: -4.0, stacked: false)
    title("Not stacked")

Result:

.. image:: ../../../tests/imgs/area/area_2.png

3. Customize line style and face color using handles.

::

    let Y = matrix<Float64>(
        [[1.0, 3.0, 1.0, 2.0],
         [5.0, 2.0, 5.0, 6.0],
         [3.0, 7.0, 3.0, 1.0]])
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    let h1: Array<Area> = area(Y, base: -4.0)
    h1[0].line_style(":").face_color(0.0, 0.0, 0.25, 0.25)
    h1[1].line_style(":").face_color(0.0, 0.0, 0.5, 0.5)
    h1[2].line_style(":").face_color(0.0, 0.0, 0.75, 0.75)
    title("Stacked")

    subplot(1, 2, 1)
    let h2: Array<Area> = area(Y, base: -4.0, stacked: false)
    h2[0].line_style(":").face_color(0.2, 0.0, 0.25, 0.25)
    h2[1].line_style(":").face_color(0.2, 0.0, 0.5, 0.5)
    h2[2].line_style(":").face_color(0.2, 0.0, 0.75, 0.75)
    title("Not stacked")

Result:

.. image:: ../../../tests/imgs/area/area_3.png

4. This example shows the effect for a different set of data.

::

    let Y = matrix<Float64>(
        [[1.0, 3.0, 4.0, 0.0],
         [2.0, 5.0, 4.0, 7.0],
         [6.0, 4.0, 5.0, 3.0]])
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    area(Y, base: -4.0)
    title("Stacked")

    subplot(1, 2, 1)
    area(Y, base: -4.0, stacked: false)
    title("Not stacked")

Result:

.. image:: ../../../tests/imgs/area/area_4.png

Methods
-------

========================================================================== =================================
Method                                                                     Description
========================================================================== =================================
gcf():FigureType                                                           Get current figure.
area(x: Matrix<Float64>, base!: Float64 = 0.0, stacked!: Bool = true)      Plot an area figure.
========================================================================== =================================

Classes
-------

FigureType

====================================================== =================================
Method                                                 Description
====================================================== =================================
width()                                                Get width of the figure.
width(w: UInt32)                                       Set width of the figure.
x_position(x: UInt32)                                  Set position of x in figure.
y_position(x: UInt32)                                  Set position of y in figure.
====================================================== =================================


Description
-----------

.. function:: gcf()

    :return: FigureType

    Get current figure.

.. function:: area(x, base!, stacked!)
    
    :param x: Matrix<Float64>
    :param base: Float64
    :param stacked: Bool

    Plot an area figure.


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
