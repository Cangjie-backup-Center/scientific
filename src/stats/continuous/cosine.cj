package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

/*
 * Log of Probability density function
 */
public func cosineLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < -PI64 || y > PI64) {
        throw IllegalArgumentException("cosineLogPDF: input value x out of bound.")
    }

    return log(1.0 + cos(y)) - log(2.0) - log(PI64) - log(scale)

}

/*
 * Probability density function
 */
public func cosinePDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < -PI64 || y > PI64) {
        throw IllegalArgumentException("cosineLogPDF: input value x out of bound.")
    }

    return exp(cosineLogPDF(x, loc: loc, scale: scale))

}

/*
 * Mean
 */
public func cosineMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return loc
}

/*
 * Var
 */
public func cosineVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let temp = PI64 * PI64 / 3.0 - 2.0
    return temp * scale * scale

}

/*
 * Std
 */
public func cosineStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let temp = cosineVar(loc: loc, scale: scale)

    if(temp < 0.000001) {
        throw IllegalArgumentException("cosineStd: return-value too small.")
    }

    return sqrt(temp)

}

public func testCosine() {
    print("    - testCosine\n")
    assertApproxEqual(cosineLogPDF(2.0, loc: 1.0, scale: 2.0),        -1.9010391689042847,    atol:1e-13)
    assertApproxEqual(cosineMean(loc: 1.0, scale: 2.0),               1.0,                    atol:1e-13)  
    assertApproxEqual(cosineVar(loc: 1.0, scale: 2.0),                5.159472534785811,      atol:1e-13)  
}