package linear

/* abd is a pointer to Float64. */
foreign func dpbfa(
    abd: CPointer<Float64>,
    lda: IntNative,
    n: IntNative,
    m: IntNative): Int64

/* abd and b are pointers to Float64. */
foreign func dpbsl(
    abd: CPointer<Float64>,
    lda: IntNative,
    n: IntNative,
    m: IntNative,
    b: CPointer<Int64>): Unit

public func dpbfa(a: Matrix<Float64>, m: Int64): Int64 {
    let lda = a.getRows()
    let n = a.getCols()
    let info = unsafe { dpbfa(a.ptr, IntNative(lda), IntNative(n), IntNative(m)) }
    return info
}

public func dpbsl(a: Matrix<Float64>, m: Int64, b: Vector<Float64>): Unit {
    let lda = a.getRows()
    let n = a.getCols()
    unsafe { dpbsl(a.ptr, IntNative(lda), IntNative(n), IntNative(m), b.ptr) }
}

public func testDpbsl(){
    print("    - testDpbsl\n")
    
    let N: Int64 = 10
    let LDA: Int64 = 2
    
    var a = Matrix<Float64>(LDA, N)
    var b = Vector<Float64>(N)
    
    b[0] = 1.0
    for (i in 1..N-1) {
        b[i] = 0.0
    }
    b[N-1] = 1.0

    /* Set the number of nonzero diagonals. */
    let m: Int64 = 1

    /* Set the value of the subdiagonal and diagonal. */
    for (j in 0..N) {
        a[(0, j)] = -1.0
        a[(1, j)] = 2.0
    }

    /* Factor the matrix. */
    let info = dpbfa(a, m)
    assertEqual(info, 0)
    
    /* Solve the linear system. */
    dpbsl(a, m, b)

    /* Compare the results. */
    var expected = Vector<Float64>(N, { i => Float64(1.0) })
    assertApproxEqual(b, expected)
}
