package scientific.special

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.approxEqual

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func rjbesl(x: Float64, alpha: Float64, nb: IntNative, b: CPointer<Float64>,
                    ncalc: CPointer<IntNative>): Unit

/*
 * BesselJ function.
 */
public func besselJ(x: Float64, n: Int64): Float64 {
    var p1 = unsafe { malloc(4) }
    var ncalc = unsafe { CPointer<IntNative>(p1) }

    var p2 = unsafe { malloc(UIntNative(8*(n+1))) }
    var pb = unsafe { CPointer<Float64>(p2) }

    unsafe { rjbesl(x, 0.0, IntNative(n)+1, pb, ncalc) }
    let ncalcVal = unsafe { ncalc.read() }
    if (ncalcVal < 0) {
        throw IllegalArgumentException("besselJ: argument out of range")
    }
    if (ncalcVal < IntNative(n)) {
        throw IllegalArgumentException("besselJ: insufficient accuracy of result")
    }

    let pb_last = unsafe { pb + n }
    let b = unsafe { pb_last.read() }
    return b
}


@Test
public class TestSpecial {
    @TestCase
    func testBesselJ(): Unit {
        /* n = 0 */
        @Assert(approxEqual(besselJ(0.0, 0), 1.000000, atol:1e-6))
        @Assert(approxEqual(besselJ(1.0, 0), 0.765198, atol:1e-6))
        @Assert(approxEqual(besselJ(2.0, 0), 0.223891, atol:1e-6))
        @Assert(approxEqual(besselJ(3.0, 0), -0.260052, atol:1e-6))

        /* n = 1 */
        @Assert(approxEqual(besselJ(0.0, 1), 0.000000, atol:1e-6))
        @Assert(approxEqual(besselJ(1.0, 1), 0.440051, atol:1e-6))
        @Assert(approxEqual(besselJ(2.0, 1), 0.576725, atol:1e-6))
        @Assert(approxEqual(besselJ(3.0, 1), 0.339059, atol:1e-6))

        /* n = 2 */
        @Assert(approxEqual(besselJ(0.0, 2), 0.000000, atol:1e-6))
        @Assert(approxEqual(besselJ(1.0, 2), 0.114903, atol:1e-6))
        @Assert(approxEqual(besselJ(2.0, 2), 0.352834, atol:1e-6))
        @Assert(approxEqual(besselJ(3.0, 2), 0.486091, atol:1e-6))

        /* n = 3 */
        @Assert(approxEqual(besselJ(0.0, 3), 0.000000, atol:1e-6))
        @Assert(approxEqual(besselJ(1.0, 3), 0.019563, atol:1e-6))
        @Assert(approxEqual(besselJ(2.0, 3), 0.128943, atol:1e-6))
        @Assert(approxEqual(besselJ(3.0, 3), 0.309063, atol:1e-6))
    }
}
