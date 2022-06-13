package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

/*
 * Log of Probability density function
 */
public func betaprimeLogPDF(x: Float64, a: Float64, b: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: input value x out of bound.")
    }

    if(a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    return (a - 1.0) * log(y) - (a + b) * log(1.0 + y) - betaLog(a, b) - log(scale)
}


/*
 * Probability density function
 */
public func betaprimePDF(x: Float64, a: Float64, b: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: input value x out of bound.")
    }

    if(a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    return exp(betaprimeLogPDF(x, a, b, loc: loc, scale: scale))
}


/*
 * Sample
 */
public func betaprimeSample(a: Float64, b: Float64) {

    if(a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    let r1 = gamSample(Float32(a), 1.0)
    let r2 = gamSample(Float32(b), 1.0)

    return r1 / r2
}


public func testBetaprime() {
    print("    - testBetaprime\n")
    assertApproxEqual(betaprimeLogPDF(3.0, 2.0, 2.0, loc: 2.0, scale: 2.0),     -1.2163953243244934,    atol:1e-13)
    assertApproxEqual(betaprimePDF(3.0, 2.0, 2.0, loc: 2.0, scale: 2.0),        0.2962962962962963,     atol:1e-13)
}