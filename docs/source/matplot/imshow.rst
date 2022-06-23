Image Show
==========

Examples
--------

1. Showing a gray-scale image.

::

    let image = imread("./tests/imgs/imshow/lena_gray.tiff")
    imshow(image)

Result:

.. image:: ../../../tests/imgs/imshow/imshow_1.png
    :align: center
    :width: 360

2. Showing a color image.

::

    let image = imread("./tests/imgs/imshow/lena_color.tiff")
    imshow(image)

Result:

.. image:: ../../../tests/imgs/imshow/imshow_2.png
    :align: center
    :width: 360

3. This example illustrates simple computing on image data: converting a
gray-scale image to a black-and-white image.

::

    let image = imread("./tests/imgs/imshow/lena_gray.tiff")
    let gray = image[0].asMatrix()
    let h = gray.getRows()
    let w = gray.getCols()
    var mean_density: Float64 = 0.0
    for (i in 0..h) {
        for (j in 0..w) {
            mean_density += Float64(gray[i,j])
        }
    }
    mean_density /= Float64(h * w)
    for (i in 0..h) {
        for (j in 0..w) {
            if (Float64(gray[i,j]) > mean_density) {
                gray[i,j] = 255
            } else {
                gray[i,j] = 0
            }
        }
    }
    imshow(gray)

Result:

.. image:: ../../../tests/imgs/imshow/imshow_3.png
    :align: center
    :width: 360

4. ``imshow`` can be used directly on a file name.

::

    imshow("./tests/imgs/imshow/lena_color.tiff")

Result:

.. image:: ../../../tests/imgs/imshow/imshow_4.png
    :align: center
    :width: 360
