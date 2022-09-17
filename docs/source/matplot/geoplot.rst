Geoplot
=======

Examples
--------

1. Draw line between Anchorage and Seattle.

::

    let lat_seattle = 47.62
    let lon_seattle = -122.33
    let lat_anchorage = 61.20
    let lon_anchorage = -149.9
    let lat = vector<Float64>([lat_seattle, lat_anchorage])
    let lon = vector<Float64>([lon_seattle, lon_anchorage])
    geoplot(lat, lon, "g-*")
    geolimits(45.0, 62.0, -155.0, -120.0)

Result:

.. image:: ../../../tests/imgs/geography/geo_plot1.png
    :align: center
    :width: 360

2. Draw line between Anchorage and Seattle, with labels on the two cities.

::

    let lat_seattle = 47.62
    let lon_seattle = -122.33
    let lat_anchorage = 61.20
    let lon_anchorage = -149.9
    let lat = vector<Float64>([lat_seattle, lat_anchorage])
    let lon = vector<Float64>([lon_seattle, lon_anchorage])
    geoplot(lat, lon, "g-*")
    geolimits(45.0, 62.0, -155.0, -120.0)

    text(vector<Float64>([lon_anchorage]), vector<Float64>([lat_anchorage]), ArrayList<String>(["Anchorage"]))
    text(vector<Float64>([lon_seattle]), vector<Float64>([lat_seattle]), ArrayList<String>(["Seattle"]))

Result:

.. image:: ../../../tests/imgs/geography/geo_plot2.png
    :align: center
    :width: 360
