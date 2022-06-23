package linear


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

public func testEig1() {
    print("    - testEig1\n")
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

public func testEigvals() {
    print("    - testEigvals\n")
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

public func testEig() {
    testEig1()
    testEigvals()
}