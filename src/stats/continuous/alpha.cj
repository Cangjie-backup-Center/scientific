package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*

import numbers.assertApproxEqual
import stats.normal.normalCDF


/*
 * Log of Probability density function
 */
public func alphaLogPDF(x: Float64, a: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaLogPDF: parameters should be positive.")
    }

    let t1 = normalCDF(a)

    return - 2.0 * log(x) - log(t1) - 0.5 * log(2.0 * PI64) - 0.5 * (a - 1.0 / x) * (a - 1.0 / x)
}


public func alphaLogPDF(x: Float64, a: Float64, loc: Float64, scale: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaLogPDF: parameters should be positive.")
    }

    if(scale == 0.0) {
        throw IllegalArgumentException("alphaPDF: scale cannot be 0.")
    }

    let y = (x - loc) / scale 

    return alphaPDF(y, a) - log(scale)
}


/*
 * Probability density function
 */
public func alphaPDF(x: Float64, a: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaPDF: parameters should be positive.")
    }

    return exp(alphaLogPDF(x, a))
}


public func alphaPDF(x: Float64, a: Float64, loc: Float64, scale: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaPDF: parameters should be positive.")
    }
    if(scale == 0.0) {
        throw IllegalArgumentException("alphaPDF: scale cannot be 0.")
    }

    return exp(alphaLogPDF(x, a, loc, scale))
}



/*
 * Cumulative probability density function
 */
public func alphaCDF(x: Float64, a: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaPDF: parameters should be positive.")
    }

    return normalCDF(a - 1.0 / x) / normalCDF(a)
}


/*
 * Log of cumulative probability density function
 */
public func alphaLogCDF(x: Float64, a: Float64): Float64 {
    if(x <= 0.0 || a <= 0.0) {
        throw IllegalArgumentException("alphaPDF: parameters should be positive.")
    }

    let temp = alphaCDF(x, a)

    if(temp < 0.000001) {
        throw IllegalArgumentException("alphaPDF: return-value too small.")
    }
    return log(alphaCDF(x, a))
}


public func testAlpha() {
    print("    - testAlpha\n")
    assertApproxEqual(alphaLogPDF(1.0, 2.0),    -1.3959256238757092,    atol:1e-13)
    assertApproxEqual(alphaPDF(1.0, 2.0),       0.24760374232796756,    atol:1e-13)
    assertApproxEqual(alphaCDF(1.0, 2.0),       0.8609310408460744,     atol:1e-13)
}