package linear
from std import math.*

public func expm(a: Matrix<Float64>) {
    if (!a.isSquare()) {
        throw IllegalArgumentException("expm: matrix must be square")
    }
    var A_L1 = norm(a,'1')
    var e: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var ucopy: Matrix<Float64> = e
    var vcopy: Matrix<Float64> = e
    var n_squarings: Int64 = 0
    if (A_L1 < 0.01495585217958292) {
        var (u,v) = pade3(a)
        ucopy = u
        vcopy = v
    } else if (A_L1 < 0.253939833006323) {
        var (u,v) = pade5(a)
        ucopy = u
        vcopy = v
    } else if (A_L1 < 0.9504178996162932) {
        var (u,v) = pade7(a)
        ucopy = u
        vcopy = v
    } else if (A_L1 < 2.097847961257068) {
        var (u,v) = pade9(a)
        ucopy = u
        vcopy = v
    } else {
        var maxnorm = 5.371920351148152
        n_squarings = max(0, Int64(ceil(log2(A_L1 / maxnorm))))
        var aa = a * (1.0 / exp2(Float64(n_squarings)))
        
        var (u,v) = pade13(aa)
        ucopy = u
        vcopy = v
    }
    var p = ucopy + vcopy

    var q = -1.0 * ucopy + vcopy

    var r = solve(q,p)
    //squaring step to undo scaling
    for (i in 0..n_squarings) {
        r = cj_dgemm(r,r)
    }
    return r

}

public func pade3(a: Matrix<Float64>): (Matrix<Float64>, Matrix<Float64>) {
    var b = vector<Float64> (
        [120.0, 60.0, 12.0, 1.0]
    )    
    var ident: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var a2 = cj_dgemm(a, a)
    var u = cj_dgemm(a, (a2*b[3] + ident*b[1]))
    var v = a2*b[2] + ident*b[0]
    return (u,v)
}

public func pade5(a: Matrix<Float64>) {
    var b = vector<Float64> (
        [30240.0, 15120.0, 3360.0, 420.0, 30.0, 1.0]
    )    
    var ident: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var a2 = cj_dgemm(a, a)
    var a4 = cj_dgemm(a2, a2)
    var u = cj_dgemm(a, (b[5]*a4 + b[3]*a2 + b[1]*ident))
    var v = b[4]*a4 + b[2]*a2 + b[0]*ident
    return (u,v)
}

public func pade7(a: Matrix<Float64>) {
    var b = vector<Float64> (
        [17297280.0, 8648640.0, 1995840.0, 277200.0, 25200.0, 1512.0, 56.0, 1.0]
    )    
    var ident: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var a2 = cj_dgemm(a, a)
    var a4 = cj_dgemm(a2, a2)
    var a6 = cj_dgemm(a4, a2)
    var u = cj_dgemm(a, (b[7]*a6 + b[5]*a4 + b[3]*a2 + b[1]*ident))
    var v = b[6]*a6 + b[4]*a4 + b[2]*a2 + b[0]*ident
    return (u,v)
}

public func pade9(a: Matrix<Float64>) {
    var b = vector<Float64> (
        [17643225600.0, 8821612800.0, 2075673600.0, 302702400.0, 30270240.0,
         2162160.0, 110880.0, 3690.0, 90.0, 1.0]
    )    
    var ident: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var a2 = cj_dgemm(a, a)
    var a4 = cj_dgemm(a2, a2)
    var a6 = cj_dgemm(a4, a2)
    var a8 = cj_dgemm(a6, a2)
    var u = cj_dgemm(a, (b[9]*a8 + b[7]*a6 + b[5]*a4 + b[3]*a2 + b[1]*ident))
    var v = b[8]*a8 + b[6]*a6 + b[4]*a4 + b[2]*a2 + b[0]*ident
    return (u,v)
}

public func pade13(a: Matrix<Float64>) {
    var b = vector<Float64> (
        [64764752532480000.0, 32382376266240000.0, 7771770303897600.0, 
        1187353796428800.0, 129060195264000.0, 10559470521600.0, 670442572800.0,
         33522128640.0, 1323241920.0, 40840800.0, 960960.0, 16380.0, 182.0, 1.0]
    )
    var ident: Matrix<Float64> = eye(a.getRows(), a.getCols())
    var a2 = cj_dgemm(a, a)
    var a4 = cj_dgemm(a2, a2)
    var a6 = cj_dgemm(a4, a2)
    var u = cj_dgemm(a, cj_dgemm(a6, b[13]*a6 + b[11]*a4 + b[9]*a2) + b[7]*a6 + b[5]*a4 + b[3]*a2 + b[1]*ident)    
    var v = cj_dgemm(a6, b[12]*a6 + b[10]*a4 + b[8]*a2) + b[6]*a6 + b[4]*a4 + b[2]*a2 + b[0]*ident
    return (u,v)
}

public func testExpm() {
    print("    - testExpm\n")
    var a1 = matrix<Float64>(
        [[1.0, 2.0],
         [-1.0, 3.0]]
    )
    var a2 = matrix<Float64>(
        [[1.0, 1.0, 0.0],
        [ 0.0, 0.0, 2.0],
        [ 0.0, 0.0, -1.0]]
    )
    let r1 = expm(a1)
    let r2 = expm(a2)
    var expected_r1 = matrix<Float64>(
        [[-2.225352, 12.435353],
         [-6.217676, 10.210000]]
    )
    var expected_r2 = matrix<Float64>(
        [[2.718282, 1.718282, 1.086161],
         [0.000000, 1.000000, 1.264241],
         [0.000000, 0.000000, 0.367879]]
    )

    // for(i in 0..a.getCols()) {
    //     for (j in 0..a.getCols()) {
    //         print("${r[i,j]} ")
    //     }
    //     print("\n")
    // }
    assertApproxEqual(r1, expected_r1, atol:1e-6)
    assertApproxEqual(r2, expected_r2, atol:1e-6)
}