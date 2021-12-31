package linear

/* abd and b are pointers to Float64. */
foreign func dpbdi(abd: Int64, lda: IntNative, n: IntNative, m: IntNative, b: Int64): Unit

external func dpbdi(a: Tensor<Float64>, m: Int64, det: Tensor<Float64>): Unit {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dpbdi: input should be a matrix (spec of symmetric banded matrix).")
    }
    let lda = a.getRows()
    let n = a.getCols()
    unsafe { dpbdi(a.ptr, IntNative(lda), IntNative(n), IntNative(m), det.ptr) }
}

external func testDpbdi() {
    print("    - testDpbdi\n")

    let N_MAX: Int64 = 128
    let LDA: Int64 = 2
    let det = Tensor<Float64>(2)
    let m: Int64 = 1
        
    var nnn: Int64 = 1
    let max: Int64 = 7

    var expected: List<List<Float64>> = [
        [3.000000,  0.000000],
        [5.000000,  0.000000],
        [9.000000,  0.000000],
        [1.700000,  1.000000],
        [3.300000,  1.000000],
        [6.500000,  1.000000],
        [1.290000,  2.000000]
    ]

    for (n_log in 1..=max) {  
        nnn = 2 * nnn
        let a = Tensor<Float64>(LDA, nnn)
        a[(0,0)] = 0.0
        for (j in 1..nnn) {
            a[(0, j)] = -1.0
        }
        for (j in 0..nnn) {
            a[(1, j)] = 2.0
        }

        let info = dpbfa(a, m)
        assertEqual(info, 0)

        dpbdi(a, m, det)
        assertApproxEqual(det[0], expected[n_log-1][0])
        assertApproxEqual(det[1], expected[n_log-1][1])
    }
}
