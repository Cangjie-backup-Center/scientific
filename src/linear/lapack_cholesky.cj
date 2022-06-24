package linear

/* 
 * Computes the Cholesky decomposition of a symmetric
 * (hermitian) positive-definite matrix.
 */
foreign func LAPACKE_dpotrf(
    matrix_layout: IntNative,  // row or column major
    uplo: UInt8,               // upper or lower triangular
    n: IntNative,              // size of A
    a: CPointer<Float64>,      // matrix A
    lda: IntNative             // leading dimension of A
): Int64

/*
 * Compute Cholesky decomposition of a matrix. This function zeros
 * entries not used by the decomposition.
 */
public func cholesky(a: Matrix<Float64>, lower!:Bool = false): Matrix<Float64> {
    let res = choFactor(a, lower:lower)
    let n = a.getRows()
    if (lower) {
        /* Zero out the upper diagonal. */
        for (j in 1..n) {
            for (i in 0..j) {
                res[i,j] = 0.0
            }
        }
    } else {
        /* Zero out the lower diagonal. */
        for (i in 1..n) {
            for (j in 0..i) {
                res[i,j] = 0.0
            }
        }
    }
    return res
}

/*
 * Compute Cholesky decomposition of a matrix. This function does *not*
 * zero out entries not used by the decomposition, and should be used
 * for choSolve only.
 */
public func choFactor(a: Matrix<Float64>, lower!:Bool = false): Matrix<Float64> {
    if (!a.isSquare()) {
        throw IllegalArgumentException("cholesky: input must be a square matrix")
    }

    let acopy = a.copy()
    var uplo: UInt8
    if (lower) {
        uplo = LAPACK_LOWER_TRIANGULAR
    } else {
        uplo = LAPACK_UPPER_TRIANGULAR
    }
    let n: Int64 = acopy.getCols()
    let lda: Int64 = n
    let info = unsafe { LAPACKE_dpotrf(LAPACK_COL_MAJOR, uplo, IntNative(n), acopy.ptr, IntNative(n)) }
    return acopy
}

/*
 * Solve a system of linear equations using Cholesky decomposition. The input
 * matrix A should be obtained from dpotrf.
 */
foreign func LAPACKE_dpotrs(
    matrix_layout: IntNative,  // row or column major
    uplo: UInt8,               // upper or lower triangular
    n: IntNative,              // size of A
    nrhs: IntNative,           // number of right-hand sides
    a: CPointer<Float64>,      // matrix A
    lda: IntNative,            // leading dimension of A
    b: CPointer<Float64>,      // matrix B
    ldb: IntNative             // leading dimension of B
): Int64

public func choSolve(a: Matrix<Float64>, b: Matrix<Float64>, lower!:Bool = false): Matrix<Float64> {
    if (!a.isSquare() || a.getRows() != b.getRows()) {
        throw IllegalArgumentException("choSolve: dimension mismatch")
    }

    var uplo: UInt8
    if (lower) {
        uplo = LAPACK_LOWER_TRIANGULAR
    } else {
        uplo = LAPACK_UPPER_TRIANGULAR
    }
    let n = a.getRows()
    let nrhs = b.getCols()
    let bcopy = b.copy()
    let info = unsafe { LAPACKE_dpotrs(LAPACK_COL_MAJOR, uplo, IntNative(n), IntNative(nrhs), 
                        a.ptr, IntNative(n), bcopy.ptr, IntNative(n)) }
    return bcopy
}

public func choSolve(a: Matrix<Float64>, b: Vector<Float64>, lower!:Bool = false): Vector<Float64> {
    return choSolve(a, b.toMatrix(), lower: lower).toVector()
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
    let n: Int64 = a.getCols()
    let info = unsafe { LAPACKE_dpotrf(LAPACK_COL_MAJOR, LAPACK_LOWER_TRIANGULAR, IntNative(n),
                        acopy.ptr, IntNative(n)) }

    /* Zero out the upper diagonal. */
    for (j in 1..n) {
        for (i in 0..j) {
            acopy[i,j] = 0.0
        }
    }
    let b = acopy * acopy.transpose()
    assertApproxEqual(b, a, atol:1e-6)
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
        [[1.0], [1.0], [1.0], [1.0]]
    )
    var bcopy = b.copy()
    let n = a0.getCols()
    let nrhs = b.getCols()
    var a = choFactor(a0)
    let info = unsafe { LAPACKE_dpotrs(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR, IntNative(n),
                        IntNative(nrhs), a.ptr, IntNative(n), b.ptr, IntNative(n)) }
    
    var ax = a0 * b
    assertApproxEqual(ax, bcopy, atol:1e-6)
}

public func testCholesky() {
    print("    - testCholesky\n")
    var a = matrix<Float64>(
        [[ 2.0, -1.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0, -1.0,  2.0]]
    )
    let b = cholesky(a, lower: false)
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
    var b = choFactor(a, lower: false)
    /* Zero out the lower diagonal. */
    for (i in 1..4) {
        for (j in 0..i) {
            b[i,j] = 0.0
        }
    }
    let c = b.transpose() * b 
    assertApproxEqual(a, c, atol:1e-6)
}

public func testChoSolve() {
    print("    - testChoSolve\n")
    var a0 = matrix<Float64>(
        [[ 9.0, 3.0, 1.0, 5.0],
         [ 3.0, 7.0, 5.0, 1.0],
         [ 1.0, 5.0, 9.0, 2.0],
         [ 5.0, 1.0, 2.0, 6.0]]
    )
    var b = vector<Float64>(
        [1.0, 1.0, 1.0, 1.0]
    )
    var a = choFactor(a0)
    var x = choSolve(a, b)
    var ax = a0 * x
    assertApproxEqual(ax, b, atol:1e-6)
}
