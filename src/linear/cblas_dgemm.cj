package linear


foreign func cblas_dgemm(matrix_layout: Int64, transpose_a: Int64, transpose_b: Int64, 
                        m: Int64, n: Int64, k: Int64, alpha: Float64, a: Int64, 
                        lda: Int64, b: Int64, ldb: Int64, beta: Float64, c: Int64, ldc: Int64): Unit


external func cj_dgemm(a: Tensor<Float64>, b: Tensor<Float64>): Tensor<Float64> {
    let CblasColMajor: Int64 = 102
    let transa: Int64 = 111
    let transb: Int64 = 111
    let m = a.getRows()
    let n = b.getCols()
    let k = a.getCols()
    let alpha = 1.0
    let beta = 0.0
    let lda = m
    let ldb = k
    let ldc = m
    let c = Tensor<Float64>(m, n)
    unsafe{ cblas_dgemm(CblasColMajor, transa, transb, m, n, k, alpha, a.ptr, lda, b.ptr, ldb, beta ,c.ptr, ldc) }
    return c
}

external func testOriginalDgemm() {
    print("test Dgemm\n")
    let CblasColMajor: Int64 = 102
    let transa: Int64 = 111
    let transb: Int64 = 111
    let m: Int64 = 3
    let n: Int64 = 5
    let k: Int64 = 4
    let alpha: Float64 = 1.0
    let beta: Float64 = 0.0
    let lda: Int64 = 3
    let ldb: Int64 = 4
    let ldc: Int64 = 3

    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 4.0, 6.0],
         [4.0, 6.0, 8.0, 10.0],
         [7.0, 9.0, 11.0, 13.0]]
    )
    var b: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 3.0, 10.0, 11.0],
         [4.0, 5.0, 6.0, 12.0, 13.0],
         [7.0, 8.0, 9.0, 14.0, 15.0],
         [10.0, 11.0, 12.0, 16.0, 17.0]]
    )
    var c: Tensor<Float64> = Tensor.fromMatrix(
        [[0.0, 0.0, 0.0],
         [0.0, 0.0, 0.0],
         [0.0, 0.0, 0.0]]
    )

    unsafe{ cblas_dgemm(CblasColMajor, transa, transb, m, n, k, alpha, a.ptr, lda, b.ptr, ldb, beta ,c.ptr, ldc) }

    for (i in 0..m) {
        for (j in 0..n) {
            print("${c[(i,j)]} ")
        }
        print("\n")
    }
}

external func testDgemm() {
    print("    - testDgemm\n")
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 4.0, 6.0],
         [4.0, 6.0, 8.0, 10.0],
         [7.0, 9.0, 11.0, 13.0]]
    )
    var b: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 3.0, 10.0, 11.0],
         [4.0, 5.0, 6.0, 12.0, 13.0],
         [7.0, 8.0, 9.0, 14.0, 15.0],
         [10.0, 11.0, 12.0, 16.0, 17.0]]
    )
    var c = cj_dgemm(a,b)
    let expected_result: Tensor<Float64> = Tensor.fromMatrix(
        [[ 97.0, 110.0, 123.0, 186.0, 199.0],
         [184.0, 212.0, 240.0, 384.0, 412.0],
         [250.0, 290.0, 330.0, 540.0, 580.0]]
    )
    assertApproxEqual(c, expected_result, atol:1e-6)
}
