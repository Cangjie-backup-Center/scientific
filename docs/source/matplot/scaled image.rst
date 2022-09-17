Scaled Image
============

Examples
--------

1.

::

    let C = matrix<Float64>(
        [[0.0, 2.0, 4.0, 6.0],
         [8.0, 10.0, 12.0, 14.0],
         [16.0, 18.0, 20.0, 22.0]])
    imagesc(C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/imagesc/imagesc1.png
    :align: center
    :width: 360

2.

::

    let C = matrix<Float64>(
        [[0.0, 2.0, 4.0, 6.0],
         [8.0, 10.0, 12.0, 14.0],
         [16.0, 18.0, 20.0, 22.0]])
    imagesc(5.0, 8.0, 3.0, 6.0, C)
    colorbar()

Result:

.. image:: ../../../tests/imgs/imagesc/imagesc2.png
    :align: center
    :width: 360
