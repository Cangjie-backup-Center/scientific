package linear

foreign func LAPACKE_dgetrf(
    matrix_layout: IntNative,
    m: IntNative,
    n: IntNative,
    a: CPointer<Float64>,
    lda: IntNative,
    ipiv: CPointer<Int32>):
    Int64

public func lu(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    let minmn = min(m,n)
    var ipiv = zeros<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    var l = a.copy()
    var u = a.copy()
    for (i in 0..m) {
        for (j in 0..n) {
            if(i<=j) {
                l[i,j] = 0.0
            }
            if(i==j) {
                l[i,j] = 1.0
            }
            if(i>j) {
                u[i,j] = 0.0
            }
        } 
    }
    var arr = vector<Int64>(minmn, {i => i + 1})
    for(i in 0..minmn) {
        var tmp = arr[i]
        arr[i] = arr[Int64(ipiv[i])-1]
        arr[Int64(ipiv[i])-1] = tmp
    }
    var p = zeros<Float64>(minmn, minmn)
    for (i in 0..minmn) {
        p[arr[i]-1, i] =1.0
    }
    return (p, l, u)

}

public func lu_factor(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols()
    var acopy = a.copy()
    let lda: Int64 = m
    let minmn = min(m,n)
    var ipiv = zeros<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        acopy.ptr, IntNative(lda), ipiv.ptr) }
    return (acopy, ipiv)
}

public func testLuFactor() {

    var a = matrix<Float64>(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    var (l_u, piv) = lu_factor(a)
    var expected_lu = matrix<Float64>(
        [[7.000000, 5.000000, 6.000000, 6.000000],
         [0.285714, 3.571429, 6.285714, 5.285714],
         [0.714286, 0.120000, -1.040000, 3.080000],
         [0.714286, -0.440000, -0.461538, 7.461538]]
    )
    var expected_piv = vector<Int32>(
        [3, 3, 4, 4]
    )
    assertApproxEqual(l_u, expected_lu, atol:1e-6)
    assertEqual(piv, expected_piv)
}

public func testLu() {
    print("    - testLu\n")
    var a = matrix<Float64>(
        [[4.0, 2.0, 1.0, 5.0],
         [8.0, 7.0, 2.0, 10.0],
         [4.0, 8.0, 3.0, 6.0],
         [6.0, 8.0, 4.0, 9.0]]
    )
    var (p, l, u) = unsafe { lu(a) }
    var pl = cj_dgemm(p,l)
    var plu = cj_dgemm(pl,u)
    var expected_plu = matrix<Float64>(
        [[4.0, 2.0, 1.0, 5.0],
         [8.0, 7.0, 2.0, 10.0],
         [4.0, 8.0, 3.0, 6.0],
         [6.0, 8.0, 4.0, 9.0]]
    )
    assertApproxEqual(plu, expected_plu, atol:1e-6)
}

public func testDgetrf() {

    print("    - testDgetrf\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a = matrix<Float64>(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    // Int32 is needed for LAPACK
    let minmn = min(m,n)
    var ipiv = zeros<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    var l = a.copy()
    var u = a.copy()
    for (i in 0..m) {
        for (j in 0..n) {
            if(i<=j) {
                l[i,j] = 0.0
            }
            if(i==j) {
                l[i,j] = 1.0
            }
            if(i>j) {
                u[i,j] = 0.0
            }
        } 
    }


    var arr = vector<Int64>(min(m,n), {i => i + 1})

    for(i in 0..minmn) {
        var tmp = arr[i]
        arr[i] = arr[Int64(ipiv[i])-1]
        arr[Int64(ipiv[i])-1] = tmp
    }

    var p = zeros<Float64>(minmn, minmn)
    for (i in 0..minmn) {
        p[arr[i]-1,i] =1.0
    }


    var pl = cj_dgemm(p,l)
    
    var plu = cj_dgemm(pl,u)

    var expected_plu = matrix<Float64>(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    assertApproxEqual(plu, expected_plu, atol:1e-6)
}