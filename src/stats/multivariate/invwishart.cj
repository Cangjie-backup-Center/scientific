package stats.multivariate



/*
 *  Probability density function.
 *  df为自由度，p为维度大小
 *  cov为一维，x为vector
 */

public func invwishartLogPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64> {
    let n = x.getSize()
    let res = Vector<Float64>(n)
    let d = Float64(df)
    let p = 1.0

    let res1 = d * p * 0.5 * log(2.0)
    let res2 = multiGammaLog(d * 0.5, Int64(p))
    let res3 = d * 0.5 * log(cov)
    let res4 = - res1 - res2 + res3

    for (i in 0..n) {
        res[i] = - (d + p + 1.0) * 0.5 * log(x[i]) - cov / x[i] * 0.5 + res4
    }

    return res
}

public func invwishartPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64> {
    let n = x.getSize()
    let res = Vector<Float64>(n)
    let resLog = invwishartLogPDF(x, df, cov)
    for(i in 0..n) {
        res[i] = exp(resLog[i])
    }
    return res
}

/*
 * cov为二维，x为matrix
 */
public func invwishartLogPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {

    if (cov.getRows() != cov.getCols() || matDet(cov) <= 0.0) {
        throw IllegalArgumentException("invwishartLogPDF: cov is not a positive symmetric matrix.")
    }

    let n = x.dims[0]
    let d = Float64(df)
    let p = Float64(n)
    let x_det = matDet(x)
    let cov_det = matDet(cov)

    let res1 = d * p * 0.5 * log(2.0)
    let res2 = multiGammaLog(d * 0.5, Int64(p))
    let res3 = d * 0.5 * log(cov_det)
    let res4 = - res1 - res2 + res3

    let res = - (d + p + 1.0) * 0.5 * log(x_det) - (trace(matprod(cov, matInv(x)))) * 0.5 + res4

    return res
}

public func invwishartPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    let resLog = invwishartLogPDF(x, df, cov)
    return exp(resLog)
}




public func testInvwishart() {
    print("  + testInvwishart\n")
    let x = Vector.fromList([0.24197072, 0.2186801, 0.17771369, 0.1375705])
    let res = invwishartLogPDF(x, 6, 1.0)
    let res_true =  Vector.fromList([0.83679977, 1.02154777, 1.32422305, 1.52738621])
    assertApproxEqual(res, res_true, atol:1e-6)


    let y = Matrix.fromMatrix([[2.0, 1.0], [1.0, 2.0]])
    let y_cov = Matrix.fromMatrix([[3.0, 2.0], [2.0, 3.0]])
    let y_true = -7.157852972354762
    let y_res = invwishartLogPDF(y, 6, y_cov)
    assertApproxEqual(y_true, y_res, atol:1e-6)
}