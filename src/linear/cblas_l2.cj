// CBLAS Level 2 functions

package scientific.linear

import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*

/* Compute the product of a matrix and a vector alpha * A * x, and
   add the result to beta * y. The matrix A may be taken transpose.
*/
foreign func cblas_dgemv(
    matrix_layout: Int64,   // row or column major
    transpose: Int64,       // whether A is taken transpose
    m: Int64,               // number of rows of A
    n: Int64,               // number of columns of A
    alpha: Float64,         // scalar factor alpha
    a: CPointer<Unit>,      // matrix A (Float64)
    lda: Int64,             // leading dimension of A
    x: CPointer<Unit>,      // vector x (Float64)
    incx: Int64,            // increment for elements of x
    beta: Float64,          // scalar factor beta
    y: CPointer<Unit>,      // vector y (Float64)
    incy: Int64             // increment for elements of y
): Unit

/* Float32 version */
foreign func cblas_sgemv(
    matrix_layout: Int64,   // row or column major
    transpose: Int64,       // whether A is taken transpose
    m: Int64,               // number of rows of A
    n: Int64,               // number of columns of A
    alpha: Float32,         // scalar factor alpha
    a: CPointer<Unit>,      // matrix A (Float32)
    lda: Int64,             // leading dimension of A
    x: CPointer<Unit>,      // vector x (Float32)
    incx: Int64,            // increment for elements of x
    beta: Float32,          // scalar factor beta
    y: CPointer<Unit>,      // vector y (Float32)
    incy: Int64             // increment for elements of y
): Unit

/* Complex64 version */
foreign func cblas_zgemv(
    matrix_layout: Int64,   // row or column major
    transpose: Int64,       // whether A is taken transpose
    m: Int64,               // number of rows of A
    n: Int64,               // number of columns of A
    alpha: CPointer<Unit>,  // scalar factor alpha
    a: CPointer<Unit>,      // matrix A (Complex64)
    lda: Int64,             // leading dimension of A
    x: CPointer<Unit>,      // vector x (Complex64)
    incx: Int64,            // increment for elements of x
    beta: CPointer<Unit>,   // scalar factor beta
    y: CPointer<Unit>,      // vector y (Complex64)
    incy: Int64             // increment for elements of y
): Unit

/* Complex32 version */
foreign func cblas_cgemv(
    matrix_layout: Int64,   // row or column major
    transpose: Int64,       // whether A is taken transpose
    m: Int64,               // number of rows of A
    n: Int64,               // number of columns of A
    alpha: CPointer<Unit>,  // scalar factor alpha
    a: CPointer<Unit>,      // matrix A (Complex32)
    lda: Int64,             // leading dimension of A
    x: CPointer<Unit>,      // vector x (Complex32)
    incx: Int64,            // increment for elements of x
    beta: CPointer<Unit>,   // scalar factor beta
    y: CPointer<Unit>,      // vector y (Complex32)
    incy: Int64             // increment for elements of y
): Unit

public func cj_dgemv(a: Matrix<Float64>, x: Vector<Float64>): Vector<Float64> {
    if (a.getCols() != x.size()) {
        throw IllegalArgumentException("Matrix-vector multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    let y = empty<Float64>(m)
    unsafe { cblas_dgemv(CblasColMajor, CblasNoTrans, m, n, 1.0, a.ptr, lda,
                         x.ptr, 1, 0.0, y.ptr, 1)}
    return y
}

public func cj_dgemv_trans(x: Vector<Float64>, a: Matrix<Float64>): Vector<Float64> {
    if (a.getRows() != x.size()) {
        throw IllegalArgumentException("Vector-matrix multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    let y = empty<Float64>(n)
    unsafe { cblas_dgemv(CblasColMajor, CblasTrans, m, n, 1.0, a.ptr, lda,
                         x.ptr, 1, 0.0, y.ptr, 1)}
    return y
}

public func cj_sgemv(a: Matrix<Float32>, x: Vector<Float32>): Vector<Float32> {
    if (a.getCols() != x.size()) {
        throw IllegalArgumentException("Matrix-vector multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    let y = empty<Float32>(m)
    unsafe { cblas_sgemv(CblasColMajor, CblasNoTrans, m, n, Float32(1.0), a.ptr, lda,
                         x.ptr, 1, Float32(0.0), y.ptr, 1)}
    return y
}

public func cj_sgemv_trans(x: Vector<Float32>, a: Matrix<Float32>): Vector<Float32> {
    if (a.getRows() != x.size()) {
        throw IllegalArgumentException("Vector-matrix multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    let y = empty<Float32>(n)
    unsafe { cblas_sgemv(CblasColMajor, CblasTrans, m, n, Float32(1.0), a.ptr, lda,
                         x.ptr, 1, Float32(0.0), y.ptr, 1)}
    return y
}

public func cj_zgemv(a: Matrix<Complex64>, x: Vector<Complex64>): Vector<Complex64> {
    if (a.getCols() != x.size()) {
        throw IllegalArgumentException("Matrix-vector multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var alpha: CPointer<Unit> = unsafe {malloc(UIntNative(16))}
    var beta: CPointer<Unit> = unsafe {malloc(UIntNative(16))}
    Complex64.write(alpha, Complex64(1.0, 0.0), 0)
    Complex64.write(beta, Complex64(0.0, 0.0), 0)
    let y = empty<Complex64>(m)
    unsafe { cblas_zgemv(CblasColMajor, CblasNoTrans, m, n, alpha, a.ptr, lda,
                         x.ptr, 1, beta, y.ptr, 1)}
    unsafe { free(alpha) }
    unsafe { free(beta) }
    return y
}

public func cj_zgemv_trans(x: Vector<Complex64>, a: Matrix<Complex64>): Vector<Complex64> {
    if (a.getRows() != x.size()) {
        throw IllegalArgumentException("Vector-matrix multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var alpha: CPointer<Unit> = unsafe {malloc(UIntNative(16))}
    var beta: CPointer<Unit> = unsafe {malloc(UIntNative(16))}
    Complex64.write(alpha, Complex64(1.0, 0.0), 0)
    Complex64.write(beta, Complex64(0.0, 0.0), 0)
    let y = empty<Complex64>(n)
    unsafe { cblas_zgemv(CblasColMajor, CblasTrans, m, n, alpha, a.ptr, lda,
                         x.ptr, 1, beta, y.ptr, 1)}
    unsafe { free(alpha) }
    unsafe { free(beta) }
    return y
}

public func cj_cgemv(a: Matrix<Complex32>, x: Vector<Complex32>): Vector<Complex32> {
    if (a.getCols() != x.size()) {
        throw IllegalArgumentException("Matrix-vector multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var alpha: CPointer<Unit> = unsafe {malloc(UIntNative(8))}
    var beta: CPointer<Unit> = unsafe {malloc(UIntNative(8))}
    Complex32.write(alpha, Complex32(1.0, 0.0), 0)
    Complex32.write(beta, Complex32(0.0, 0.0), 0)
    let y = empty<Complex32>(m)
    unsafe { cblas_cgemv(CblasColMajor, CblasNoTrans, m, n, alpha, a.ptr, lda,
                         x.ptr, 1, beta, y.ptr, 1)}
    unsafe { free(alpha) }
    unsafe { free(beta) }
    return y
}

public func cj_cgemv_trans(x: Vector<Complex32>, a: Matrix<Complex32>): Vector<Complex32> {
    if (a.getRows() != x.size()) {
        throw IllegalArgumentException("Vector-matrix multiply: dimension mismatch")
    }
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var alpha: CPointer<Unit> = unsafe {malloc(UIntNative(8))}
    var beta: CPointer<Unit> = unsafe {malloc(UIntNative(8))}
    Complex32.write(alpha, Complex32(1.0, 0.0), 0)
    Complex32.write(beta, Complex32(0.0, 0.0), 0)
    let y = empty<Complex32>(n)
    unsafe { cblas_cgemv(CblasColMajor, CblasTrans, m, n, alpha, a.ptr, lda,
                         x.ptr, 1, beta, y.ptr, 1)}
    unsafe { free(alpha) }
    unsafe { free(beta) }
    return y
}

@Test
public class TestBlasL2 {
    @TestCase
    func test_dgemv(): Unit {
        let A = matrix<Float64>(
            [[1.0, 2.0, 4.0, 6.0],
             [4.0, 6.0, 8.0, 10.0],
             [7.0, 9.0, 11.0, 13.0]]
        )
        let x = vector<Float64>([1.0, 2.0, 3.0, 4.0])
        let y = cj_dgemv(A, x)
        let expected_y = vector<Float64>([41.0, 80.0, 110.0])
        @Assert(approxEqual(y, expected_y))
    }

    @TestCase
    func test_dgemv_trans(): Unit {
        let A = matrix<Float64>(
            [[1.0, 2.0, 4.0, 6.0],
             [4.0, 6.0, 8.0, 10.0],
             [7.0, 9.0, 11.0, 13.0]]
        )
        let x = vector<Float64>([1.0, 2.0, 3.0])
        let y = cj_dgemv_trans(x, A)
        let expected_y = vector<Float64>([30.0, 41.0, 53.0, 65.0])
        @Assert(approxEqual(y, expected_y))
    }

    @TestCase
    func test_sgemv(): Unit {
        let A = matrix<Float32>(
            [[1.0, 2.0, 4.0, 6.0],
            [4.0, 6.0, 8.0, 10.0],
            [7.0, 9.0, 11.0, 13.0]]
        )
        let x = vector<Float32>([1.0, 2.0, 3.0, 4.0])
        let y = cj_sgemv(A, x)
        let expected_y = vector<Float32>([41.0, 80.0, 110.0])
        @Assert(approxEqual(y, expected_y))
    }

    @TestCase
    func test_sgemv_trans(): Unit {
        let A = matrix<Float32>(
            [[1.0, 2.0, 4.0, 6.0],
            [4.0, 6.0, 8.0, 10.0],
            [7.0, 9.0, 11.0, 13.0]]
        )
        let x = vector<Float32>([1.0, 2.0, 3.0])
        let y = cj_sgemv_trans(x, A)
        let expected_y = vector<Float32>([30.0, 41.0, 53.0, 65.0])
        @Assert(approxEqual(y, expected_y))
    }

    @TestCase
    func test_zgemv(): Unit {
        let A = matrix<Complex64>(
            [[Complex64(1.0, 1.0), Complex64(0.0, 3.0), Complex64(2.0, -1.0)],
            [Complex64(0.0, 3.0), Complex64(2.0, 0.0), Complex64(1.0, -1.0)]]
        )
        let x = vector<Complex64>(
            [Complex64(1.0, 2.0), Complex64(3.0, 4.0), Complex64(-1.0, 1.0)]
        )
        let y = cj_zgemv(A, x)
        let expected_y = vector<Complex64>(
            [Complex64(-14.0, 15.0), Complex64(0.0, 13.0)]
        )
        @Assert(approxEqualC(y, expected_y))
    }

    @TestCase
    func test_zgemv_trans(): Unit {
        let A = matrix<Complex64>(
            [[Complex64(1.0, 1.0), Complex64(0.0, 3.0), Complex64(2.0, -1.0)],
            [Complex64(0.0, 3.0), Complex64(2.0, 0.0), Complex64(1.0, -1.0)]]
        )
        let x = vector<Complex64>(
            [Complex64(1.0, 2.0), Complex64(3.0, 4.0)]
        )
        let y = cj_zgemv_trans(x, A)
        let expected_y = vector<Complex64>(
            [Complex64(-13.0, 12.0), Complex64(0.0, 11.0), Complex64(11.0, 4.0)]
        )
        @Assert(approxEqualC(y, expected_y))
    }

    @TestCase
    func test_cgemv(): Unit {
        let A = matrix<Complex32>(
            [[Complex32(1.0, 1.0), Complex32(0.0, 3.0), Complex32(2.0, -1.0)],
            [Complex32(0.0, 3.0), Complex32(2.0, 0.0), Complex32(1.0, -1.0)]]
        )
        let x = vector<Complex32>(
            [Complex32(1.0, 2.0), Complex32(3.0, 4.0), Complex32(-1.0, 1.0)]
        )
        let y = cj_cgemv(A, x)
        let expected_y = vector<Complex32>(
            [Complex32(-14.0, 15.0), Complex32(0.0, 13.0)]
        )
        @Assert(approxEqualC(y, expected_y))
    }

    @TestCase
    func test_cgemv_trans(): Unit {
        let A = matrix<Complex32>(
            [[Complex32(1.0, 1.0), Complex32(0.0, 3.0), Complex32(2.0, -1.0)],
            [Complex32(0.0, 3.0), Complex32(2.0, 0.0), Complex32(1.0, -1.0)]]
        )
        let x = vector<Complex32>(
            [Complex32(1.0, 2.0), Complex32(3.0, 4.0)]
        )
        let y = cj_cgemv_trans(x, A)
        let expected_y = vector<Complex32>(
            [Complex32(-13.0, 12.0), Complex32(0.0, 11.0), Complex32(11.0, 4.0)]
        )
        @Assert(approxEqualC(y, expected_y))
    }
}
