package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import numbers.assertApproxEqual
import numbers.Float
import numbers.exp
import numbers.log


/*
 * Log of Probability density function
 */
public func moyallLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale   

    let res = - 0.5 * (y + exp(-y)) - 0.5 * log(2.0 * PI64)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func moyallPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    let temp = moyallLogPDF(x, loc: loc, scale: scale)
    return exp(temp)
}


/*
 * Cumulative probability density function
 */
public func moyallCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("moyallCDF: input value out of bound.")
    }

    let res = unsafe{ erfc(exp(- 0.5 * y) / sqrt(2.0)) }
    return res
}


/*
 * Cumulative probability density function
 */
public func moyallLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("moyallLogCDF: input value out of bound.")
    }

    let temp = moyallCDF(x, loc: loc, scale: scale)

    if(temp < 0.000001) {
        throw IllegalArgumentException("moyallLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func moyallPPF(q: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    if(q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("moyallPPF: quantile out of bound.")
    }

    let temp = - 1.0 / sqrt(2.0) * unsafe{ ndtri(0.5 * q) }
    let res = -log(2.0 * temp * temp)
    return res * scale + loc
}


public func testMoyall() {
    print("    - testMoyall\n")
    assertApproxEqual(moyallLogPDF(3.0, loc: 2.0, scale: 1.0),    -1.6028782537903938,    atol:1e-13)
    assertApproxEqual(moyallLogCDF(3.0, loc: 2.0, scale: 1.0),    -0.6085074933067561,    atol:1e-13)
    assertApproxEqual(moyallPPF(0.7, loc: 2.0, scale: 1.0),       3.9073598213026015,     atol:1e-13)
}





