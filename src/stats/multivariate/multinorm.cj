package stats.multivariate

import linear.*
from std import math.*
import utils.*
import numbers.assertApproxEqual
import stats.random.*


/*
 *  Log of Probability density function.
 */
public func multiNormLogPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64 {
    if (x.size() != mean.size()) {
        throw IllegalArgumentException("multiNormLogPDF: parameters dimensions incompatible.")
    }
    let k = Float64(mean.size())
    let cov_inv = matInv(cov)
    let cov_det = matDet(cov)

    let temp = (x - mean).toMatrix()
    let c = 2.0 * PI64
    return - 0.5 * prod(prod(temp.transpose(), cov_inv), temp)[0,0] - 0.5 * k * log(c) - 0.5 * log(cov_det)
}

/*
 *  Probability density function.
 */
public func multiNormPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64 {
    if (x.size() != mean.size()) {
        throw IllegalArgumentException("multiNormPDF: parameters dimensions incompatible.")
    }
    
    return exp(multiNormLogPDF(x, mean, cov))
}

/*
 * sample
 */
public func multiNormSample(r: Random, mean: Vector<Float64>, cov: Matrix<Float64>): Vector<Float64> {
    let n = mean.size()

    let cov_chol = cholesky(cov)
    let x = randn(r, n, 0.0, 1.0)
    let res = cov_chol * x + mean
    return res
}


public func testMultiNorm() {
    print("  + testMultiNormPDF\n")

    let x = vector([1.0, 1.0])
    let mean = vector([1.0, 2.0])
    let cov = matrix([[1.0, 1.0], [1.0, 2.0]])
    let res = multiNormPDF(x, mean, cov)
    assertApproxEqual(res, 0.09653235263005393, atol:1e-6)

}