package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func waldLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale   

    if (y < 0.0) {
        throw IllegalArgumentException("waldLogPDF: input value out of bound.")
    }

    return invgaussLogPDF(x, 1.0, loc: loc, scale: scale)
}

/*
 * Probability density function
 */
public func waldPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("waldPDF: input value out of bound.")
    }

    let temp = waldLogPDF(x, loc: loc, scale: scale)
    return exp(temp)
}

/*
 * Cumulative probability density function
 */
public func waldCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("waldCDF: input value out of bound.")
    }

    let res = invgaussCDF(x, 1.0, loc: loc, scale: scale)
    return res
}

/*
 * Cumulative probability density function
 */
public func waldLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("waldLogCDF: input value out of bound.")
    }

    let temp = waldCDF(x, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("waldLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * compute the mean
 */
public func waldMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return scale + loc
}


/*
 * compute the var
 */
public func waldVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return scale * scale
}

/*
 * compute the std
 */
public func waldStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return scale
}


@Test
public class TestWald {
    @TestCase
    func testWald(): Unit {
        @Assert(approxEqual(waldLogPDF(2.0, loc: 1.0, scale: 2.0), -0.8223649429247001, atol:1e-13))
        @Assert(approxEqual(waldLogCDF(2.0, loc: 1.0, scale: 2.0), -1.0079249189506223, atol:1e-13))
    }
}
