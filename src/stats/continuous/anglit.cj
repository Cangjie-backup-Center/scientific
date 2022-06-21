package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import numbers.assertApproxEqual

/*
 * Log of Probability density function
 */
public func anglitLogPDF(x: Float64): Float64 {

    if(x < (-PI64 * 0.25) || x > PI64 * 0.25) {
        throw IllegalArgumentException("anglitLogPDF: input value x out of bound.")
    }

    return log(anglitPDF(x))
}

public func anglitLogPDF(x: Float64, loc: Float64, scale: Float64): Float64 {
    if(x < (-PI64 * 0.25) || x > PI64 * 0.25) {
        throw IllegalArgumentException("anglitLogPDF: input value x out of bound.")
    }

    let y = (x - loc) / scale
    return anglitLogPDF(y) - log(scale)
}

/*
 * Probability density function
 */
public func anglitPDF(x: Float64): Float64 {

    if(x < (-PI64 * 0.25) || x > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }
    return cos(2.0 * x)
}

public func anglitPDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale
    if(y < (-PI64 * 0.25) || y > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }

    return anglitPDF(y) / scale
}


/*
 * Cumulative probability density function
 */
public func anglitCDF(x: Float64): Float64 {
    if(x < (-PI64 * 0.25) || x > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }

    return 0.5 + 0.5 * sin(2.0 * x)
}


public func anglitCDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y < (-PI64 * 0.25) || y > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }

    return anglitCDF(y) / scale
}


/*
 * Cumulative probability density function
 */
public func anglitLogCDF(x: Float64): Float64 {

    if(x < (-PI64 * 0.25) || x > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }

    let temp = anglitCDF(x)
    if(temp < 0.000001) {
        throw IllegalArgumentException("alphaPDF: return-value too small.")
    }
    return log(temp)
}


public func anglitLogCDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y < (-PI64 * 0.25) || y > PI64 * 0.25) {
        throw IllegalArgumentException("anglitPDF: input value x out of bound.")
    }

    return anglitLogCDF(y) - log(scale)
}


/*
 * compute the mean
 */
public func anglitMean(loc: Float64, scale: Float64): Float64 {
    return loc
}


/*
 * compute the var
 */
public func anglitVar(loc: Float64, scale: Float64): Float64 {
    return (PI64 * PI64 / 16.0 - 0.5) * scale * scale
}

/*
 * compute the std
 */
public func anglitStd(loc: Float64, scale: Float64): Float64 {
    return sqrt(anglitVar(loc, scale))
}

public func testAnglit() {
    print("    - testAnglit\n")
    assertApproxEqual(anglitLogPDF(1.0, 2.0, 3.0),    -1.3395542196347185,   atol:1e-13)
    assertApproxEqual(anglitPDF(1.0, 2.0, 3.0),       0.2619624202589827,    atol:1e-13)
    assertApproxEqual(anglitLogCDF(1.0),              -0.04641184552918023,  atol:1e-13)
    assertApproxEqual(anglitCDF(1.0),                 0.9546487134128409,    atol:1e-13)
    assertApproxEqual(anglitMean(2.0, 3.0),           2.0,                   atol:1e-13)
    assertApproxEqual(anglitVar(2.0, 3.0),            1.0516524756127639,    atol:1e-13)
    assertApproxEqual(anglitStd(2.0, 3.0),            1.0255010851348545,    atol:1e-13)
}





