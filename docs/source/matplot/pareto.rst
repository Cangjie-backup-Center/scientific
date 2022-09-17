Pareto Chart
============

Pareto charts are used to visualize discrete distributions. First, bars
are used to represent each value of the distribution in decreasing order.
Next, a line is used to visualize the cumulative distribution function.

Methods
-------

===========================  ================================
Function                     Description
===========================  ================================
pareto() *4 functions*       Plot a pareto chart.
===========================  ================================

Description
-----------

.. function:: pareto(y)

    :param y: Vector<Float64>

    Plot a pareto chart.

.. function:: pareto(y, names)

    :param y: Vector<Float64>
    :param names: Array<String>

    Plot a pareto chart with given names.

.. function:: pareto(y, names, p_threshold)

    :param y: Vector<Float64>
    :param names: Array<String>
    :param p_threshold: Float64

    Plot a pareto chart with given name and probability threshold.

.. function:: pareto(y, names, p_threshold, item_threshold)

    :param y: Vector<Float64>
    :param names: Array<String>
    :param p_threshold: Float64
    :param item_threshold: Int64

    Plot a pareto chart with given name and probability threshold, with number
    of items limited by item_threshold.


Examples
--------

1. A simple pareto chart.

::

    let y = vector([90.0, 75.0, 30.0, 60.0, 5.0, 40.0, 40.0, 5.0])
    pareto(y)

Result:

.. image:: ../../../tests/imgs/pareto/pareto_1.png
    :align: center
    :width: 360

2. Pareto chart with labels and title.

::

    let codelines = vector([200.0, 120.0, 555.0, 608.0, 1024.0, 101.0, 57.0, 687.0])
    let coders = Array<String>(["Fred", "Ginger", "Norman", "Max", 
                                "Julia", "Wally", "Heidi", "Pat"])
    pareto(codelines, coders)
    title("Lines of Code by Programmer")

Result:

.. image:: ../../../tests/imgs/pareto/pareto_2.png
    :align: center
    :width: 360

3. Pareto chart with y-axis.

::

    let votes = vector([35.0, 50.0, 30.0, 5.0, 80.0])
    let pies = Array<String>(["Chocolate", "Apple", "Pecan", "Cherry", "Pumpkin"])
    pareto(votes, pies, 1.0)
    ylabel("Votes")

Result:

.. image:: ../../../tests/imgs/pareto/pareto_3.png
    :align: center
    :width: 360

4. Another simple pareto chart.

::

    let y = vector<Float64>([10.0, 23.0, 7.0, 16.0, 3.0])
    pareto(y)

Result:

.. image:: ../../../tests/imgs/pareto/pareto_4.png
    :align: center
    :width: 360
