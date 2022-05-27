package stats.multivariate


/*
 *  Probability density function.
 */
public func matrixNormPDF(x: Matrix<Float64>, mean: Matrix<Float64>, rowcov: Matrix<Float64>, colcov: Matrix<Float64>): Float64 {
    if (x.dims != mean.dims || x.dims[0] != rowcov.dims[0] || x.dims[1] != colcov.dims[0] ||
        rowcov.dims[0] != rowcov.dims[1] || colcov.dims[0] != colcov.dims[1]) {
        throw IllegalArgumentException("multiNormPDF: parameters dimensions incompatible.") 
    }

    let x_flatten = flatten(x.transpose())
    let mean_flatten = flatten(mean.transpose())
    let cov = kron(colcov, rowcov)

    return multiNormPDF(x_flatten, mean_flatten, cov)
}

/*
 *  Log Probability density function.
 */
public func matrixNormLogPDF(x: Matrix<Float64>, mean: Matrix<Float64>, rowcov: Matrix<Float64>, colcov: Matrix<Float64>): Float64 {
    if (x.dims != mean.dims || x.dims[0] != rowcov.dims[0] || x.dims[1] != colcov.dims[0] ||
        rowcov.dims[0] != rowcov.dims[1] || colcov.dims[0] != colcov.dims[1]) {
        throw IllegalArgumentException("multiNormLogPDF: parameters dimensions incompatible.") 
    }

    return log(matrixNormPDF(x, mean, rowcov, colcov))
}

public func testMatrixNorm() {
    print("  + testMatrixNormPDF\n")
    let x = Matrix.fromMatrix([[0.1, 1.1], [2.1, 3.1], [4.1, 5.1]])
    let mean = Matrix.fromMatrix([[0.0, 1.0], [2.0, 3.0], [4.0, 5.0]])
    let u = diag(Vector.fromList([1.0, 2.0, 3.0]))
    let v = diag(Vector.fromList([0.3, 0.3]))
    let res = matrixNormPDF(x, mean, u, v)
    assertApproxEqual(res, 0.023410202050005054, atol:1e-6)
}
