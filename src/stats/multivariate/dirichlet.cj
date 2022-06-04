package stats.multivariate

import linear.Vector
import stats.continuous.gammaLog


/*
 *  Log Probability density function.
 */
public func dirichletLogPDF(x: Vector<Float64>, alpha: Vector<Float64>): Float64 {
    if (x.getSize() != alpha.getSize()) {
        throw IllegalArgumentException("dirichletLogPDF: parameters dimensions incompatible.")
    }

    let k = x.getSize()
    var s = 0.0
    for (i in 0..k) {
        s += x[i]
    }

    if (s != 1.0) {
        throw IllegalArgumentException("dirichletLogPDF: sum of x should be 1.0")
    }

    var res1 = 0.0
    var res2 = 0.0
    var res3 = 0.0

    for (i in 0..k) {
        res1 += gammaLog(alpha[i])
        res3 += (alpha[i] - 1.0) * log(x[i])
    }

    res2 = gammaLog(sum(alpha))

    return - res1 + res2 + res3
}


/*
 *  Probability density function.
 */
public func dirichletPDF(x: Vector<Float64>, alpha: Vector<Float64>): Float64 {
    if (x.dims != alpha.dims) {
        throw IllegalArgumentException("dirichletPDF: parameters dimensions incompatible.")
    }

    let k = x.getSize()
    var s = 0.0
    for (i in 0..k) {
        s += x[i]
    }

    if (s != 1.0) {
        throw IllegalArgumentException("dirichletPDF: sum of x should be 1.0")
    }

    return exp(dirichletLogPDF(x, alpha))
}

/*
 * The mean of the Dirichlet distribution
 */
public func dirichletMean(alpha: Vector<Float64>): Vector<Float64> {
    let n = alpha.getSize()
    let res = Vector<Float64>(n)
    let s = sum(alpha)
    for(i in 0..n) {    
        res[i] = alpha[i] / s
    }

    return res
}

/*
 * The var of the Dirichlet distribution
 */
public func dirichletVar(alpha: Vector<Float64>): Vector<Float64> {
    let n = alpha.getSize()
    let res = Vector<Float64>(n)
    let s = sum(alpha)
    let temp = s * s * (s + 1.0)    //TODO:计算顺序可以优化防止溢出
    for(i in 0..n) {    
        res[i] = alpha[i] * (s - alpha[i]) / temp
    }

    return res
}

public func testDirichlet() {
    print("  + testDirichletLogPDF\n")
    let x = Vector.fromList([0.2, 0.2, 0.6])
    let alpha = Vector.fromList([0.4, 5.0, 15.0])
    assertApproxEqual(dirichletLogPDF(x, alpha), -1.2574327653159187, atol:1e-6)

    print("  + testDirichletPDF\n")
    assertApproxEqual(dirichletPDF(x, alpha),    0.2843831684937255,  atol:1e-6)

    print("  + testDirichletMean\n")
    let meanTrue = Vector.fromList([0.01960784, 0.24509804, 0.73529412])
    assertApproxEqual(dirichletMean(alpha), meanTrue, atol:1e-6)

    print("  + testDirichletVar\n")
    let varTrue = Vector.fromList([0.00089829, 0.00864603, 0.00909517])
    assertApproxEqual(dirichletVar(alpha),  varTrue,  atol:1e-6)
}