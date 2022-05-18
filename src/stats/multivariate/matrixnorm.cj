package stats.multivariate


/*
 *  Probability density function.
 */
public func matrixNormPDF(x: Tensor<Float64>, mean: Tensor<Float64>, rowcov: Tensor<Float64>, colcov: Tensor<Float64>): Float64 {
    if(!x.isMatrix() || !mean.isMatrix() || !rowcov.isMatrix() || !colcov.isMatrix()) {
        throw IllegalArgumentException("multiNormPDF: parameters should be a matrix.")
    }
    
    if(x.dims != mean.dims || x.dims[0] != rowcov.dims[0] || x.dims[1] != colcov.dims[0] 
        || rowcov.dims[0] != rowcov.dims[1] || colcov.dims[0] != colcov.dims[1]) {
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
public func matrixNormLogPDF(x: Tensor<Float64>, mean: Tensor<Float64>, rowcov: Tensor<Float64>, colcov: Tensor<Float64>): Float64 {
    if(!x.isMatrix() || !mean.isMatrix() || !rowcov.isMatrix() || !colcov.isMatrix()) {
        throw IllegalArgumentException("multiNormLogPDF: parameters should be a matrix.")
    }
    
    if(x.dims != mean.dims || x.dims[0] != rowcov.dims[0] || x.dims[1] != colcov.dims[0] 
        || rowcov.dims[0] != rowcov.dims[1] || colcov.dims[0] != colcov.dims[1]) {
        throw IllegalArgumentException("multiNormLogPDF: parameters dimensions incompatible.") 
    }

    return log(multiNormPDF(x_flatten, mean_flatten, cov))
}

public func testMatrixNorm() {
    print("  + testMatrixNormPDF\n")
    let x = Tensor.fromMatrix([[0.1, 1.1], [2.1, 3.1], [4.1, 5.1]])
    let mean = Tensor.fromMatrix([[0.0, 1.0], [2.0, 3.0], [4.0, 5.0]])
    let u = diag([1.0, 2.0, 3.0])
    let v = diag([0.3, 0.3])
    let res = matrixNormPDF(x, mean, u, v)
    assertApproxEqual(res, 0.023410202050005054, atol:1e-6)
}