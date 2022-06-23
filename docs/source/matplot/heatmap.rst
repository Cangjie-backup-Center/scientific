Heatmap
=======

Examples
--------

1. Basic heatmap.

::

    let data = Matrix<Float64>(4, 3)
    data[0] = Vector<Float64>([45.0, 60.0, 32.0])
    data[1] = Vector<Float64>([43.0, 54.0, 76.0])
    data[2] = Vector<Float64>([32.0, 94.0, 68.0])
    data[3] = Vector<Float64>([23.0, 95.0, 58.0])

    heatmap(data)

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_1.png
    :align: center
    :width: 360

2. Heatmap with title and labels.

::
    
    let data = Matrix<Float64>(4, 2)
    data[0] = Vector<Float64>([24.0, 10.0])
    data[1] = Vector<Float64>([10.0, 5.0])
    data[2] = Vector<Float64>([24.0, 16.0])
    data[3] = Vector<Float64>([8.0, 3.0])

    heatmap(data)
    title("Conut of SelfAssessedHealthStatus vs. Smoker")
    xticklabels(["false", "true"])
    yticklabels(["Excellent", "Fair", "Good", "Poor"])
    xlabel("Smoker")
    ylabel("SelfAssessedHealthStatus")

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_2.png
    :align: center
    :width: 360
