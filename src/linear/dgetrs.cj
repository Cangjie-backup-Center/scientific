package linear


foreign func LAPACKE_dgetrs(
    matrix_layout: IntNative,
    trans: UInt8,
    n: IntNative,
    nrhs: IntNative,
    a: CPointer<Float64>,
    lda: IntNative,
    ipiv: CPointer<Int32>,
    b: CPointer<Float64>,
    ldb: IntNative):
    Int64

public func lu_solve(l_u: Matrix<Float64>, piv: Vector<Int32>, b: Matrix<Float64>): Matrix<Float64> {
    let LAPACK_COL_MAJOR: Int64 = 102
    let n = l_u.getCols()
    let nrhs = b.getRows()
    let lda: Int64 = n
    let ldb: Int64 = n
    
    let trans: Char = 'N'
    let ctrans: UInt32 = ord(trans)
    var bcopy = b.copy()
    let info = unsafe { LAPACKE_dgetrs(IntNative(LAPACK_COL_MAJOR), UInt8(ctrans), IntNative(n), IntNative(nrhs), 
                        l_u.ptr, IntNative(lda), piv.ptr, bcopy.ptr, IntNative(ldb))}
    return bcopy
}

public func testLuSolve() {
    print("    - testLuSolve\n")
    var a = matrix<Float64>(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    var b = matrix<Float64>(
        [[1.0, 1.0, 1.0, 1.0]]
    )
    var (l_u, piv) = lu_factor(a)
    var x = lu_solve(l_u, piv, b)
    var ax = cj_dgemm(a, x.transpose())
    assertApproxEqual(ax, b.transpose(), atol:1e-6)
}

public func testDgetrs() {
    print("    - testDgetrs\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a = matrix<Float64>(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    var b = matrix<Float64>(
        [[1.0, 1.0, 1.0, 1.0]]
    )
    let n = a.getCols()
    let nrhs = b.getRows()
    let lda: Int64 = n
    let ldb: Int64 = n
    var (l_u, piv) = lu_factor(a)
    let trans: Char = 'N'
    let ctrans: UInt32 = ord(trans)
    let info = unsafe { LAPACKE_dgetrs(IntNative(LAPACK_COL_MAJOR), UInt8(ctrans), IntNative(n), IntNative(nrhs), 
                        l_u.ptr, IntNative(lda), piv.ptr, b.ptr, IntNative(ldb))}
    var expected_x = matrix<Float64>(
        [[0.051546, -0.082474, 0.082474, 0.092784]]
    )
    assertApproxEqual(b, expected_x, atol:1e-6)
}