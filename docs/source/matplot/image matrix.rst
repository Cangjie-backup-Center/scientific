Image Matrix
============

Examples

1. Basic image matrix.

::

    let C = matrix<Float64>(
        [[0.0, 2.0, 4.0, 6.0],
         [8.0, 10.0, 12.0, 14.0],
         [16.0, 18.0, 20.0, 22.0]])
    image(C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/imagematrix/imagematrix1.png
    :align: center
    :width: 360

2.

::

    let C = matrix<Float64>(
        [[0.0, 2.0, 4.0, 6.0],
         [8.0, 10.0, 12.0, 14.0],
         [16.0, 18.0, 20.0, 22.0]])
    image(C, true)
    colorbar()

Result:

.. image:: ../../../tests/imgs/imagematrix/imagematrix2.png
    :align: center
    :width: 360

3.

::

    let C = matrix<Float64>(
        [[0.0, 2.0, 4.0, 6.0],
         [8.0, 10.0, 12.0, 14.0],
         [16.0, 18.0, 20.0, 22.0]])
    image(5.0, 8.0, 3.0, 6.0, C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/imagematrix/imagematrix3.png
    :align: center
    :width: 360
