package stats.continuous

foreign func gengam (aa:Float32, bb:Float32): Float32
foreign func r8_gamma_pdf (beta:Float64, alpha:Float64, rval:Float64): Float64
foreign func cdfgam (which:CPointer<Int32>, p:CPointer<Float64>, q:CPointer<Float64>, x:CPointer<Float64>,
                    shape:CPointer<Float64>, scale:CPointer<Float64>, status:CPointer<Int32>, bound:CPointer<Float64>): Float64
foreign func r8_gamma_log(rval: Float64): Float64

/*
 * log gamma value
 */
public func gammaLog(rval: Float64): Float64 {
    var ans: Float64 = unsafe {r8_gamma_log(rval)}
    return ans
} 

/*
 * log multigamma value
 */
public func multiGammaLog(rval: Float64, dim: Int64): Float64 {
    let d = Float64(dim)
    let res1 = d * (d - 1.0) / 4.0 * log(PI64) 
    var res2 = 0.0
    for (i in 0..dim) {
        res2 += gammaLog(rval - Float64(i) / 2.0)
    }
    return res1 + res2
} 

/*
 * Probability density function for gamma distribution
 */
public func gammaPDF(rval: Float64, alpha: Float64, beta: Float64): Float64 {
    var ans: Float64 = unsafe {r8_gamma_pdf(beta, alpha, rval)}
    return ans
}

/*
 * Cumulative probability density function for chi distribution
 */
public func gammaCDF(rval: Float64, alpha: Float64, beta: Float64): Float64 {
    var t1 = unsafe {malloc(UIntNative(8))}
    var shape = unsafe { CPointer<Float64>(t1) }
    unsafe {shape.write(alpha)}

    var t2 = unsafe {malloc(UIntNative(8))}
    var scale = unsafe { CPointer<Float64>(t2) }
    unsafe {scale.write(1.0 / beta)}

    var t3 = unsafe {malloc(UIntNative(8))}
    var which = unsafe { CPointer<Int32>(t3) }
    unsafe {which.write(1)}

    var t4 = unsafe {malloc(UIntNative(8))}
    var p = unsafe { CPointer<Float64>(t4) }
    unsafe {p.write(0.0)}

    var t5 = unsafe {malloc(UIntNative(8))}
    var q = unsafe { CPointer<Float64>(t5) }
    unsafe {q.write(0.0)}

    var t6 = unsafe {malloc(UIntNative(8))}
    var status = unsafe { CPointer<Int32>(t6) }
    unsafe {status.write(0)}

    var t7 = unsafe {malloc(UIntNative(8))}
    var bound = unsafe { CPointer<Float64>(t7) }
    unsafe {bound.write(0.0)}

    var t8 = unsafe {malloc(UIntNative(8))}
    var x = unsafe { CPointer<Float64>(t8) }
    unsafe {x.write(rval)}

    unsafe {cdfgam (which, p, q, x, shape, scale, status, bound)}

    return unsafe {p.read()}
}


public func gammaPPF(pp: Float64, alpha: Float64, beta: Float64): Float64 {
    var t1 = unsafe {malloc(UIntNative(8))}
    var shape = unsafe { CPointer<Float64>(t1) }
    unsafe {shape.write(alpha)}

    var t2 = unsafe {malloc(UIntNative(8))}
    var scale = unsafe { CPointer<Float64>(t2) }
    unsafe {scale.write(1.0 / beta)}

    var t3 = unsafe {malloc(UIntNative(8))}
    var which = unsafe { CPointer<Int32>(t3) }
    unsafe {which.write(2)}

    var t4 = unsafe {malloc(UIntNative(8))}
    var p = unsafe { CPointer<Float64>(t4) }
    unsafe {p.write(pp)}

    var t5 = unsafe {malloc(UIntNative(8))}
    var q = unsafe { CPointer<Float64>(t5) }
    unsafe {q.write(1.0 -pp)}

    var t6 = unsafe {malloc(UIntNative(8))}
    var status = unsafe { CPointer<Int32>(t6) }
    unsafe {status.write(0)}

    var t7 = unsafe {malloc(UIntNative(8))}
    var bound = unsafe { CPointer<Float64>(t7) }
    unsafe {bound.write(0.0)}

    var t8 = unsafe {malloc(UIntNative(8))}
    var x = unsafe { CPointer<Float64>(t8) }
    unsafe {x.write(0.0)}

    unsafe {cdfgam (which, p, q, x, shape, scale, status, bound)}

    return unsafe {x.read()}
}


/*
 * Sampling from the gamma distribution
 * GengamSample(a:Float32, r:Float32): (A^R)/Gamma(R) * X^(R-1) * Exp(-A*X)
 * a => beta, r => alpha 
 */
public func gamSample(alpha: Float32, beta: Float32): Float32 {
    var ans: Float32 = unsafe {gengam (beta, alpha)}
    return ans
}

public func gamSample(alpha: Float64, beta: Float64): Float64 {
    var ans = Float64(gamSample(Float64(alpha), Float64(beta)))
    return ans
}

@Test
public class TestGamma {
    @TestCase
    func testGammaPDF(): Unit {
        @Assert(approxEqual(gammaPDF(1.0, 4.0, 1.0), 0.06131324019524039,  atol:1e-13))
        @Assert(approxEqual(gammaPDF(3.0, 4.0, 1.0), 0.22404180765538775,  atol:1e-13))
        @Assert(approxEqual(gammaPDF(5.0, 4.0, 1.0), 0.1403738958142805,   atol:1e-13))
        @Assert(approxEqual(gammaPDF(7.0, 4.0, 1.0), 0.052129252364199824, atol:1e-13))
        @Assert(approxEqual(gammaPDF(9.0, 4.0, 1.0), 0.014994291196531574, atol:1e-13))
    }

    @TestCase
    func testGammaCDF(): Unit {
        @Assert(approxEqual(gammaCDF(1.0, 4.0, 1.0), 0.01898815687615381,  atol:1e-13))
        @Assert(approxEqual(gammaCDF(3.0, 4.0, 1.0), 0.35276811121776874,  atol:1e-13))
        @Assert(approxEqual(gammaCDF(5.0, 4.0, 1.0), 0.7349740847026385,   atol:1e-13))
        @Assert(approxEqual(gammaCDF(7.0, 4.0, 1.0), 0.9182345837552784,   atol:1e-13))
        @Assert(approxEqual(gammaCDF(9.0, 4.0, 1.0), 0.9787735136970911,   atol:1e-13))
    }

    @TestCase
    func testGammaPPF(): Unit {
        @Assert(approxEqual(gammaPPF(0.1, 4.0, 1.0), 1.7447695628249114,   atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.3, 4.0, 1.0), 2.7637110426126483,   atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.5, 4.0, 1.0), 3.672060748850897,    atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.7, 4.0, 1.0), 4.762229096535917,    atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.9, 4.0, 1.0), 6.680783068255865,    atol:1e-13))
    }

    @TestCase
    func testMultiGammaLog(): Unit {
        @Assert(approxEqual(multiGammaLog(23.5, 10), 457.1766747829046,    atol:1e-6))
        @Assert(approxEqual(multiGammaLog(10.0, 10), 107.44809807262865,   atol:1e-6))
        @Assert(approxEqual(multiGammaLog(5.0,  10), 35.81035866069934,    atol:1e-6))
    }
}
