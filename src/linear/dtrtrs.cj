package linear


foreign func LAPACKE_dtrtrs(
    matrix_layout: IntNative, uplo: UInt8, trans: UInt8, diag: UInt8, 
    n: IntNative, nrhs: IntNative, a: CPointer<Float64>, lda: IntNative,
    b: CPointer<Float64>, ldb: IntNative): Int64


public func solveTriangular(a: Matrix<Float64>, b: Matrix<Float64>, lower: Bool): Matrix<Float64> {
    let LAPACK_COL_MAJOR: Int64 = 102
    let N: Int64 = a.getCols()
    let lda = N
    let ldb = N
    let nrhs: Int64 = b.getRows()
    var uplo: Char = 'U'
    if (lower) {
        uplo = 'L'
    } else {
        uplo = 'U'
    }
    let trans: Char = 'N'
    let diag: Char = 'N'
    let cuplo: UInt32 = ord(uplo)
    let ctrans: UInt32 = ord(trans)
    let cdiag: UInt32 = ord(diag)
    let acopy = a.copy()
    let bcopy = b.copy()
    let info = unsafe{ LAPACKE_dtrtrs(IntNative(LAPACK_COL_MAJOR), 
                        UInt8(cuplo),UInt8(ctrans),UInt8(cdiag),IntNative(N), 
                         IntNative(nrhs), acopy.ptr, 
                        IntNative(lda), bcopy.ptr, IntNative(ldb)) }
    return bcopy
}

public func testSolveTriangular() {
    print("    - testSolveTriangular\n")
    var a = matrix<Float64>(
        [[3.0, 0.0, 0.0, 0.0],
         [2.0, 1.0, 0.0, 0.0],
         [1.0, 0.0, 1.0, 0.0],
         [1.0, 1.0, 1.0, 1.0]]
    )
    var b = matrix<Float64>(
        [[4.0, 2.0, 4.0, 2.0]]
    )
    var lower: Bool = true
    let x = solveTriangular(a, b, lower)
    let expected_x = matrix<Float64>(
        [[1.333333, -0.666667, 2.666667, -1.333333]]
    )
    assertApproxEqual(x, expected_x, atol:1e-6)
}

public func testDtrtrs() {
    print("    - testDtrtrs\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a = matrix<Float64>(
        [[3.0, 0.0, 0.0, 0.0],
         [2.0, 1.0, 0.0, 0.0],
         [1.0, 0.0, 1.0, 0.0],
         [1.0, 1.0, 1.0, 1.0]]
    )
    var b = matrix<Float64>(
        [[4.0, 2.0, 4.0, 2.0]]
    )

    let N: Int64 = 4
    let lda = N
    let ldb = N
    let nrhs: Int64 = 1
    let uplo: Char = 'L'
    let trans: Char = 'N'
    let diag: Char = 'N'
    let cuplo: UInt32 = ord(uplo)
    let ctrans: UInt32 = ord(trans)
    let cdiag: UInt32 = ord(diag)
    let info = unsafe { LAPACKE_dtrtrs(IntNative(LAPACK_COL_MAJOR), 
                        UInt8(cuplo),UInt8(ctrans),UInt8(cdiag),IntNative(N), 
                        IntNative(nrhs), a.ptr, 
                        IntNative(lda), b.ptr, IntNative(ldb)) }
    assertEqual(info, 0)
}