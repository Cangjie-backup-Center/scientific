Area
==========

Examples
--------

1. Basic area plot.

::

    let Y = Matrix<Float64>(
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

.. image:: ../../../tests/imgs/area/area_1.svg

2. Area plot with specified base.

::

    let Y = Matrix<Float64>(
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

.. image:: ../../../tests/imgs/area/area_2.svg

3. Customize line style and face color using handles.

::

    let Y = Matrix<Float64>(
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

.. image:: ../../../tests/imgs/area/area_3.svg

4. This example shows the effect for a different set of data.

::

    let Y = Matrix<Float64>(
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

.. image:: ../../../tests/imgs/area/area_4.svg

Methods
-------

========================================================================== =================================
Method                                                                     Description
========================================================================== =================================
gcf():FigureType                                                           Get current figure.
area(x: Matrix<Float64>, base!: Float64 = 0.0, stacked!: Bool = true) Line Plot an area figure.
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
