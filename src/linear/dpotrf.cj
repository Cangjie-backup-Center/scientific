package linear


foreign func LAPACKE_dpotrf(
    matrix_layout: IntNative, uplo: UInt8, n: IntNative, a: CPointer<Float64>, lda: IntNative): Int64

public func cholesky_lapack(a: Matrix<Float64>, lower!:Bool = false) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let acopy = a.copy()
    var uplo: UInt32
    if (lower) {
        uplo = ord('L')
    } else {
        uplo = ord('U')
    }
    let n: Int64 = acopy.getCols()
    let lda: Int64 = n
    let info = unsafe { LAPACKE_dpotrf(IntNative(LAPACK_COL_MAJOR), UInt8(uplo), IntNative(n), acopy.ptr, IntNative(lda)) }
    if (lower) {
        /* Zero out the upper diagonal. */
        for (j in 1..n) {
            for (i in 0..j) {
                acopy[i,j] = 0.0
            }
        }
    } else {
        /* Zero out the lower diagonal. */
        for (i in 1..n) {
            for (j in 0..i) {
                acopy[i,j] = 0.0
            }
        }
    }
    return acopy
}

public func cho_factor(a: Matrix<Float64>, lower!:Bool = false) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let acopy = a.copy()
    var uplo: UInt32
    if (lower) {
        uplo = ord('L')
    } else {
        uplo = ord('U')
    }
    let n: Int64 = acopy.getCols()
    let lda: Int64 = n
    let info = unsafe { LAPACKE_dpotrf(IntNative(LAPACK_COL_MAJOR), UInt8(uplo), IntNative(n), acopy.ptr, IntNative(lda)) }
    return (acopy, lower)
}


public func testDpotrf() {
    print("    - testDpotrf\n")
    var a = matrix<Float64>(
        [[ 2.0, -1.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0, -1.0,  2.0]]
    )
    let acopy = a.copy()
    let LAPACK_COL_MAJOR: Int64 = 102
    let uplo: Char = 'L'
    let cuplo: UInt32 = ord(uplo)
    let n: Int64 = a.getCols()
    let lda: Int64 = n
    let info = unsafe { LAPACKE_dpotrf(IntNative(LAPACK_COL_MAJOR), UInt8(cuplo), IntNative(n), a.ptr, IntNative(lda)) }

    /* Zero out the upper diagonal. */
    for (j in 1..n) {
        for (i in 0..j) {
            a[i,j] = 0.0
        }
    }
    let b = a * a.transpose()
    assertApproxEqual(b, acopy, atol:1e-6)
}

public func testCholeskyLapack() {
    print("    - testCholeskyLapack\n")
    var a = matrix<Float64>(
        [[ 2.0, -1.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0, -1.0,  2.0]]
    )
    let b = cholesky_lapack(a, lower: false)
    let c = b.transpose() * b 
    assertApproxEqual(a, c, atol:1e-6)
}

public func testChoFactor() {
    print("    - testChoFactor\n")
    var a = matrix<Float64>(
        [[ 2.0, -1.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0, -1.0,  2.0]]
    )
    var (b, lower) = cho_factor(a, lower: false)
    /* Zero out the lower diagonal. */
    for (i in 1..4) {
        for (j in 0..i) {
            b[i,j] = 0.0
        }
    }
    let c = b.transpose() * b 
    assertApproxEqual(a, c, atol:1e-6)
}