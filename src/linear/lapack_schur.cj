package linear

// lapack_int LAPACKE_dgees( int matrix_layout, char jobvs, char sort,
//                           LAPACK_D_SELECT2 select, lapack_int n, double* a,
//                           lapack_int lda, lapack_int* sdim, double* wr,
//                           double* wi, double* vs, lapack_int ldvs )

foreign func LAPACKE_dgees(
    matrix_layout: IntNative,  // row or column major
    jobvs: UInt8,               // side to multiply Q ('l' or 'r')
    sort: UInt8,              // whether to apply transpose ('n' or 't')
    select: Bool,              // number of rows in A
    n: IntNative,              // number of columns in A
    a: CPointer<Float64>,      // the m-by-n matrix (output - elementary reflectors)
    lda: IntNative,            // leading dimension of A
    sdim: CPointer<Int64>,
    wr: CPointer<Float64>,
    wi: CPointer<Float64>,
    vs: CPointer<Float64>,
    ldvs: IntNative     // output - scalar factors of elementary reflectors
): Int64

public func schur(a: Matrix<Float64>): (Matrix<Float64>, Matrix<Float64>) {
    let jobvs: Char = 'v'
    let sort: Char = 'n'
    let cjobvs: UInt32 = UInt32(jobvs)
    let csort: UInt32 = UInt32(sort)
    let select: Bool = false
    var sdim  =  vector<Int64>([0])
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    let ldvs: Int64 = n
    var wr = zeros<Float64>(n)
    var wi = zeros<Float64>(n)
    var vs = zeros<Float64>(ldvs, n)
    let a_copy = a.copy()
    var info = unsafe { LAPACKE_dgees(LAPACK_COL_MAJOR, UInt8(cjobvs), UInt8(csort), select, IntNative(n),
                         a_copy.ptr, IntNative(lda), sdim.ptr, wr.ptr, wi.ptr, vs.ptr, IntNative(ldvs)) }
    return (a_copy, vs)
}

public func testSchur() {
    print("    - testSchur\n")
    var a = matrix<Float64>(
        [[0.0, 2.0, 2.0],
         [0.0, 1.0, 2.0],
         [1.0, 0.0, 1.0]]
    )
    let (t, z) = schur(a)
    var expected_t = matrix<Float64>(
        [[2.658967, 1.424405, -1.929334],
         [0.000000, -0.329484, -0.490637],
         [0.000000, 1.311789, -0.329484]]
    )
    var expected_z = matrix<Float64>(
        [[0.727116, -0.601562, 0.330796],
         [0.528394, 0.798019, 0.289768],
         [0.438294, 0.035904, -0.898114]]
    )
    assertApproxEqual(t, expected_t, atol:1e-6)
    assertApproxEqual(z, expected_z, atol:1e-6)
}

public func testDgees() {
    print("    - testDgees\n")
    let jobvs: Char = 'v'
    let sort: Char = 'n'
    let cjobvs: UInt32 = UInt32(jobvs)
    let csort: UInt32 = UInt32(sort)
    let select: Bool = false
    var sdim  =  vector<Int64>([0])
    var a = matrix<Float64>(
        [[0.0, 2.0, 2.0],
         [0.0, 1.0, 2.0],
         [1.0, 0.0, 1.0]]
    )
    let m = a.getRows()
    let n = a.getCols() 
    let lda: Int64 = m
    let ldvs: Int64 = n
    var wr = zeros<Float64>(n)
    var wi = zeros<Float64>(n)
    var vs = zeros<Float64>(ldvs, n)
    var info = unsafe { LAPACKE_dgees(LAPACK_COL_MAJOR, UInt8(cjobvs), UInt8(csort), select, IntNative(n),
                         a.ptr, IntNative(lda), sdim.ptr, wr.ptr, wi.ptr, vs.ptr, IntNative(ldvs)) }

    // // Now read the eigenvalues and eigenvectors
    // let eigvals = empty<Complex64>(n)
    // let eigvecs = empty<Complex64>(n, n)
    // var i: Int64 = 0
    // while (i < n) {
    //     eigvals[i] = Complex64(wr[i], wi[i])
    //     if (wi[i] > 0.0) {
    //         // Pair of complex eigenvalues.
    //         eigvals[i+1] = Complex64(wr[i+1], wi[i+1])
    //         for (j in 0..n) {
    //             eigvecs[j,i] = Complex64(vs[j,i], vs[j,i+1])
    //             eigvecs[j,i+1] = Complex64(vs[j,i], -vs[j,i+1])
    //         }
    //         i += 2
    //     } else {
    //         // Real eigenvalue.
    //         for (j in 0..n) {
    //             eigvecs[j,i] = Complex64(vs[j,i], 0.0)
    //         }
    //         i += 1
    //     }
    // }
    var expected_t = matrix<Float64>(
        [[2.658967, 1.424405, -1.929334],
         [0.000000, -0.329484, -0.490637],
         [0.000000, 1.311789, -0.329484]]
    )
    var expected_z = matrix<Float64>(
        [[0.727116, -0.601562, 0.330796],
         [0.528394, 0.798019, 0.289768],
         [0.438294, 0.035904, -0.898114]]
    )
    assertApproxEqual(a, expected_t, atol:1e-6)
    assertApproxEqual(vs, expected_z, atol:1e-6)
    
    // for(i in 0..3) {
    //     for (j in 0..3) {
    //         print("${a[i,j]} ")
    //     }
    //     print("\n")
    // }
    // print("wr:\n")
    // for(i in 0..3) {
    //     print("${wr[i]} ")
    // }
    // print("wi:\n")
    // for(i in 0..3) {
    //     print("${wi[i]} ")
    // }
    // print("vs:\n")
    // for(i in 0..3) {
    //     for (j in 0..3) {
    //         print("${vs[i,j]} ")
    //     }
    //     print("\n")
    // }
}