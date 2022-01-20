package linear

/* abd is a pointer to Float64. */
foreign func dpbfa(abd: Int64, lda: IntNative, n: IntNative, m: IntNative): Int64

/* abd and b are pointers to Float64. */
foreign func dpbsl(abd: Int64, lda: IntNative, n: IntNative, m: IntNative, b: Int64): Unit

external func dpbfa(a: Tensor<Float64>, m: Int64): Int64 {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dpbfa: input should be a matrix (spec of symmetric banded matrix).")
    }
    let lda = a.getRows()
    let n = a.getCols()
    let info = unsafe { dpbfa(a.ptr, IntNative(lda), IntNative(n), IntNative(m)) }
    return info
}

external func dpbsl(a: Tensor<Float64>, m: Int64, b: Tensor<Float64>): Unit {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dpbsl: input a should be a matrix (spec of symmetric banded matrix).")
    }
    if (!b.isVector()) {
        throw IllegalArgumentException("dpbsl: input b should be a vector.")
    }
    let lda = a.getRows()
    let n = a.getCols()
    unsafe { dpbsl(a.ptr, IntNative(lda), IntNative(n), IntNative(m), b.ptr) }
}

external func testDpbsl(){
    print("    - testDpbsl\n")
    
    let N: Int64 = 10
    let LDA: Int64 = 2
    
    var a = Tensor<Float64>(LDA, N)
    var b = Tensor<Float64>(N)
    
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
    var expected = Tensor<Float64>(N, { i => Float64(1.0) })
    assertApproxEqual(b, expected)
}
