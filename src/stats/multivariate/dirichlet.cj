package stats.multivariate

import stats.continuous.gammaLog


/*
 *  Probability density function.
 */
public func dirichletLogPDF(x: Tensor<Float64>, alpha: Tensor<Float64>): Float64 {
    if(!x.isVector() || !alpha.isVector()) {
        throw IllegalArgumentException("dirichletLogPDF: parameters should be a vector.")
    }

    if(x.dims != alpha.dims) {
        throw IllegalArgumentException("dirichletLogPDF: parameters dimensions incompatible.")
    }

    let k = x.getSize()
    var s = 0.0
    for(i in 0..k) {
        s += x[i]
    }

    if(s != 1.0) {
        throw IllegalArgumentException("dirichletLogPDF: sum of x should be 1.0")
    }

    var res1 = 0.0
    var res2 = 0.0
    var res3 = 0.0

    for(i in 0..k) {
        res1 += gammaLog(alpha[i])
        res3 += (alpha[i] - 1.0) * log(x[i])
    }

    res2 = gammaLog(sum(alpha))

    return - res1 + res2 + res3
}


public func testDirichlet() {
    print("  + testDirichletLogPDF\n")
    let x = Tensor.fromList([0.2, 0.2, 0.6])
    let alpha = Tensor.fromList([0.4, 5.0, 15.0])
    assertApproxEqual(dirichletLogPDF(x, alpha), -1.2574327653159187, atol:1e-6)
}