package stats.multivariate

import linear.*
from std import math.*
import utils.*
import numbers.assertApproxEqual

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

public func testMultiNorm() {
    print("  + testMultiNormPDF\n")

    let x = Vector.fromList([1.0, 1.0])
    let mean = Vector.fromList([1.0, 2.0])
    let cov = Matrix.fromMatrix([[1.0, 1.0], [1.0, 2.0]])
    let res = multiNormPDF(x, mean, cov)
    assertApproxEqual(res, 0.09653235263005393, atol:1e-6)


    // let temp = Tensor.fromMatrix([[1.0]])
    // for(i in 0..1) {
    //     for(j in 0..1) {
    //         print("${temp[(i, j)]}\n")
    //     }
    // }
    let temp = Matrix.fromMatrix([[1.0, 2.0], [3.0, 4.0]])
    let array1 = flatten(temp)
    let array2 = flatten(temp, order: false)

    for(i in 0..4) {
        print("${array1[i]} ")
    }
    print("\n")

    for(i in 0..4) {
        print("${array2[i]} ")
    }
    print("\n")


    let kron1 = Matrix.fromMatrix([[1.0, 2.0], [3.0, 1.0]])
    let kron2 = Matrix.fromMatrix([[0.0, 3.0], [2.0, 1.0]])
    let res_kron = kron(kron1, kron2)
    for(i in 0..4) {
        for(j in 0..4) {
            print("${res_kron[(i ,j)]} ")
        }
        print("\n")
    }
    return
}