package stats.multivariate

import stats.continuous.multiGammaLog
import linear.Matrix
import linear.Vector

/*
 *  Probability density function.
 *  df为自由度，p为维度大小
 */
public func wishartLogPDF(x: Matrix<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    if (cov.getRows() != cov.getCols() || matDet(cov) <= 0.0) {
        throw IllegalArgumentException("wishartLogPDF: cov is not a positive symmetric matrix.")
    }

    let d = Float64(df)
    let p = Float64(cov.getRows())
    let x_det = matDet(x)
    let cov_det = matDet(cov)
    let cov_inv = matInv(cov)

    return (d - p - 1.0) * 0.5 * log(x_det) - d * p * 0.5 * log(2.0) - d * 0.5 * log(cov_det) 
        - multiGammaLog(d * 0.5, Int64(p)) - trace(matprod(cov_inv, x)) * 0.5
}

public func wishartLogPDF(x: Vector<Float64>, df: Int64, cov: Matrix<Float64>): Float64 {
    return wishartLogPDF(diag(x), df, cov)
}

// public func wishartLogPDF(x: Float64, df: Int64, cov: Tensor<Float64>): Float64 {

//     if(!cov.isMatrix()) {
//          throw IllegalArgumentException("wishartLogPDF: cov should be a matrix.")
//     }

//     let p = cov.dims[0] 
//     if(cov.getSize() == 1) {

//     } else {

//     }
// }


public func wishartLogPDF(x: Vector<Float64>, df: Int64, cov: Float64): Vector<Float64> {
    let n = x.getSize()
    let res = Vector<Float64>(n)
    let d = Float64(df)
    let p = 1.0

    let res1 = d * p * 0.5 * log(2.0)
    // let res2 = d * 0.5 * log(cov) 
    let res3 = multiGammaLog(d * 0.5, Int64(p))
    let res4 = res1 + res3

    for (i in 0..n) {
        // res[i] = (d - p - 1.0) * 0.5 * log(x[i]) - (1.0 / cov) * x[i] * 0.5 - res4
        res[i] = (d - p - 1.0) * 0.5 * log(x[i]) - x[i] * 0.5 - res4
    }

    return res
}

// public func supLogPDF(d: Float64, p: Float64, x: Float64, cov: Float64): Float64 {
//     return (d - p - 1.0) * 0.5 * log(x) - d * p * 0.5 * log(2.0) - d * 0.5 * log(cov) 
//         - multiGammaLog(d * 0.5, Int64(p)) - (1.0 / cov) * x * 0.5
// } 


public func testWishart() {
    print("  + testWishart\n")
    let x = Vector.fromList([0.24197072, 0.2186801, 0.17771369, 0.1375705])
    let res = wishartLogPDF(x, 3, 1.0)

    for(i in 0..4) {
        print("${res[i]} ")
    }
    print("\n")

    let y = Vector.fromList([1.0, 2.0])
    let y_cov = Matrix.fromMatrix([[2.0, 1.0], [1.0, 2.0]])
    let y_res = wishartLogPDF(y, 2, y_cov)
    print("${y_res}\n")
}