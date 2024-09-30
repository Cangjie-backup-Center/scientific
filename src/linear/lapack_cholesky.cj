package scientific.linear

import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*

/* 
 * Computes the Cholesky decomposition of a symmetric
 * (hermitian) positive-definite matrix.
 */
foreign func LAPACKE_dpotrf(
    matrix_layout: IntNative,  // row or column major
    uplo: UInt8,               // upper or lower triangular
    n: IntNative,              // size of A
    a: CPointer<Unit>,         // matrix A (Float64)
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
    a: CPointer<Unit>,         // matrix A (Float64)
    lda: IntNative,            // leading dimension of A
    b: CPointer<Unit>,         // matrix B (Float64)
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

func testDpotrf() {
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

func testDpotrs() {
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

/*
 * ZPBTRF computes the Cholesky factorization of a complex Hermitian positive definite band matrix A.
 */
foreign func LAPACKE_zpbtrf(
    matrix_layout: IntNative,  // row or column major
    uplo: UInt8,               // upper or lower triangular
    n: IntNative,              // size of A
    kd: IntNative,             // number of right-hand sides
    ab: CPointer<Unit>,        // matrix A (Complex64)
    ldab: IntNative            // leading dimension of A
): Int64

/*
 * ZPBTRS solves a system of linear equations A*X = B with a Hermitian positive definite band matrix A
 * using the Cholesky factorization A = U**H *U or A = L*L**H computed by ZPBTRF.
 */
foreign func LAPACKE_zpbtrs(
    matrix_layout: IntNative, 
    uplo: UInt8,            
    n: IntNative,          
    kd: IntNative,           
    nrhs: IntNative,             
    ab: CPointer<Unit>,        // Complex64
    ldab: IntNative,           
    b: CPointer<Unit>,         // Complex64
    ldb: IntNative           
): Int64

func testZpbtrs() {
    var ab = matrix<Complex64>([
        [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 1.0), Complex64(2.0, 0.0), Complex64(0.0, 3.0)],
        [Complex64(0.0, 0.0), Complex64(-1.0, 0.0), Complex64(-2.0, 0.0), Complex64(3.0, 0.0), Complex64(4.0, 0.0)],
        [Complex64(9.0, 0.0), Complex64(8.0, 0.0), Complex64(7.0, 0.0), Complex64(6.0, 0.0), Complex64(9.0, 0.0)]
    ])

    var abcopy = ab.copy()
    let N: Int64 = ab.getCols()
    let kd: Int64 = 2
    let ldab: Int64 = kd + 1
    let info = unsafe { LAPACKE_zpbtrf(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR, IntNative(N), IntNative(kd), abcopy.ptr, IntNative(ldab)) }
    var b = matrix<Complex64>(
        [[Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)]]
    )
    var bcopy = b.copy()
    let nrhs = b.getCols()
    let ldb: Int64 = N
    let info2 = unsafe { LAPACKE_zpbtrs(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR,
                        IntNative(N), IntNative(kd), IntNative(nrhs), abcopy.ptr,
                        IntNative(ldab), bcopy.ptr, IntNative(ldb)) }
    var expected_x = matrix<Complex64>(
        [[Complex64(0.152418, -0.069020)], [Complex64(0.440261, 0.013856)], [Complex64(0.635033, -0.068497)], 
        [Complex64(-0.549804, -0.158431)], [Complex64(0.378301, 0.282092)]]
    )
    assertApproxEqualC(bcopy, expected_x, atol:1e-6)
}

func testZpbtrf() {
    var ab = matrix<Complex64>([
        [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 1.0), Complex64(2.0, 0.0), Complex64(0.0, 3.0)],
        [Complex64(0.0, 0.0), Complex64(-1.0, 0.0), Complex64(-2.0, 0.0), Complex64(3.0, 0.0), Complex64(4.0, 0.0)],
        [Complex64(9.0, 0.0), Complex64(8.0, 0.0), Complex64(7.0, 0.0), Complex64(6.0, 0.0), Complex64(9.0, 0.0)]
    ])

    let N: Int64 = ab.getCols()
    let kd: Int64 = 2
    let ldab: Int64 = kd + 1
    let info = unsafe { LAPACKE_zpbtrf(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR, IntNative(N), IntNative(kd), ab.ptr, IntNative(ldab)) }
    var expected_ab = matrix<Complex64>([
        [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 0.333333), Complex64(0.712069, 0.0), Complex64(0.0, 1.187685)],
        [Complex64(0.0, 0.0), Complex64(-0.333333, 0.0), Complex64(-0.712069, 0.039559), Complex64(1.388421, 0.011152), Complex64(2.111458, -0.873344)],
        [Complex64(3.0, 0.0), Complex64(2.808717, 0.0), Complex64(2.525922, 0.0), Complex64(1.888153, 0.0), Complex64(1.538968, 0.0)]
    ])
    
    assertApproxEqualC(ab, expected_ab, atol:1e-6)
}

public func choSolveBanded(cb: Matrix<Complex64>, b: Matrix<Complex64>): Matrix<Complex64> {
    let N: Int64 = cb.getCols()
    let kd: Int64 = cb.getRows() - 1
    let ldab: Int64 = cb.getRows()
    var bcopy = b.copy()
    let nrhs = b.getCols()
    let ldb: Int64 = N
    let info = unsafe { LAPACKE_zpbtrs(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR,
                        IntNative(N), IntNative(kd), IntNative(nrhs), cb.ptr,
                        IntNative(ldab), bcopy.ptr, IntNative(ldb)) }
    return bcopy
}

public func choleskyBanded(ab: Matrix<Complex64>): Matrix<Complex64> {
    let abcopy = ab.copy()
    let N: Int64 = ab.getCols()
    let kd: Int64 = ab.getRows() - 1
    let ldab: Int64 = ab.getRows()
    let info = unsafe { LAPACKE_zpbtrf(LAPACK_COL_MAJOR, LAPACK_UPPER_TRIANGULAR, 
                        IntNative(N), IntNative(kd), abcopy.ptr, IntNative(ldab)) }
    return abcopy
}

@Test
public class TestCholesky {
    @TestCase
    func testLapackDpotrf(): Unit {
        testDpotrf()
    }

    @TestCase
    func testLapackDpotrs(): Unit {
        testDpotrs()
    }

    @TestCase
    func testLapackZpbtrs(): Unit {
        testZpbtrs()
    }

    @TestCase
    func testLapackZpbtrf(): Unit {
        testZpbtrf()
    }

    @TestCase
    func testCholesky(): Unit {
        var a = matrix<Float64>(
            [[ 2.0, -1.0,  0.0,  0.0],
             [-1.0,  2.0, -1.0,  0.0],
             [ 0.0, -1.0,  2.0, -1.0],
             [ 0.0,  0.0, -1.0,  2.0]]
        )
        let b = cholesky(a, lower: false)
        let c = b.transpose() * b 
        @Assert(approxEqual(a, c, atol:1e-6))
    }

    @TestCase
    func testChoFactor(): Unit {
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
        @Assert(approxEqual(a, c, atol:1e-6))
    }

    @TestCase
    func testChoSolve(): Unit {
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
        @Assert(approxEqual(ax, b, atol:1e-6))
    }

    @TestCase
    func testChoSolveBanded(): Unit {
        var ab = matrix<Complex64>([
            [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 1.0), Complex64(2.0, 0.0), Complex64(0.0, 3.0)],
            [Complex64(0.0, 0.0), Complex64(-1.0, 0.0), Complex64(-2.0, 0.0), Complex64(3.0, 0.0), Complex64(4.0, 0.0)],
            [Complex64(9.0, 0.0), Complex64(8.0, 0.0), Complex64(7.0, 0.0), Complex64(6.0, 0.0), Complex64(9.0, 0.0)]
        ])
        var b = matrix<Complex64>(
            [[Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)], [Complex64(1.0, 0.0)]]
        )    
        let cb = choleskyBanded(ab)
        let x = choSolveBanded(cb, b)
        var expected_x = matrix<Complex64>(
            [[Complex64(0.152418, -0.069020)], [Complex64(0.440261, 0.013856)], [Complex64(0.635033, -0.068497)], 
             [Complex64(-0.549804, -0.158431)], [Complex64(0.378301, 0.282092)]]
        )
        @Assert(approxEqualC(x, expected_x, atol:1e-6))
    }

    @TestCase
    func testCholeskyBanded(): Unit {
        var ab = matrix<Complex64>([
            [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 1.0), Complex64(2.0, 0.0), Complex64(0.0, 3.0)],
            [Complex64(0.0, 0.0), Complex64(-1.0, 0.0), Complex64(-2.0, 0.0), Complex64(3.0, 0.0), Complex64(4.0, 0.0)],
            [Complex64(9.0, 0.0), Complex64(8.0, 0.0), Complex64(7.0, 0.0), Complex64(6.0, 0.0), Complex64(9.0, 0.0)]
        ])
        let result = choleskyBanded(ab)
        var expected_ab = matrix<Complex64>([
            [Complex64(0.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 0.333333), Complex64(0.712069, 0.0), Complex64(0.0, 1.187685)],
            [Complex64(0.0, 0.0), Complex64(-0.333333, 0.0), Complex64(-0.712069, 0.039559), Complex64(1.388421, 0.011152), Complex64(2.111458, -0.873344)],
            [Complex64(3.0, 0.0), Complex64(2.808717, 0.0), Complex64(2.525922, 0.0), Complex64(1.888153, 0.0), Complex64(1.538968, 0.0)]
        ])   
        @Assert(approxEqualC(result, expected_ab, atol:1e-6))
    }
}
