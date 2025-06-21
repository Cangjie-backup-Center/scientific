package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.normal.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func gilbratLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    return -log(y) - 0.5 * log(2.0 * Float64.getPI()) - 0.5 * log(y) * log(y) - log(scale)
}

/*
 * Probability density function
 */
public func gilbratPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    return exp(gilbratLogPDF(x, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func gilbratCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    return normalCDF(log(y))
}

/*
 * Log of Cumulative probability density function
 */
public func gilbratLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let temp = gilbratCDF(x, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("gilbratLogCDF: return-value too small.")
    }
    return log(temp)
}

/*
 * ppf
 */
public func gilbratPPF(q: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("gilbratPPF: quantile out of bound.")
    }

    let temp = exp(normalPPF(q))
    return temp * scale + loc
}


/*
 * Mean
 */
public func gilbratMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return sqrt(Float64.getE()) * scale + loc
}

/*
 * Var
 */
public func gilbratVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return Float64.getE() * (Float64.getE() - 1.0) * scale * scale
}

/*
 * Std
 */
public func gilbratStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let temp = gilbratVar(loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("gilbratStd: return-value too small.")
    }

    return sqrt(temp)
}

@Test
public class TestGilbrat {
    @TestCase
    func testGilbrat(): Unit {
        @Assert(approxEqual(gilbratLogPDF(2.0, loc: 1.0, scale: 2.0), -1.1591650401637734, atol:1e-13))
        @Assert(approxEqual(gilbratLogCDF(2.0, loc: 1.0, scale: 2.0), -1.4101420880058386, atol:1e-13))
        @Assert(approxEqual(gilbratPPF(0.2, loc: 1.0, scale: 2.0),     1.8620223737636772, atol:1e-6))
        @Assert(approxEqual(gilbratMean(loc: 1.0, scale: 2.0),         4.297442541400256,  atol:1e-13))  
        @Assert(approxEqual(gilbratVar(loc: 1.0, scale: 2.0),         18.683097081886416,  atol:1e-13)) 
    }
}
