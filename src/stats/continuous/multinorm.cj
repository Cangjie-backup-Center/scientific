package stats.continuous

import linear.*
from std import math.*
import utils.*
/*
 *  Probability density function.
 */
public func multiNormPDF(x: Tensor<Float64>, mean: Tensor<Float64>, cov: Tensor<Float64>): Float64 {
    if (!cov.isMatrix()) {
        throw IllegalArgumentException("multiNormPDF: input should be a matrix.")
    }

    let k = Float64(mean.getSize())
    let cov_inv = matInv(cov)
    let det_num = matDet(cov)

    let temp = tensorMinus(x, mean).toMatrix()
    return 1.0 / sqrt(pow(2.0 * PI64, k) * det_num) * exp(- 0.5 * matprod(matprod(temp.transpose(), cov_inv), temp)[(0, 0)])
}



public func testMultiNorm() {
    print("  + testMultiNormPDF\n")

    let x = Tensor.fromList([1.0, 1.0])
    let mean = Tensor.fromList([1.0, 2.0])
    let cov = Tensor.fromMatrix([[1.0, 1.0], [1.0, 2.0]])
    let res = multiNormPDF(x, mean, cov)
    assertApproxEqual(res, 0.09653235263005393, atol:1e-6)

    return
}