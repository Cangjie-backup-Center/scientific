package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

foreign func hyp2f1(a: Float64, b: Float64, c: Float64, x: Float64): Float64

/*
 * Log of Probability density function
 */
public func gausshyperLogPDF(x: Float64, a: Float64, b: Float64, c: Float64, z: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("gausshyperLogPDF: input value x out of bound.")
    }

    if(a <= 0.0 || b <= 0.0 || z <= -1.0) {
        throw IllegalArgumentException("gausshyperLogPDF: shape parameter out of bound.")
    }

    //print("hyp2f1(2,2,4,-2): ${unsafe{ hyp2f1(2.0, 2.0, 4.0, -2.0) }}\n"): hyp2f1 overflow error
    let t = unsafe{ hyp2f1(c, a, a + b, -z) }
    let temp = gammaLog(a + b) - gammaLog(a) - gammaLog(b) - log(t)
    return (a - 1.0) * log(y) + (b - 1.0) * log(1.0 - y) - c * log(1.0 + z * y) + temp - log(scale)

}

/*
 * Probability density function
 */
public func gausshyperPDF(x: Float64, a: Float64, b: Float64, c: Float64, z: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("gausshyperPDF: input value x out of bound.")
    }

    if(a <= 0.0 || b <= 0.0 || z <= -1.0) {
        throw IllegalArgumentException("gausshyperPDF: shape parameter out of bound.")
    }

    return exp(gausshyperLogPDF(x, a, b, c, z, loc: loc, scale: scale))

}


public func testGausshyper() {
    print("    - testGausshyper\n")
    gausshyperLogPDF(2.0, 2.0, 2.0, 2.0, 2.0, loc: 1.0, scale: 2.0)
    //assertApproxEqual(gausshyperLogPDF(2.0, 2.0, 2.0, 2.0, 2.0, loc: 1.0, scale: 2.0),    -0.45602932862278145,    atol:1e-13)
}