package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*

import numbers.assertApproxEqual

/*
 * Log of Probability density function
 */
public func fLogPDF(x: Float64, dfn: Int64, dfd: Int64): Float64 {

    if(dfn <= 0 || dfd <= 0) {
        throw IllegalArgumentException("fLogPDF: freedom parameter should be positive.")
    }

    if(x <= 0.0) {
        throw IllegalArgumentException("fLogPDF: x be positive.")
    }

    let d1 = Float64(dfn)
    let d2 = Float64(dfd)

    return 0.5 * d2 * log(d2) + 0.5 * d1 * log(d1) + (0.5 * d1 - 1.0) * log(x) -
            0.5 * (d1 + d2) * log(d2 + d1 * x) - betaLog(0.5 * d1, 0.5 * d2)
}   


public func fLogPDF(x: Float64, dfn: Int64, dfd: Int64, loc: Float64, scale: Float64): Float64 {

    if(dfn <= 0 || dfd <= 0) {
        throw IllegalArgumentException("fLogPDF: freedom parameter should be positive.")
    }

    if(x <= 0.0) {
        throw IllegalArgumentException("fLogPDF: x be positive.")
    }

    let y = (x - loc) / scale
 
    return fLogPDF(y, dfn, dfd) - log(scale)
} 


/*
 * Probability density function
 */
public func fPDF(x: Float64, dfn: Int64, dfd: Int64): Float64 {

    if(dfn <= 0 || dfd <= 0) {
        throw IllegalArgumentException("fPDF: freedom parameter should be positive.")
    }

    if(x <= 0.0) {
        throw IllegalArgumentException("fPDF: x be positive.")
    }

    return exp(fLogPDF(x, dfn, dfd))
}  

public func fPDF(x: Float64, dfn: Int64, dfd: Int64, loc: Float64, scale: Float64): Float64 {

    if(dfn <= 0 || dfd <= 0) {
        throw IllegalArgumentException("fPDF: freedom parameter should be positive.")
    }

    if(x <= 0.0) {
        throw IllegalArgumentException("fPDF: x be positive.")
    }

    return exp(fLogPDF(x, dfn, dfd, loc, scale))
}  

/*
 * Mean of the distribution.
 */
public func fMean(dfn: Int64, dfd: Int64): Float64 {

    if(dfd <= 2) {
        return Inf64    //return infinite
    }

    let df2 = Float64(dfd)
    return df2 / (df2 - 2.0)
}  

public func fMean(dfn: Int64, dfd: Int64, loc: Float64, scale: Float64): Float64 {

    if(dfd <= 2 || scale == 0.0) {
        return Inf64    //return infinite
    }

    return fMean(dfn, dfd) * scale + loc
}  


/*
 * Var of the distribution.
 */
public func fVar(dfn: Int64, dfd: Int64): Float64 {

    if(dfd <= 4) {
        return Inf64    //return infinite
    }

    let df1 = Float64(dfn)
    let df2 = Float64(dfd)
    return 2.0 * df2 * df2 * (df1 + df2 - 2.0) / (df1 * (df2 - 2.0) * (df2 - 2.0) * (df2 - 4.0))
}  

public func fVar(dfn: Int64, dfd: Int64, loc: Float64, scale: Float64): Float64 {

    if(dfd <= 4) {
        return Inf64    //return infinite
    }

    return fVar(dfn, dfd) * scale * scale
}  


public func testF() {
    print("    - testF\n")
    assertApproxEqual(fLogPDF(2.0, 2, 3),           -2.118244650968008,    atol:1e-13)
    assertApproxEqual(fLogPDF(2.0, 2, 3, 1.0, 2.0), -1.4123523616893974,   atol:1e-13)
    assertApproxEqual(fPDF(2.0, 2, 3),              0.12024251094636325,   atol:1e-13)
    assertApproxEqual(fPDF(2.0, 2, 3, 1.0, 2.0),    0.24356964481437346,   atol:1e-13)
    assertApproxEqual(fMean(2, 3),                  3.0,                   atol:1e-13)
    assertApproxEqual(fMean(2, 3, 1.0, 2.0),        7.0,                   atol:1e-13)
    assertApproxEqual(fVar(2, 6),                   6.75,                  atol:1e-13)
    assertApproxEqual(fVar(2, 6, 1.0, 2.0),         27.0,                  atol:1e-13)
}