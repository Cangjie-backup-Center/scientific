package linear

foreign func LAPACKE_dgetrf(
    matrix_layout: IntNative,
    m: IntNative,
    n: IntNative,
    a: CPointer<Float64>,
    lda: IntNative,
    ipiv: CPointer<Int32>):
    Int64

public func cj_dgetrf(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    let minmn = min(m,n)
    var ipiv = Vector<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    var l = a.copy()
    var u = a.copy()
    for (i in 0..m) {
        for (j in 0..n) {
            if(i<=j) {
                l[(i,j)] = 0.0
            }
            if(i==j) {
                l[(i,j)] = 1.0
            }
            if(i>j) {
                u[(i,j)] = 0.0
            }
        } 
    }
    var arr = Vector<Int64>(minmn)
    for(i in 0..minmn) {
        arr[i] = i+1
    }
    for(i in 0..minmn) {
        var tmp = arr[i]
        arr[i] = arr[Int64(ipiv[i])-1]
        arr[Int64(ipiv[i])-1] = tmp
    }
    var p = Matrix<Float64>(minmn, minmn)
    for (i in 0..minmn) {
        for (j in 0..minmn) {
            p[(i,j)] = 0.0
        }
    }
    for (i in 0..minmn) {
        p[(arr[i]-1,i)] =1.0
    }
    return (p, l, u)

}

public func testLu() {
    print("    - testLu\n")
    var a: Matrix<Float64> = Matrix.fromMatrix(
        [[4.0, 2.0, 1.0, 5.0],
         [8.0, 7.0, 2.0, 10.0],
         [4.0, 8.0, 3.0, 6.0],
         [6.0, 8.0, 4.0, 9.0]]
    )
    var (p, l, u) = unsafe { cj_dgetrf(a) }
    var pl = cj_dgemm(p,l)
    var plu = cj_dgemm(pl,u)
    var expected_plu: Matrix<Float64> = Matrix.fromMatrix(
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
    var a: Matrix<Float64> = Matrix.fromMatrix(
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
    var ipiv = Vector<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    var l = a.copy()
    var u = a.copy()
    for (i in 0..m) {
        for (j in 0..n) {
            if(i<=j) {
                l[(i,j)] = 0.0
            }
            if(i==j) {
                l[(i,j)] = 1.0
            }
            if(i>j) {
                u[(i,j)] = 0.0
            }
        } 
    }


    var arr = Vector<Int64>(min(m,n))
    for(i in 0..minmn) {
        arr[i] = i+1
    }

    for(i in 0..minmn) {
        var tmp = arr[i]
        arr[i] = arr[Int64(ipiv[i])-1]
        arr[Int64(ipiv[i])-1] = tmp
    }

    var p = Matrix<Float64>(minmn, minmn)
    for (i in 0..minmn) {
        for (j in 0..minmn) {
            p[(i,j)] = 0.0
        }
    }
    for (i in 0..minmn) {
        p[(arr[i]-1,i)] =1.0
    }


    var pl = cj_dgemm(p,l)
    
    var plu = cj_dgemm(pl,u)
    // for (i in 0..m) {
    //     for (j in 0..n) {
    //         print("${plu[(i,j)]} ")
    //     }
    //     print("\n")
    // }

    var expected_plu: Matrix<Float64> = Matrix.fromMatrix(
        [[2.0, 5.0, 8.0, 7.0],
         [5.0, 2.0, 2.0, 8.0],
         [7.0, 5.0, 6.0, 6.0],
         [5.0, 4.0, 4.0, 8.0]]
    )
    assertApproxEqual(plu, expected_plu, atol:1e-6)
}