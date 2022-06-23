package stats.continuous

from std import time.*
import stats.random.*
import stats.utils.*


public func uniformPDF(x: Float64, start: Float64, end: Float64) {
    if (end <= start) {
        throw IllegalArgumentException("uniform: must have end > start")
    }
    if (x < start || x > end) {
        return 0.0
    } else {
        return 1.0 / (end - start)
    }
}

public func uniformCDF(x: Float64, start: Float64, end: Float64) {
    if (end <= start) {
        throw IllegalArgumentException("uniform: must have end > start")
    }
    if (x < start) {
        return 0.0
    } else if (x > end) {
        return 1.0
    } else {
        return (x - start) / (end - start)
    }
}

public func uniformSample(m: Random, start: Float64, end: Float64): Float64 {
    let r = m.nextFloat64()
    return start + r * (end - start)
}

public func testUniform() {
    print("    - test Uniform:\n")
    assertApproxEqual(uniformPDF(0.0, 1.0, 3.0), 0.0)
    assertApproxEqual(uniformPDF(2.0, 1.0, 3.0), 0.5)
    assertApproxEqual(uniformPDF(2.5, 1.0, 3.0), 0.5)
    assertApproxEqual(uniformPDF(4.0, 1.0, 3.0), 0.0)
    assertApproxEqual(uniformCDF(0.0, 1.0, 3.0), 0.0)
    assertApproxEqual(uniformCDF(2.0, 1.0, 3.0), 0.5)
    assertApproxEqual(uniformCDF(2.5, 1.0, 3.0), 0.75)
    assertApproxEqual(uniformCDF(4.0, 1.0, 3.0), 1.0)
}
