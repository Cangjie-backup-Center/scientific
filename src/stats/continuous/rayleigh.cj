package stats.continuous

from std import math.*

import stats.utils.*
import stats.random.*

/*
 * Probability density function for rayleigh distribution
 */
public func rayleighPDF(x: Float64, sigma: Float64): Float64 {
    return x / (sigma * sigma) * exp(- x * x / (2.0 * sigma * sigma))
}

public func rayleighSample(m: Random, sigma: Float64): Float64{
    var u: Float64 = m.nextFloat64()
    var x: Float64 = - 2.0 * log(u)
    x = sigma * sqrt(x)
    return x
}

public func testRayleigh() {
    print("    - testRayleigh\n")

    // Test for PDF of Rayleigh distribution
    assertApproxEqual(rayleighPDF(1.0, 1.0), 0.6065306597126334,    atol:1e-13)
    assertApproxEqual(rayleighPDF(2.0, 1.0), 0.2706705664732254,    atol:1e-13)
    assertApproxEqual(rayleighPDF(3.0, 1.0), 0.03332698961472693,   atol:1e-13)
    assertApproxEqual(rayleighPDF(4.0, 1.0), 0.0013418505116100476, atol:1e-13)
    assertApproxEqual(rayleighPDF(5.0, 1.0), 1.863326586039334e-05, atol:1e-13)
}
