package linear

/* Compute the QR factorization of a matrix A. This functions returns
   information about elementary reflectors making up of Q.
*/
foreign func LAPACKE_dgeqrf(
    matrix_layout: IntNative,  // row or column major
    m: IntNative,              // number of rows in A
    n: IntNative,              // number of columns in A
    a: CPointer<Float64>,      // the m-by-n matrix (output - elementary reflectors)
    lda: IntNative,            // leading dimension of A
    tau: CPointer<Float64>):   // output - scalar factors of elementary reflectors
    Int64

/* Applies the result of QR factorization from dgeprf. */
foreign func LAPACKE_dormqr(
    matrix_layout: IntNative,  // row or column major
    side: UInt8,               // side to multiply Q ('l' or 'r')
    trans: UInt8,              // whether to apply transpose ('n' or 't')
    m: IntNative,              // number of rows in C
    n: IntNative,              // number of columns in C
    k: IntNative,              // number of reflectors in Q
    a: CPointer<Float64>,      // reflectors as returned from dgeqrf
    lda: IntNative,            // leading dimension of A
    tau: CPointer<Float64>,    // scalar factors of elementary reflectors
    c: CPointer<Float64>,      // the m-by-n matrix C (output - product of Q with C)
    ldc: IntNative):           // leading dimension of C
    Int64


public func cj_dgeqrf(
    matrix_layout: Int64, m: Int64, n: Int64, a: CPointer<Float64>, lda: Int64,
    tau: CPointer<Float64>): Int64 {
    let info = unsafe { LAPACKE_dgeqrf(IntNative(matrix_layout), IntNative(m), IntNative(n), a, IntNative(lda), tau) }
    return info
}


public func cj_dgeqrf2(a: Matrix<Float64>): Vector<Float64> {
    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    var tau = Vector<Float64>(n)
    let info = unsafe {
        LAPACKE_dgeqrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), a.ptr,
            IntNative(lda), tau.ptr)
    }
    return tau      
}

public func cj_dormqr(
    matrix_layout: Int64, side: UInt8, trans: UInt8, m: Int64, n: Int64, k: Int64,
    a: CPointer<Float64>, lda: Int64, tau: CPointer<Float64>, c: CPointer<Float64>,
    ldc: Int64): Int64 {
    let info = unsafe {
        LAPACKE_dormqr(IntNative(matrix_layout), side, trans, IntNative(m), IntNative(n),
            IntNative(k), a, IntNative(lda), tau, c, IntNative(ldc))
    }
    return info
}

public func cj_dormqr2(a: Matrix<Float64>, tau: Vector<Float64>): Matrix<Float64> {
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
    let info = unsafe {
        LAPACKE_dormqr(IntNative(LAPACK_COL_MAJOR), UInt8(cside), UInt8(ctrans), IntNative(m), 
            IntNative(n), IntNative(k), a.ptr, IntNative(lda), tau.ptr, c.ptr, IntNative(ldc))
    }
    return c
}

public func cj_qr(a: Matrix<Float64>): Matrix<Float64> {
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


public func testDgeqrf() {
    print("    - testDgeqrf\n")
    // var a: Tensor<Float64> = Tensor.fromMatrix(
    //     [[1.0, 1.0, -1.0],
    //      [1.0, 0.0, 0.0],
    //      [0.0, 1.0, 1.0],
    //      [0.0, 0.0, 1.0]]
    // )

    var a: Matrix<Float64> = Matrix.fromMatrix(
        [[0.0, 3.0, 1.0],
         [0.0, 4.0, -2.0],
         [2.0, 1.0, 2.0]]
    )


    let m = a.getRows()
    let n = a.getCols() 

    var info = cj_dgeqrf2(a)

    var expected_factor: Matrix<Float64> = Matrix.fromMatrix(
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

public func testDormqr() {
    print("    - testDormqr\n")
    // var a: Tensor<Float64> = Tensor.fromMatrix(
    //     [[0.0, 3.0, 1.0],
    //      [0.0, 4.0, -2.0],
    //      [2.0, 1.0, 2.0]]
    // )
    var a: Matrix<Float64> = Matrix.fromMatrix(
        [[1.0, 0.0, 0.0],
         [1.0, 1.0, 1.0],
         [0.0, 0.0, 1.0]]
    )

    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    var tau = Vector<Float64>(n)
    var cinfo = cj_dgeqrf(LAPACK_COL_MAJOR, m, n, a.ptr, lda, tau.ptr)

    let side: Char = 'l'
    let trans: Char = 'n'
    let cside: UInt32 = ord(side)
    let ctrans: UInt32 = ord(trans)

    let k: Int64 = m
    let ldc: Int64 = m
    var c: Matrix<Float64> = Matrix.fromMatrix(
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
    var expected_factor: Matrix<Float64> = Matrix.fromMatrix(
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


public func testQr() {
    print("    - testQr\n")

    var a: Matrix<Float64> = Matrix.fromMatrix(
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

    var expected_factor: Matrix<Float64> = Matrix.fromMatrix(
        [[1.000000, 0.000000, 0.000000],
         [1.000000, 1.000000, 1.000000],
         [0.000000, 0.000000, 1.000000]]
    )

    assertApproxEqual(d, expected_factor, atol:1e-6)
}