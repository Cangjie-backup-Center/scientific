package linear

import utils.assertEqual

foreign func dgefa(
    a: CPointer<Float64>,
    lda: IntNative,
    n: IntNative,
    ipvt: CPointer<Int64>
): Int64

foreign func dgesl(
    a: CPointer<Float64>,
    lda: IntNative,
    n: IntNative,
    ipvt: CPointer<Int64>,
    b: CPointer<Float64>,
    job: IntNative
): Unit

public func dgefa(a: Matrix<Float64>, ipvt: Vector<Int64>): Int64 {
    let lda = a.getRows()
    let n = a.getCols()
    let info = unsafe { dgefa(a.ptr, IntNative(lda), IntNative(n), ipvt.ptr) }
    return info
}

public func dgesl(a: Matrix<Float64>, b: Vector<Float64>, ipvt: Vector<Int64>, job: Int64): Unit {
    let lda = a.getRows()
    let n = a.getCols()
    unsafe { dgesl(a.ptr, IntNative(lda), IntNative(n), ipvt.ptr, b.ptr, IntNative(job)) }
} 

public func testDgesl() {
    print("    - testDgesl\n")
    
    let N: Int64 = 3
    var a = matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0],
         [7.0, 8.0, 0.0]]
    )

    var b = vector<Float64>(
        [6.0, 15.0, 15.0]
    )

    var ipvt = zeros<Int64>(N)

    /* Factor the matrix. */
    let info = dgefa(a, ipvt)
    assertEqual(info, 0)

    /* Solve the system. */
    let job: Int64 = 0
    dgesl(a, b, ipvt, job)

    var expected = vector<Float64>([1.0, 1.0, 1.0])
    assertApproxEqual(b, expected)
}
