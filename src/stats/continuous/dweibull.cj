package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func dweibullLogPDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullLogPDF: shape parameter out of bound.")
    }

    let temp = abs(y)
    return log(0.5 * c) + (c - 1.0) * log(temp) - pow(temp, c) - log(scale)
}

/*
 * Probability density function
 */
public func dweibullPDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullPDF: shape parameter out of bound.")
    }

    return exp(dweibullLogPDF(x, c, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func dweibullCDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullCDF: shape parameter out of bound.")
    }

    let temp = 0.5 * exp(-pow(abs(y), c))
    var res = 0.0
    if (y > 0.0) {
        res = 1.0 - temp
    } else {
        res = temp
    }
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func dweibullLogCDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullLogCDF: shape parameter out of bound.")
    }

    let temp = dweibullCDF(x, c, loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("dweibullCDF: return-value too small.")
    }
    return log(temp)
}


/*
 * ppf
 */
public func dweibullPPF(q: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("dweibullPPF: quantile out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullPPF: shape parameter out of bound.")
    }

    var temp = 0.0
    if (q <= 0.5) {
        temp = 2.0 * q
    } else {
        temp = 2.0 * (1.0 - q)
    }
    temp = pow(-log(temp), 1.0 / c)

    var res = 0.0
    if (q <= 0.5) {
        res = -temp
    } else {
        res = temp
    }
    return res * scale + loc
}


/*
 * Sample
 */
public func dweibullSample(r: Random, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (c <= 0.0) {
        throw IllegalArgumentException("dweibullPPF: shape parameter out of bound.")
    }

    let r1 = r.nextFloat64()
    let r2 = weibull_minSample(r, c)
    var res = 0.0
    if (r1 >= 0.5) {
        res = r2
    } else {
        res = -r2
    }
    return res * scale + loc
}

@Test
public class TestDweibull {
    @TestCase
    func testDweibull(): Unit {
        @Assert(approxEqual(dweibullLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.6362943611198906,  atol:1e-13))
        @Assert(approxEqual(dweibullLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -0.49331383991265343, atol:1e-13))
        @Assert(approxEqual(dweibullPPF(0.2, 2.0, loc: 1.0, scale: 2.0),    -0.9144615241619822,  atol:1e-13))
    }
}
