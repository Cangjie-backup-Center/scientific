package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import numbers.assertApproxEqual

public class Dstats {
    var mu: Float64
    var variance: Float64
    var skew: Float64
    var kurtosis: Float64

    init(mu: Float64, variance: Float64, skew: Float64, kurtosis: Float64) {
        this.mu = mu
        this.variance = variance
        this.skew = skew
        this.kurtosis = kurtosis
    }
}

/*
 * Log of Probability density function
 */
public func arcsineLogPDF(x: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("arcsineLogPDF: x out of bound.")
    }

    return - log(PI64) - 0.5 * log(x) - 0.5 * log(1.0 - x)
}


public func arcsineLogPDF(x: Float64,  loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("arcsineLogPDF: x out of bound.")
    }

    if(scale == 0.0) {
        throw IllegalArgumentException("arcsineLogPDF: scale cannot be 0.")
    }

    return arcsineLogPDF(y) - log(scale)
}

/*
 * Probability density function
 */
public func arcsinePDF(x: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("arcsinePDF: x out of bound.")
    }

    return exp(arcsineLogPDF(x))
}

public func arcsinePDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("arcsinePDF: x out of bound.")
    }

    if(scale == 0.0) {
        throw IllegalArgumentException("arcsinePDF: scale cannot be 0.")
    }

    return arcsinePDF(y) / scale
}


/*
 * Cumulative probability density function
 */
public func arcsineCDF(x: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("arcsineCDF: x out of bound.")
    }

    return 2.0 / PI64 * asin(sqrt(x)) 
}


public func arcsineCDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("arcsineCDF: x out of bound.")
    }

    return arcsineCDF(y) / scale
}

/*
 * Log of cumulative probability density function
 */
public func arcsineLogCDF(x: Float64): Float64 {

    if(x <= 0.0 || x >= 1.0) {
        throw IllegalArgumentException("arcsineLogCDF: x out of bound.")
    }

    return log(arcsineLogCDF(x))
}

public func arcsineLogCDF(x: Float64, loc: Float64, scale: Float64): Float64 {

    let y = (x - loc) / scale

    if(y <= 0.0 || y >= 1.0) {
        throw IllegalArgumentException("arcsineLogCDF: x out of bound.")
    }

    return arcsineLogCDF(x) - log(scale)
}

/*
 * ppf
 */
public func arcsinePPF(q: Float64): Float64 {

    if(q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("arcsinePPF: q out of bound.")
    }

    let temp = sin(PI64 * 0.5 * q)
    return temp * temp
}

public func arcsinePPF(q: Float64, loc: Float64, scale: Float64): Float64 {

    if(q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("arcsinePPF: q out of bound.")
    }

    let temp = sin(PI64 * 0.5 * q)
    return temp * temp * scale + loc
}


/*
 * stats info: (mu, var, skew, kurtosis)
 */
public func arcsineStats(): Dstats {
    return Dstats(0.5, 1.0 / 8.0, 0.0, - 3.0 / 2.0)
}


/*
 * entropy of the RV
 */
public func arcsineEntropy(): Float64 {
    return -0.24156447527049044468
}



public func testArcsine() {
    print("    - testArcsine\n")
    print("arcsine: ${arcsineLogPDF(1.2, 1.0, 2.0)}\n")
    assertApproxEqual(arcsineLogPDF(1.2, 1.0, 2.0),    -0.6339042620834093,    atol:1e-13)
    assertApproxEqual(arcsineLogCDF(1.2, 1.0, 2.0),    -1.5855614147303536,    atol:1e-13)
    assertApproxEqual(arcsinePPF(0.2, 1.0, 2.0),       1.1909830056250525,     atol:1e-13)
}

