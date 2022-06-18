package linear
import utils.*

public func orthogonal_procrustes(a: Matrix<Float64>, b: Matrix<Float64>) {
    var (u, w, vt) = cj_dgesvd((cj_dgemm(b.transpose(), a)).transpose())
    let R = cj_dgemm(u, vt)
    let scale = sum(w)
    return (R, scale)
}

// public func matrixSum(a: Matrix<Float64>) {
//     let row = a.getRows()
//     let col = a.getCols()
//     var sum: Float64 = 0.0
//     for (i in 0..row) {
//         for (j in 0..col) {
//             sum += a[i,j]
//         }
//     }
//     return sum
// }

public func bandwidth(a: Matrix<Float64>) {
    let row = a.getRows()
    let col = a.getCols()
    var lb: Int64 = 0
    var ub: Int64 = 0
    for (i in 0..row) {
        for (j in 0..col) {
            if (a[i,j] != 0.0) {
                var tmp = abs(i-j)
                if (i-j>0 && tmp>lb) {
                    lb = tmp
                }
                if (j-i>0 && tmp>ub) {
                    ub = tmp
                }
            }
        }
    }
    return (lb, ub)
    
}

public func issymmetric(a: Matrix<Float64>) {
    if(a.transpose() == a) {
        return true
    } else {
        return false
    }
}

public func testProcrustes() {
    print("    - testProcrustes\n")
    var a = matrix<Float64>(
        [[2.0, 0.0, 1.0],
         [-2.0, 0.0, 0.0]]
    )
    var b = matrix<Float64>(
        [[1.0, 0.0, 2.0],
         [0.0, 0.0, -2.0]]
    )
    var (R, sca) = orthogonal_procrustes(a, b)
    var expected_R = matrix<Float64>(
        [[0.0, 0.0, 1.0],
         [0.0, 1.0, 0.0],
         [1.0, 0.0, 0.0]]
    )
    var expected_sca: Float64 = 9.0
    assertApproxEqual(R, expected_R, atol:1e-6)
    assertEqual(sca, expected_sca)
}

public func testBandwidth() {
    print("    - testBandwidth\n")
    var a = matrix<Float64>(
        [[3.0, 0.0, 0.0, 0.0, 0.0],
         [0.0, 4.0, 0.0, 0.0, 0.0],
         [0.0, 0.0, 5.0, 1.0, 0.0],
         [8.0, 0.0, 0.0, 6.0, 2.0],
         [0.0, 9.0, 0.0, 0.0, 7.0]]
    )
    var (lb, ub) = bandwidth(a)
    var expected_lb: Int64 = 3
    var expected_ub: Int64 = 1
    assertEqual(lb, expected_lb)
    assertEqual(ub, expected_ub)
}

public func testSymmetric() {
    print("    - testSymmetric\n")
    var a = matrix<Float64>(
        [[0.0, 0.0, 1.0],
         [0.0, 1.0, 0.0],
         [1.0, 0.0, 0.0]]
    )
    assertTrue(issymmetric(a))
}