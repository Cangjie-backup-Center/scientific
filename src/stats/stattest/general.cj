package stats.stattest

import stats.normal.normalCDF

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
