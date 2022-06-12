package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*

import numbers.assertApproxEqual


/*
 * Log of Probability density function
 */
public func tLogPDF(x: Float64, df: Int64, loc: Float64, scale : Float64): Float64 {

    if(df <= 0) {
        throw IllegalArgumentException("tLogPDF: freedom parameter df should be positive.")
    }

    var y = 1.0
    if(scale == 0.0) {
        throw IllegalArgumentException("tLogPDF: scale cannot be 0.")
    }
    y = (x - loc) / scale

    return tLogPDF(y, df) -  log(scale)
}   

public func tLogPDF(x: Float64, df: Int64): Float64 {
    if(df <= 0) {
        throw IllegalArgumentException("tLogPDF: freedom parameter df should be positive.")
    }

    let d = Float64(df)
    return gammaLog((d + 1.0) * 0.5) - gammaLog(d * 0.5) - 0.5 * (log(PI64) + log(d)) - 0.5 * (d + 1.0) * log(1.0 + x * x / d)
}


/*
 * Probability density function
 */
public func tPDF(x: Float64, df: Int64, loc: Float64, scale : Float64): Float64 {

    if(scale == 0.0) {
        throw IllegalArgumentException("tPDF: scale cannot be 0.")
    }
    if(df <= 0) {
        throw IllegalArgumentException("tPDF: freedom parameter df should be positive.")
    }

    return exp(tLogPDF(x, df, loc, scale))
}   

public func tPDF(x: Float64, df: Int64): Float64 {

    if(df <= 0) {
        throw IllegalArgumentException("tPDF: freedom parameter df should be positive.")
    }

    return exp(tLogPDF(x, df))
}   


/*
 * Mean of the distribution.
 */
public func tMean(df: Int64, loc: Float64, scale : Float64): Float64 {

    if(df < 2 || scale == 0.0) {
        return Inf64    //return infinite
    }

    return loc
}   


/*
 * Var of the distribution.
 */
public func tVar(df: Int64, loc: Float64, scale : Float64): Float64 {

    if(df <= 2 || scale == 0.0) {
        return Inf64    //return infinite
    }
    let d = Float64(df)
    return d / (d - 2.0) * scale * scale
}   


public func testT() {
    print("    - testStudent's t\n")
    assertApproxEqual(tLogPDF(1.0, 2, 1.0, 2.0), -1.732867951399863,  atol:1e-6)
    assertApproxEqual(tPDF(1.0, 2, 1.0, 2.0),    0.1767766952966369,  atol:1e-6)
    assertApproxEqual(tMean(4, 3.0, 2.0),        3.0,                 atol:1e-6)
    assertApproxEqual(tVar(4, 3.0, 2.0),         8.0,                 atol:1e-6)

}
