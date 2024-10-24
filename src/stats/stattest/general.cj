package scientific.stats.stattest

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.normal.normalCDF
import scientific.stats.continuous.tCDF

public func norm_finish(z: Float64, alternative: String) {
    var prob: Float64
    if (alternative == "less") {
        prob = normalCDF(z)
    } else if (alternative == "greater") {
        prob = 1.0 - normalCDF(z)
    } else if (alternative == "two-sided") {
        prob = 2.0 * (1.0 - normalCDF(abs(z)))
    } else {
        throw IllegalArgumentException("norm_finish: unknown alternative")
    }
    return prob
}

public func ttest_finish(df: Int64, t: Float64, alternative: String) {
    var prob: Float64
    if (alternative == "less") {
        prob = tCDF(t, df)
    } else if (alternative == "greater") {
        prob = tCDF(-t, df)
    } else if (alternative == "two-sided") {
        prob = tCDF(-abs(t), df) * 2.0
    } else {
        throw IllegalArgumentException("ttest_finish: unknown alternative")
    }
    return prob
}