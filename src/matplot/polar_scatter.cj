package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace

foreign func c_polarscatter(theta: CPointer<Float64>, theta_len: Int64, rho: CPointer<Float64>, rho_len: Int64, line_spec: CString):CPointer<Unit>
foreign func c_polarscatter_sz(theta: CPointer<Float64>, theta_len: Int64, rho: CPointer<Float64>, rho_len: Int64, sz: Float64, line_spec: CString):CPointer<Unit>

public func polarscatter(theta: Vector<Float64>, rho: Vector<Float64>, line_spec!: String=""):Line {
    let size = theta.size()
    let handle = unsafe { c_polarscatter(theta.ptr, size, rho.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func testPolarScatter1() {
    let theta = linspace(PI64/4.0, PI64*2.0, num:8)
    let rho = vector<Float64>([19.0, 6.0, 12.0, 18.0, 16.0, 11.0, 15.0, 15.0])

    polarscatter(theta, rho)
    save("./tests/imgs/polar_scatter/polarScatter_1.svg", "svg")
    clear()
}

public func testPolarScatter() {
    testPolarScatter1()
}