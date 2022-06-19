Function Contour
================

Examples
--------

1. Use fcontour to plot the :math:`sin(x)+cos(y)` function.

::

    let f = {x: Float64, y: Float64 => sin(x) + cos(y)}
    fcontour(f)

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_1.svg

2. Plotting two function contours side-by-side in the same axis.

::

    fcontour({x, y => erf(x) + cos(y)}, xmin:-5.0, xmax:0.0, ymin:-5.0, ymax:5.0,
             levels: linspace(-2.0, 2.0, num: 5))
    hold(true)
    fcontour({x, y => sin(x) + cos(y)}, xmin:0.0, xmax:5.0, ymin:-5.0, ymax:5.0,
             levels: linspace(-2.0, 2.0, num: 5))
    hold(false)
    axis(-5.0, 5.0, -5.0, 5.0)
    grid(true)

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_2.svg

3. Plotting function contours with custom line spec and line width.

::

    let f = {x: Float64, y: Float64 => pow(x, 2.0) - pow(y, 2.0)}
    fcontour(f, line_spec:"--").line_width(2.0)

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_3.svg

4. Plot two function contours superimposed onto each other.

::
    
    fcontour({x, y => sin(x) + cos(y)})
    hold(true)
    fcontour({x, y => x - y})
    hold(false)

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_4.svg

5. Plot function contour with custom line width, line style and level sets.

::
    
    let f = {x: Float64, y: Float64 =>
        exp(-pow(x / 3.0, 2.0) - pow(y / 3.0, 2.0)) +
        exp(-pow(x + 2.0, 2.0) - pow(y + 2.0, 2.0))
    }
    fcontour(f).line_width(1.0).line_style("--")
               .levels(vector([1.0, 0.9, 0.8, 0.2, 0.1]))

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_5.svg

8. Plot function :math:`sin(x)+cos(y)` with custom levels.

::

    fcontour({x, y => sin(x) + cos(y)}).levels(vector([-1.0, 0.0, 1.0]))

Result:

.. image:: ../../../tests/imgs/fcontour/fcontour_8.svg
