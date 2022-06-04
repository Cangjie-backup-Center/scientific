package stats.multivariate

import linear.*
from std import math.*
import utils.*
import numbers.assertApproxEqual
import stats.random.*
/*
 *  Probability density function.
 */
public func multiNormPDF(x: Vector<Float64>, mean: Vector<Float64>, cov: Matrix<Float64>): Float64 {
    let k = Float64(mean.getSize())
    let cov_inv = matInv(cov)
    let det_num = matDet(cov)

    let temp = (x - mean).toMatrix()
    let c = 2.0 * PI64
    return 1.0 / sqrt(pow(c, k) * det_num) * exp(- 0.5 * matprod(matprod(temp.transpose(), cov_inv), temp)[(0, 0)])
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

    let x = Vector.fromList([1.0, 1.0])
    let mean = Vector.fromList([1.0, 2.0])
    let cov = Matrix.fromMatrix([[1.0, 1.0], [1.0, 2.0]])
    let res = multiNormPDF(x, mean, cov)
    assertApproxEqual(res, 0.09653235263005393, atol:1e-6)

}