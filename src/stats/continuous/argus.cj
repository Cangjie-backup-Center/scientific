package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import numbers.assertApproxEqual
import stats.normal.normalPDF
import stats.normal.normalCDF

/*
 * Log of Probability density function
 */
public func argusLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("argusLogPDF: input value x out of bound.")
    }

    if(k <= 0.0) {
        throw IllegalArgumentException("argusLogPDF: shape parameter k out of bound.")
    }

    return 3.0 * log(k) - 0.5 * log(2.0 * PI64) - log(helpSF(k)) + log(y) + 0.5 * log(1.0 - y * y) 
            + (- 0.5 * k * k * (1.0 - y * y)) - log(scale)
}



/*
 * Probability density function
 */
public func argusPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("argusLogPDF: input value x out of bound.")
    }

    if(k <= 0.0) {
        throw IllegalArgumentException("argusLogPDF: shape parameter k out of bound.")
    }

    return exp(argusLogPDF(x, k, loc: loc, scale: scale))
}


/*
 * Survival function
 */
public func argusSF(x: Float64, k: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("argusLogPDF: input value x out of bound.")
    }

    if(k <= 0.0) {
        throw IllegalArgumentException("argusLogPDF: shape parameter k out of bound.")
    }

    let temp = k * sqrt(1.0 - x * x)
    return  helpSF(temp) / helpSF(k)
}


public func helpSF(k: Float64): Float64 {
    return normalCDF(k) - k * normalPDF(k) - 0.5
}


/*
 * Cumulative probability density function
 */
public func argusCDF(x: Float64, k: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("argusCDF: input value x out of bound.")
    }

    if(k <= 0.0) {
        throw IllegalArgumentException("argusCDF: shape parameter k out of bound.")
    }

    return  1.0 - argusSF(x, k)
}

// public func argusCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {


/*
 * Log of probability density function
 */
public func argusLogCDF(x: Float64, k: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("argusLogCDF: input value x out of bound.")
    }

    if(k <= 0.0) {
        throw IllegalArgumentException("argusLogCDF: shape parameter k out of bound.")
    }

    let temp = argusCDF(x, k)

    if(temp < 0.000001) {
        throw IllegalArgumentException("argusLogCDF: return-value too small.")
    }

    return log(temp)
}

// public func argusLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {


public func testArgus() {
    print("    - testArgus\n")
    assertApproxEqual(argusPDF(0.2, 1.0),                             0.4867897904846194,    atol:1e-13)
    assertApproxEqual(argusCDF(0.2, 1.0),                             0.04869236463755611,   atol:1e-13)
    assertApproxEqual(argusLogCDF(0.2, 1.0),                          -3.022233044808508,    atol:1e-13)
    assertApproxEqual(argusLogPDF(1.2, 1.0, loc: 1.0, scale: 2.0),    -2.105831422585523,    atol:1e-13)
    //assertApproxEqual(argusCDF(1.2, 1.0, loc: 1.0, scale: 2.0),    -4.408399722876413,    atol:1e-13)  //与scipy结果不一致
}
