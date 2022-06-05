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
    if(x.dims != mean.dims) {
        throw IllegalArgumentException("multiNormLogPDF: parameters dimensions incompatible.")
    }
    let k = Float64(mean.getSize())
    let cov_inv = matInv(cov)
    let cov_det = matDet(cov)

    let temp = (x - mean).toMatrix()
    let c = 2.0 * PI64
    return - 0.5 * matprod(matprod(temp.transpose(), cov_inv), temp)[(0, 0)] - 0.5 * k * log(c) - 0.5 * log(cov_det)
}

/*
 *  Probability density function.
 */
public func multiNormPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64 {

    if(x.dims != mean.dims) {
        throw IllegalArgumentException("multiNormPDF: parameters dimensions incompatible.")
    }
    
    return exp(multiNormLogPDF(x, mean, cov))
}

/*
 * sample
 */
public func multiNormSample(r: Random, mean: Vector<Float64>, cov: Matrix<Float64>): Vector<Float64> {
    let n = mean.getSize()

    let cov_chol = cholesky(cov)
    let x = randn(r, n, 1, 0.0, 1.0)
    let res = matprod(cov_chol, x).toVector() + mean
    return res
}


public func testMultiNorm() {
    print("  + testMultiNormPDF\n")

    let x = Vector([1.0, 1.0])
    let mean = Vector([1.0, 2.0])
    let cov = Matrix([[1.0, 1.0], [1.0, 2.0]])
    let res = multiNormPDF(x, mean, cov)
    assertApproxEqual(res, 0.09653235263005393, atol:1e-6)

}