package matplot

from std import ffi.c.*
from std import math.*
from std import collection.*
import numbers.Number
import linear.Vector

foreign func c_geoplot(latitude: CPointer<Float64>, x_len: Int64, longitude: CPointer<Float64>, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_geolimits(latitude_min: Float64, latitude_max: Float64, longitude_min: Float64, longitude_max: Float64):Unit

public func geoplot(latitude: Vector<Float64>, longitude: Vector<Float64>, line_spec: String) {
    let size = latitude.size()
    let handle = unsafe { c_geoplot(latitude.ptr, size, longitude.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func geolimits(latitude_min: Float64, latitude_max: Float64, longitude_min: Float64, longitude_max: Float64) {
    unsafe { c_geolimits(latitude_min, latitude_max, longitude_min, longitude_max); }
}

public func testGeoPlot1() {
    let lat_seattle = 47.62
    let lon_seattle = -122.33
    let lat_anchorage = 61.20
    let lon_anchorage = -149.9
    let lat = vector<Float64>([lat_seattle, lat_anchorage])
    let lon = vector<Float64>([lon_seattle, lon_anchorage])
    geoplot(lat, lon, "g-*")
    geolimits(45.0, 62.0, -155.0, -120.0)
    save("./tests/imgs/geography/geo_plot1.svg", "svg")
    clear()
}

public func testGeoPlot2() {
    let lat_seattle = 47.62
    let lon_seattle = -122.33
    let lat_anchorage = 61.20
    let lon_anchorage = -149.9
    let lat = vector<Float64>([lat_seattle, lat_anchorage])
    let lon = vector<Float64>([lon_seattle, lon_anchorage])
    geoplot(lat, lon, "g-*")
    geolimits(45.0, 62.0, -155.0, -120.0)

    // let anc = ArrayList<String>(["Anchorage"])
    text(vector<Float64>([lon_anchorage]), vector<Float64>([lat_anchorage]), ArrayList<String>(["Anchorage"]))
    text(vector<Float64>([lon_seattle]), vector<Float64>([lat_seattle]), ArrayList<String>(["Seattle"]))
    save("./tests/imgs/geography/geo_plot2.svg", "svg")
    clear()
}

public func testGeoPlot() {
    print("  + testGeoPlot\n")
    testGeoPlot1()
    testGeoPlot2()
}
