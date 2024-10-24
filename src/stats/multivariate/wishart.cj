package scientific.stats.multivariate

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*
import scientific.stats.random.*
import scientific.stats.continuous.multiGammaLog

/*
 *  Probability density function.
 *  df: number of degree of freedom
 */
public func wishartLogPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    if (cov.getRows() != cov.getCols() || det(cov) <= 0.0) {
        throw IllegalArgumentException("wishartLogPDF: cov is not a positive symmetric matrix.")
    }

    let d = Float64(df)
    let p = Float64(cov.getRows())
    let x_det = det(x)
    let cov_det = det(cov)
    let cov_inv = inv(cov)

    return (d - p - 1.0) * 0.5 * log(x_det) - d * p * 0.5 * log(2.0) - d * 0.5 * log(cov_det) 
        - multiGammaLog(d * 0.5, Int64(p)) - trace(cov_inv * x) * 0.5
}

public func wishartPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    if (cov.getRows() != cov.getCols() || det(cov) <= 0.0) {
        throw IllegalArgumentException("wishartPDF: cov is not a positive symmetric matrix.")
    }

    return exp(wishartLogPDF(x, df, cov))
}

public func wishartLogPDF(x: Vector<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    return wishartLogPDF(diag(x), df, cov)
}


public func wishartLogPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64> {
    let n = x.size()
    let res = empty<Float64>(n)
    let d = Float64(df)
    let p = 1.0

    let res1 = d * p * 0.5 * log(2.0)
    let res2 = multiGammaLog(d * 0.5, Int64(p))
    let res3 = res1 + res2

    for (i in 0..n) {
        res[i] = (d - p - 1.0) * 0.5 * log(x[i]) - res3 - d * 0.5 * log(cov) - x[i] / cov * 0.5
    }

    return res
}

public func wishartPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64> {
    let n = x.size()
    let res = empty<Float64>(n)
    let resLog = wishartLogPDF(x, df, cov)
    for(i in 0..n) {
        res[i] = exp(resLog[i])
    }
    return res
}

@Test
public class TestWishart {
    @TestCase
    func testWishart(): Unit {
        let x = vector([0.24197072, 0.2186801, 0.17771369, 0.1375705])
        let res = wishartLogPDF(x, 3, 1.0)
        let res_true = vector([-1.74939317, -1.78835126, -1.87158613, -1.97953317])
    
        @Assert(approxEqual(res, res_true, atol:1e-6))
    }

    /*
    let y = matrix([[2.0, 1.0], [1.0, 2.0]])
    let y_cov = matrix([[3.0, 2.0], [2.0, 3.0]])
    let y_res = wishartLogPDF(y, 6, y_cov)
    print("${y_res}\n")
    */
}
