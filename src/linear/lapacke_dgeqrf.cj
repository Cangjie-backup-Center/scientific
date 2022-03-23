package linear

foreign func LAPACKE_dgeqrf(matrix_layout: IntNative, m: IntNative, n: IntNative, a: Int64, lda: IntNative, tau: Int64): Int64


foreign func LAPACKE_dormqr(matrix_layout: IntNative, side: UInt8, trans: UInt8, m: IntNative, n: IntNative, k: IntNative,
                           a: Int64, lda: IntNative, tau: Int64, c: Int64, ldc: IntNative ): Int64

external func cj_dgeqrf(matrix_layout: Int64, m: Int64, n: Int64, a: Int64, lda: Int64, tau: Int64): Int64 {


    let info = unsafe { LAPACKE_dgeqrf(IntNative(matrix_layout), IntNative(m), IntNative(n), a, IntNative(lda), tau) }
    return info      
}


external func cj_dgeqrf2(a: Tensor<Float64>): Tensor<Float64> {

    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    var tau = Tensor<Float64>(n)
    //var c = cj_dgeqrf(LAPACK_COL_MAJOR, m, n, a.ptr, lda, tau.ptr)
    let info = unsafe { LAPACKE_dgeqrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), a.ptr, IntNative(lda), tau.ptr) }
    return tau      
}

external func cj_dormqr(matrix_layout: Int64, side: UInt8, trans: UInt8, m: Int64, n: Int64, k: Int64, a: Int64,
                        lda: Int64, tau: Int64, c: Int64, ldc: Int64): Int64 {
    let info = unsafe { LAPACKE_dormqr(IntNative(matrix_layout), side, trans, IntNative(m), IntNative(n), IntNative(k),
                        a, IntNative(lda), tau, c, IntNative(ldc)) }
    return info
}


external func cj_dormqr2(a: Tensor<Float64>, tau: Tensor<Float64>): Tensor<Float64> {
    let LAPACK_COL_MAJOR: Int64 = 102
    let side: Char = 'l'
    let trans: Char = 'n'
    let cside: UInt32 = ord(side)
    let ctrans: UInt32 = ord(trans)
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    let k: Int64 = m
    let ldc: Int64 = m
    let c = eye(m)
    let info = unsafe { LAPACKE_dormqr(IntNative(LAPACK_COL_MAJOR), UInt8(cside), UInt8(ctrans), IntNative(m), 
                        IntNative(n), IntNative(k), a.ptr, IntNative(lda), tau.ptr, c.ptr, IntNative(ldc)) }
    return c
}

external func cj_qr(a: Tensor<Float64>): Tensor<Float64> {
    let tau = cj_dgeqrf2(a)
    let m = a.getRows()
    let n = a.getCols()
    // var q = Tensor<Float64>(m, n)
    let k: Int64 = m
    let ldc: Int64 = m
    var c = cj_dormqr2(a, tau)

    // change the lower to zero to show R
    for (i in 0..m) {
        for (j in 0..n) {
            if (i>j) {
                a[(i,j)] = 0.0
            }
        }
    }

    return c

}


external func testDgeqrf() {
    print("    - testDgeqrf\n")
    // var a: Tensor<Float64> = Tensor.fromMatrix(
    //     [[1.0, 1.0, -1.0],
    //      [1.0, 0.0, 0.0],
    //      [0.0, 1.0, 1.0],
    //      [0.0, 0.0, 1.0]]
    // )

    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[0.0, 3.0, 1.0],
         [0.0, 4.0, -2.0],
         [2.0, 1.0, 2.0]]
    )


    let m = a.getRows()
    let n = a.getCols() 

    var info = cj_dgeqrf2(a)

    var expected_factor: Tensor<Float64> = Tensor.fromMatrix(
        [[-2.000000, -1.000000, -2.000000],
         [0.000000, -5.000000, 1.000000],
         [1.000000, -0.333333, -2.000000]]
    )
    assertApproxEqual(a, expected_factor, atol:1e-6)
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${a[(i,j)]} ")
    //     }
    //     print("\n")
    // }

}

external func testDormqr() {
    print("    - testDormqr\n")
    // var a: Tensor<Float64> = Tensor.fromMatrix(
    //     [[0.0, 3.0, 1.0],
    //      [0.0, 4.0, -2.0],
    //      [2.0, 1.0, 2.0]]
    // )
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 0.0, 0.0],
         [1.0, 1.0, 1.0],
         [0.0, 0.0, 1.0]]
    )

    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    var tau = Tensor<Float64>(n)
    var cinfo = cj_dgeqrf(LAPACK_COL_MAJOR, m, n, a.ptr, lda, tau.ptr)

    let side: Char = 'l'
    let trans: Char = 'n'
    let cside: UInt32 = ord(side)
    let ctrans: UInt32 = ord(trans)

    let k: Int64 = m
    let ldc: Int64 = m
    var c: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 0.0, 0.0],
         [0.0, 1.0, 0.0],
         [0.0, 0.0, 1.0]]
    )

    var info = cj_dormqr(LAPACK_COL_MAJOR, UInt8(cside), UInt8(ctrans), m, n, k, a.ptr, lda, tau.ptr, c.ptr, ldc)

    // change the lower to zero to show R
    for (i in 0..m) {
        for (j in 0..n) {
            if (i>j) {
                a[(i,j)] = 0.0
            }
        }
    }
    var expected_factor: Tensor<Float64> = Tensor.fromMatrix(
        [[-1.414214, -0.707107, -0.707107],
         [0.000000, 0.707107, 0.707107],
         [0.000000, 0.000000, 1.000000]]
    )
    assertApproxEqual(a, expected_factor, atol:1e-6)
    // print("the matrix R: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${a[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    // print("the matrix Q: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${c[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    // var d = cj_dgemm(c, a)

    // print("the result Q*R: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${d[(i,j)]} ")
    //     }
    //     print("\n")
    // }
}


external func testQr() {
    print("    - testQr\n")

    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 0.0, 0.0],
         [1.0, 1.0, 1.0],
         [0.0, 0.0, 1.0]]
    )
    let q = cj_qr(a)

    let m = a.getRows()
    let n = a.getCols()

    // print("the matrix R: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${a[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    // print("the matrix Q: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${q[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    var d = cj_dgemm(q, a)

    // print("the result Q*R: \n")
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${d[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    var expected_factor: Tensor<Float64> = Tensor.fromMatrix(
        [[1.000000, 0.000000, 0.000000],
         [1.000000, 1.000000, 1.000000],
         [0.000000, 0.000000, 1.000000]]
    )

    assertApproxEqual(d, expected_factor, atol:1e-6)
}