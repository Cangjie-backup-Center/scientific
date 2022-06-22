package linear


foreign func LAPACKE_dpotrs(
    matrix_layout: IntNative, uplo: UInt8, n: IntNative, nrhs: IntNative,
     a: CPointer<Float64>, lda: IntNative, b: CPointer<Float64>, ldb: IntNative): Int64

public func cho_solve(a: Matrix<Float64>, lower:Bool, b: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    var uplo: UInt32
    if (lower) {
        uplo = ord('L')
    } else {
        uplo = ord('U')
    }
    let n: Int64 = a.getCols()
    let nrhs = b.getRows()
    let lda: Int64 = n
    let ldb: Int64 = n
    let bcopy = b.copy()
    let info = unsafe { LAPACKE_dpotrs(IntNative(LAPACK_COL_MAJOR), 
                                  UInt8(uplo), IntNative(n), IntNative(nrhs), 
                                  a.ptr, IntNative(lda), bcopy.ptr, IntNative(ldb)) }
    return bcopy

}

public func testDpotrs() {
    print("    - testDpotrs\n")

    var a0 = matrix<Float64>(
        [[ 9.0, 3.0, 1.0, 5.0],
         [ 3.0, 7.0, 5.0, 1.0],
         [ 1.0, 5.0, 9.0, 2.0],
         [ 5.0, 1.0, 2.0, 6.0]]
    )
    var b = matrix<Float64>(
        [[ 1.0, 1.0, 1.0, 1.0]]
    )
    var bcopy = b.copy()
    let LAPACK_COL_MAJOR: Int64 = 102
    let uplo: Char = 'U'
    let cuplo: UInt32 = ord(uplo)
    let n: Int64 = a0.getCols()
    let nrhs = b.getRows()
    let lda: Int64 = n
    let ldb: Int64 = n
    var (a,low) = cho_factor(a0)
    let info = unsafe { LAPACKE_dpotrs(IntNative(LAPACK_COL_MAJOR), 
                                  UInt8(cuplo), IntNative(n), IntNative(nrhs), 
                                  a.ptr, IntNative(lda), b.ptr, IntNative(ldb)) }
    
    var ax = a0 * b.transpose()
    assertApproxEqual(ax, bcopy.transpose(), atol:1e-6)
}

public func testChoSolve() {
    print("    - testChoSolve\n")
    var a0 = matrix<Float64>(
        [[ 9.0, 3.0, 1.0, 5.0],
         [ 3.0, 7.0, 5.0, 1.0],
         [ 1.0, 5.0, 9.0, 2.0],
         [ 5.0, 1.0, 2.0, 6.0]]
    )
    var b = matrix<Float64>(
        [[ 1.0, 1.0, 1.0, 1.0]]
    )
    var (a,low) = cho_factor(a0)
    var x = cho_solve(a, low, b)
    var ax = a0 * x.transpose()
    assertApproxEqual(ax, b.transpose(), atol:1e-6)
}