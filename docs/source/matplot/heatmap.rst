Heatmap
=======

Examples
--------

1. Basic heatmap.

::

    let data = zeros<Float64>(4, 3)
    data[0] = vector([45.0, 60.0, 32.0])
    data[1] = vector([43.0, 54.0, 76.0])
    data[2] = vector([32.0, 94.0, 68.0])
    data[3] = vector([23.0, 95.0, 58.0])

    heatmap(data)

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_1.png
    :align: center
    :width: 360

2. Heatmap with title and labels.

::
    
    let data = zeros<Float64>(4, 2)
    data[0] = vector([24.0, 10.0])
    data[1] = vector([10.0, 5.0])
    data[2] = vector([24.0, 16.0])
    data[3] = vector([8.0, 3.0])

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

3. Heatmap with custom width.

::
    
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_5.png
    :align: center
    :width: 360

normalization

4. Heatmap with different normalization methods.

::
    
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data).normalization(color_normalization.columns)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_6.png
    :align: center
    :width: 360

5. Heatmap with different normalization methods.

::
    
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data).normalization(color_normalization.rows)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)

Result:

.. image:: ../../../tests/imgs/heatmap/heatmap_7.png
    :align: center
    :width: 360
