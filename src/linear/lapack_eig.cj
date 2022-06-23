// LAPACK: functions for computing eigenvalues and eigenvectors.

package linear

/* Compute eigenvalue and eigenvectors of a general matrix. */
foreign func LAPACKE_dgeev(
    matrix_layout: IntNative,  // row or column major
    jobvl: UInt8,              // whether to compute left eigenvectors
    jobvr: UInt8,              // whether to compute right eigenvectors
    n: IntNative,              // size of square A
    a: CPointer<Float64>,      // matrix A (over-written)
    lda: IntNative,            // leading dimension of A
    wr: CPointer<Float64>,     // real part of eigenvalues
    wi: CPointer<Float64>,     // imaginary part of eigenvalues
    vl: CPointer<Float64>,     // left eigenvectors
    ldvl: IntNative,           // leading dimension of vl
    vr: CPointer<Float64>,     // right eigenvectors
    ldvr: IntNative            // leading dimension of vr
): Int64

/* Float32 version */
foreign func LAPACKE_sgeev(
    matrix_layout: IntNative,  // row or column major
    jobvl: UInt8,              // whether to compute left eigenvectors
    jobvr: UInt8,              // whether to compute right eigenvectors
    n: IntNative,              // size of square A
    a: CPointer<Float32>,      // matrix A (over-written)
    lda: IntNative,            // leading dimension of A
    wr: CPointer<Float32>,     // real part of eigenvalues
    wi: CPointer<Float32>,     // imaginary part of eigenvalues
    vl: CPointer<Float32>,     // left eigenvectors
    ldvl: IntNative,           // leading dimension of vl
    vr: CPointer<Float32>,     // right eigenvectors
    ldvr: IntNative            // leading dimension of vr
): Int64

/* Complex64 version */
foreign func LAPACKE_zgeev(
    matrix_layout: IntNative,  // row or column major
    jobvl: UInt8,              // whether to compute left eigenvectors
    jobvr: UInt8,              // whether to compute right eigenvectors
    n: IntNative,              // size of square A
    a: CPointer<Unit>,         // matrix A (over-written)
    lda: IntNative,            // leading dimension of A
    w: CPointer<Unit>,         // eigenvalues
    vl: CPointer<Unit>,        // left eigenvectors
    ldvl: IntNative,           // leading dimension of vl
    vr: CPointer<Unit>,        // right eigenvectors
    ldvr: IntNative            // leading dimension of vr
): Int64

/* Complex32 version */
foreign func LAPACKE_cgeev(
    matrix_layout: IntNative,  // row or column major
    jobvl: UInt8,              // whether to compute left eigenvectors
    jobvr: UInt8,              // whether to compute right eigenvectors
    n: IntNative,              // size of square A
    a: CPointer<Unit>,         // matrix A (over-written)
    lda: IntNative,            // leading dimension of A
    w: CPointer<Unit>,         // eigenvalues
    vl: CPointer<Unit>,        // left eigenvectors
    ldvl: IntNative,           // leading dimension of vl
    vr: CPointer<Unit>,        // right eigenvectors
    ldvr: IntNative            // leading dimension of vr
): Int64

public func testDgeev() {
    print("    - testDgeev\n")

    var a = matrix<Float64>(
        [[0.0, -1.0],
         [1.0, 0.0]]
    )
    let N: Int64 = a.getCols()
    var wr = zeros<Float64>(N)
    var wi = zeros<Float64>(N)
    var vl = zeros<Float64>(N, N)
    var vr = zeros<Float64>(N, N)
    let info = unsafe { LAPACKE_dgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_VECTOR, 
                        IntNative(N), a.ptr, IntNative(N), wr.ptr, wi.ptr, vl.ptr,
                        IntNative(N), vr.ptr, IntNative(N)) }
    var expected_wr = vector<Float64>(
        [0.0, 0.0]
    )
    var expected_wi = vector<Float64>(
        [1.0, -1.0]
    )
    assertApproxEqual(wr, expected_wr, atol:1e-6)
    assertApproxEqual(wi, expected_wi, atol:1e-6)
}

public func eig(a: Matrix<Float64>, right!:Bool = true): (Vector<Complex64>, Matrix<Complex64>) {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var wr = empty<Float64>(N)
    var wi = empty<Float64>(N)
    var v_read = empty<Float64>(N, N)
    var v_empty = empty<Float64>(N, N)
    let a_copy = a.copy()
    var info: Int64
    if (right) {
        info = unsafe { LAPACKE_dgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_empty.ptr,
                        IntNative(N), v_read.ptr, IntNative(N)) }
    } else {
        info = unsafe { LAPACKE_dgeev(LAPACK_COL_MAJOR, LAPACK_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_read.ptr,
                        IntNative(N), v_empty.ptr, IntNative(N)) }
    }

    // Now read the eigenvalues and eigenvectors
    let eigvals = empty<Complex64>(N)
    let eigvecs = empty<Complex64>(N, N)
    var i: Int64 = 0
    while (i < N) {
        eigvals[i] = Complex64(wr[i], wi[i])
        if (wi[i] > 0.0) {
            // Pair of complex eigenvalues.
            eigvals[i+1] = Complex64(wr[i+1], wi[i+1])
            for (j in 0..N) {
                eigvecs[j,i] = Complex64(v_read[j,i], v_read[j,i+1])
                eigvecs[j,i+1] = Complex64(v_read[j,i], -v_read[j,i+1])
            }
            i += 2
        } else {
            // Real eigenvalue.
            for (j in 0..N) {
                eigvecs[j,i] = Complex64(v_read[j,i], 0.0)
            }
            i += 1
        }
    }
    return (eigvals, eigvecs)
}

public func eigvals(a: Matrix<Float64>): Vector<Complex64> {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var wr = empty<Float64>(N)
    var wi = empty<Float64>(N)
    var v_e1 = empty<Float64>(N, N)
    var v_e2 = empty<Float64>(N, N)
    let a_copy = a.copy()
    var info = unsafe { LAPACKE_dgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_e1.ptr,
                        IntNative(N), v_e2.ptr, IntNative(N)) }
    // Now read the eigenvalues
    let eigvals = empty<Complex64>(N)
    for (i in 0..N) {
        eigvals[i] = Complex64(wr[i], wi[i])
    }
    return eigvals
}

public func eig(a: Matrix<Float32>, right!:Bool = true): (Vector<Complex32>, Matrix<Complex32>) {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var wr = empty<Float32>(N)
    var wi = empty<Float32>(N)
    var v_read = empty<Float32>(N, N)
    var v_empty = empty<Float32>(N, N)
    let a_copy = a.copy()
    var info: Int64
    if (right) {
        info = unsafe { LAPACKE_sgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_empty.ptr,
                        IntNative(N), v_read.ptr, IntNative(N)) }
    } else {
        info = unsafe { LAPACKE_sgeev(LAPACK_COL_MAJOR, LAPACK_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_read.ptr,
                        IntNative(N), v_empty.ptr, IntNative(N)) }
    }

    // Now read the eigenvalues and eigenvectors
    let eigvals = empty<Complex32>(N)
    let eigvecs = empty<Complex32>(N, N)
    var i: Int64 = 0
    while (i < N) {
        eigvals[i] = Complex32(wr[i], wi[i])
        if (wi[i] > Float32(0.0)) {
            // Pair of complex eigenvalues.
            eigvals[i+1] = Complex32(wr[i+1], wi[i+1])
            for (j in 0..N) {
                eigvecs[j,i] = Complex32(v_read[j,i], v_read[j,i+1])
                eigvecs[j,i+1] = Complex32(v_read[j,i], -v_read[j,i+1])
            }
            i += 2
        } else {
            // Real eigenvalue.
            for (j in 0..N) {
                eigvecs[j,i] = Complex32(v_read[j,i], 0.0)
            }
            i += 1
        }
    }
    return (eigvals, eigvecs)
}

public func eigvals(a: Matrix<Float32>): Vector<Complex32> {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var wr = empty<Float32>(N)
    var wi = empty<Float32>(N)
    var v_e1 = empty<Float32>(N, N)
    var v_e2 = empty<Float32>(N, N)
    let a_copy = a.copy()
    var info = unsafe { LAPACKE_sgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), wr.ptr, wi.ptr, v_e1.ptr,
                        IntNative(N), v_e2.ptr, IntNative(N)) }
    // Now read the eigenvalues
    let eigvals = empty<Complex32>(N)
    for (i in 0..N) {
        eigvals[i] = Complex32(wr[i], wi[i])
    }
    return eigvals
}

public func eig(a: Matrix<Complex64>, right!:Bool = true): (Vector<Complex64>, Matrix<Complex64>) {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var w = empty<Complex64>(N)
    var v_read = empty<Complex64>(N, N)
    var v_empty = empty<Complex64>(N, N)
    let a_copy = a.copy()
    var info: Int64
    if (right) {
        info = unsafe { LAPACKE_zgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_empty.ptr,
                        IntNative(N), v_read.ptr, IntNative(N)) }
    } else {
        info = unsafe { LAPACKE_zgeev(LAPACK_COL_MAJOR, LAPACK_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_read.ptr,
                        IntNative(N), v_empty.ptr, IntNative(N)) }
    }
    return (w, v_read)
}

public func eigvals(a: Matrix<Complex64>): Vector<Complex64> {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var w = empty<Complex64>(N)
    var v_e1 = empty<Complex64>(N, N)
    var v_e2 = empty<Complex64>(N, N)
    let a_copy = a.copy()
    var info = unsafe { LAPACKE_zgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_e1.ptr,
                        IntNative(N), v_e2.ptr, IntNative(N)) }
    return w
}

public func eig(a: Matrix<Complex32>, right!:Bool = true): (Vector<Complex32>, Matrix<Complex32>) {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var w = empty<Complex32>(N)
    var v_read = empty<Complex32>(N, N)
    var v_empty = empty<Complex32>(N, N)
    let a_copy = a.copy()
    var info: Int64
    if (right) {
        info = unsafe { LAPACKE_cgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_empty.ptr,
                        IntNative(N), v_read.ptr, IntNative(N)) }
    } else {
        info = unsafe { LAPACKE_cgeev(LAPACK_COL_MAJOR, LAPACK_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_read.ptr,
                        IntNative(N), v_empty.ptr, IntNative(N)) }
    }
    return (w, v_read)
}

public func eigvals(a: Matrix<Complex32>): Vector<Complex32> {
    if (!a.isSquare()) {
        throw IllegalArgumentException("eig: input matrix must be square")
    }

    let N: Int64 = a.getCols()
    var w = empty<Complex32>(N)
    var v_e1 = empty<Complex32>(N, N)
    var v_e2 = empty<Complex32>(N, N)
    let a_copy = a.copy()
    var info = unsafe { LAPACKE_cgeev(LAPACK_COL_MAJOR, LAPACK_NO_VECTOR, LAPACK_NO_VECTOR,
                        IntNative(N), a_copy.ptr, IntNative(N), w.ptr, v_e1.ptr,
                        IntNative(N), v_e2.ptr, IntNative(N)) }
    return w
}

public func testEigFloat64() {
    var a = matrix<Float64>(
        [[0.0, -1.0], [2.0, 0.0]]
    )
    var (evals, evecs) = eig(a)
    var expected_evals = vector<Complex64>([
        Complex64(0.0, 1.414214), Complex64(0.0, -1.414214)
    ])
    var expected_evecs = matrix<Complex64>([
        [Complex64(0.0, 0.577350), Complex64(0.0, -0.577350)],
        [Complex64(0.816497, 0.0), Complex64(0.816497, 0.0)]
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-6)
    assertApproxEqualC(evecs, expected_evecs, atol:1e-6)

    var (evals2, evecs2) = eig(a, right:false)
    var expected_evecs2 = matrix<Complex64>([
        [Complex64(0.816497, 0.0), Complex64(0.816497, 0.0)],
        [Complex64(0.0, -0.577350), Complex64(0.0, 0.577350)]
    ])
    assertApproxEqualC(evals2, expected_evals, atol:1e-6)
    assertApproxEqualC(evecs2, expected_evecs2, atol:1e-6)
}

public func testEigvalsFloat64() {
    var a = matrix<Float64>(
        [[1.0, 4.0, 2.0, 4.0],
         [0.25, 1.0, 0.5, 1.0],
         [0.5, 2.0, 1.0, 0.5],
         [0.25, 1.0, 2.0, 1.0]]
    )
    var evals = eigvals(a)
    var expected_evals = vector<Complex64>([
        Complex64(4.249226, 0.0), Complex64(-0.124613, 1.021513),
        Complex64(-0.124613, -1.021513), Complex64(0.0, 0.0)
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-6)
}

public func testEigFloat32() {
    var a = matrix<Float32>(
        [[0.0, -1.0], [2.0, 0.0]]
    )
    var (evals, evecs) = eig(a)
    var expected_evals = vector<Complex32>([
        Complex32(0.0, 1.414214), Complex32(0.0, -1.414214)
    ])
    var expected_evecs = matrix<Complex32>([
        [Complex32(0.0, 0.577350), Complex32(0.0, -0.577350)],
        [Complex32(0.816497, 0.0), Complex32(0.816497, 0.0)]
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-5)
    assertApproxEqualC(evecs, expected_evecs, atol:1e-5)

    var (evals2, evecs2) = eig(a, right:false)
    var expected_evecs2 = matrix<Complex32>([
        [Complex32(0.816497, 0.0), Complex32(0.816497, 0.0)],
        [Complex32(0.0, -0.577350), Complex32(0.0, 0.577350)]
    ])
    assertApproxEqualC(evals2, expected_evals, atol:1e-5)
    assertApproxEqualC(evecs2, expected_evecs2, atol:1e-5)
}

public func testEigvalsFloat32() {
    var a = matrix<Float32>(
        [[1.0, 4.0, 2.0, 4.0],
         [0.25, 1.0, 0.5, 1.0],
         [0.5, 2.0, 1.0, 0.5],
         [0.25, 1.0, 2.0, 1.0]]
    )
    var evals = eigvals(a)
    var expected_evals = vector<Complex32>([
        Complex32(4.249226, 0.0), Complex32(-0.124613, 1.021513),
        Complex32(-0.124613, -1.021513), Complex32(0.0, 0.0)
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-5)
}

public func testEigComplex64() {
    var a = matrix<Complex64>(
        [[Complex64(0.0, 0.0), Complex64(-1.0, 1.0)],
         [Complex64(2.0, 0.0), Complex64(0.0, 0.0)]]
    )
    var (evals, evecs) = eig(a)
    var expected_evals = vector<Complex64>([
        Complex64(0.643594, 1.553774), Complex64(-0.643594, -1.553774)
    ])
    var expected_evecs = matrix<Complex64>([
        [Complex64(0.246293, 0.594604), Complex64(-0.246293, -0.594604)],
        [Complex64(0.765367, 0.0), Complex64(0.765367, 0.0)]
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-6)
    assertApproxEqualC(evecs, expected_evecs, atol:1e-6)

    var (evals2, evecs2) = eig(a, right:false)
    var expected_evecs2 = matrix<Complex64>([
        [Complex64(0.765367, 0.0), Complex64(0.765367, 0.0)],
        [Complex64(0.246293, -0.594604), Complex64(-0.246293, 0.594604)]
    ])
    assertApproxEqualC(evals2, expected_evals, atol:1e-6)
    assertApproxEqualC(evecs2, expected_evecs2, atol:1e-6)
}

public func testEigvalsComplex64() {
    var a = matrix<Complex64>(
        [[Complex64(0.0, 0.0), Complex64(-1.0, 1.0)],
         [Complex64(2.0, 0.0), Complex64(0.0, 0.0)]]
    )
    var evals = eigvals(a)
    var expected_evals = vector<Complex64>([
        Complex64(0.643594, 1.553774), Complex64(-0.643594, -1.553774)
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-6)
}

public func testEigComplex32() {
    var a = matrix<Complex32>(
        [[Complex32(0.0, 0.0), Complex32(-1.0, 1.0)],
         [Complex32(2.0, 0.0), Complex32(0.0, 0.0)]]
    )
    var (evals, evecs) = eig(a)
    var expected_evals = vector<Complex32>([
        Complex32(0.643594, 1.553774), Complex32(-0.643594, -1.553774)
    ])
    var expected_evecs = matrix<Complex32>([
        [Complex32(0.246293, 0.594604), Complex32(-0.246293, -0.594604)],
        [Complex32(0.765367, 0.0), Complex32(0.765367, 0.0)]
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-5)
    assertApproxEqualC(evecs, expected_evecs, atol:1e-5)

    var (evals2, evecs2) = eig(a, right:false)
    var expected_evecs2 = matrix<Complex32>([
        [Complex32(0.765367, 0.0), Complex32(0.765367, 0.0)],
        [Complex32(0.246293, -0.594604), Complex32(-0.246293, 0.594604)]
    ])
    assertApproxEqualC(evals2, expected_evals, atol:1e-5)
    assertApproxEqualC(evecs2, expected_evecs2, atol:1e-5)
}

public func testEigvalsComplex32() {
    var a = matrix<Complex32>(
        [[Complex32(0.0, 0.0), Complex32(-1.0, 1.0)],
         [Complex32(2.0, 0.0), Complex32(0.0, 0.0)]]
    )
    var evals = eigvals(a)
    var expected_evals = vector<Complex32>([
        Complex32(0.643594, 1.553774), Complex32(-0.643594, -1.553774)
    ])
    assertApproxEqualC(evals, expected_evals, atol:1e-5)
}

public func testEig() {
    print("    - testEig\n")
    testEigFloat64()
    testEigvalsFloat64()
    testEigFloat32()
    testEigvalsFloat32()
    testEigComplex64()
    testEigvalsComplex64()
    testEigComplex32()
    testEigvalsComplex32()
}
