package numbers

from std import math.abs as mabs
from std import math.sqrt as msqrt
from std import math.log as mlog
from std import math.log2 as mlog2
from std import math.log10 as mlog10
from std import math.exp as mexp
import utils.AssertionException
import utils.assertEqual

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(ptr: CPointer<Unit>): Unit

public interface Number<T> {
    static func fromInt(n: Int64): T
    static func getSize(): UInt64
    static func getType(): String
    operator func +(right: T): T
    operator func -(right: T): T
    operator func *(right: T): T
    operator func ==(right: T): Bool
    operator func !=(right: T): Bool
}

public interface Real<T> <: Number<T> {
    operator func <(right: T): Bool
    operator func <=(right: T): Bool
    operator func >(right: T): Bool
    operator func >=(right: T): Bool
    static func abs(n: T): T
    func toFloat64(): Float64
}

public func abs<T>(a: T): T where T <: Real<T> {
    return T.abs(a)
}

public interface Integer<T> <: Real<T> {
}

public interface UnsignedInteger<T> <: Integer<T> {
}

public interface SignedInteger<T> <: Integer<T> {
}

extend Int8 <: SignedInteger<Int8> {
    public static func fromInt(n: Int64): Int8 {
        return Int8(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 1
    }

    public static func getType(): String {
        return "Int8"
    }

    public static func abs(n: Int8): Int8 {
        return mabs(n)
    }
}

extend Int16 <: SignedInteger<Int16> {
    public static func fromInt(n:Int64): Int16 {
        return Int16(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 2
    }

    public static func getType(): String {
        return "Int16"
    }

    public static func abs(n: Int16): Int16 {
        return mabs(n)
    }
}

extend Int32 <: SignedInteger<Int32> {
    public static func fromInt(n:Int64): Int32 {
        return Int32(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 4
    }

    public static func getType(): String {
        return "Int32"
    }

    public static func abs(n: Int32): Int32 {
        return mabs(n)
    }
}

extend Int64 <: SignedInteger<Int64> {
    public static func fromInt(n:Int64): Int64 {
        return n
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 8
    }

    public static func getType(): String {
        return "Int64"
    }

    public static func abs(n: Int64): Int64 {
        return mabs(n)
    }
}

extend UInt8 <: UnsignedInteger<UInt8> {
    public static func fromInt(n: Int64): UInt8 {
        return UInt8(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 1
    }

    public static func getType(): String {
        return "UInt8"
    }

    public static func abs(n: UInt8): UInt8 {
        return n
    }
}

extend UInt16 <: UnsignedInteger<UInt16> {
    public static func fromInt(n:Int64): UInt16 {
        return UInt16(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 2
    }

    public static func getType(): String {
        return "UInt16"
    }

    public static func abs(n: UInt16): UInt16 {
        return n
    }
}

extend UInt32 <: UnsignedInteger<UInt32> {
    public static func fromInt(n:Int64): UInt32 {
        return UInt32(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 4
    }

    public static func getType(): String {
        return "UInt32"
    }

    public static func abs(n: UInt32): UInt32 {
        return n
    }
}

extend UInt64 <: SignedInteger<UInt64> {
    public static func fromInt(n:Int64): UInt64 {
        return UInt64(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func getSize(): UInt64 {
        return 8
    }

    public static func getType(): String {
        return "UInt64"
    }

    public static func abs(n: UInt64): UInt64 {
        return n
    }
}

public interface Float<T> <: Real<T> {
    static func fromFloat(a: Float64): T
    static func sqrt(n: T): T
    static func power(base: T, exponent: T): T
    static func log(a: T): T
    static func log2(a: T): T
    static func log10(a: T): T
    static func exp(a: T): T
    static func eps(): T
    operator func /(right: T): T
}

public func sqrt<T>(a: T): T where T <: Float<T> {
    return T.sqrt(a)
}

public func power<T>(base: T, exponent: T): T where T <: Float<T> {
    return T.power(base, exponent)
}

public func log<T>(a: T): T where T <: Float<T> {
    return T.log(a)
}

public func log2<T>(a: T): T where T <: Float<T> {
    return T.log2(a)
}

public func log10<T>(a: T): T where T <: Float<T> {
    return T.log10(a)
}

public func exp<T>(a: T): T where T <: Float<T> {
    return T.exp(a)
}

extend Float16 <: Float<Float16> {
    public static func fromInt(n: Int64): Float16 {
        return Float16(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func fromFloat(a: Float64): Float16 {
        return Float16(a)
    }

    public static func abs(a: Float16): Float16 {
        return mabs(a)
    }

    public static func sqrt(a: Float16): Float16 {
        return msqrt(a)
    }

    public static func power(base: Float16, exponent: Float16): Float16 {
        return pow(base, exponent)
    }

    public static func log(a: Float16): Float16 {
        return mlog(a)
    }

    public static func log2(a: Float16): Float16 {
        return mlog2(a)
    }
    
    public static func log10(a: Float16): Float16 {
        return mlog10(a)
    }

    public static func exp(a: Float16): Float16 {
        return mexp(a)
    }

    public static func eps(): Float16 {
        return Float16(0.000977)
    }

    public static func getSize(): UInt64 {
        return 2
    }

    public static func getType(): String {
        return "Float16"
    }
}

extend Float32 <: Float<Float32> {
    public static func fromInt(n: Int64): Float32 {
        return Float32(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func fromFloat(a: Float64): Float32 {
        return Float32(a)
    }

    public static func abs(a: Float32): Float32 {
        return mabs(a)
    }

    public static func sqrt(a: Float32): Float32 {
        return msqrt(a)
    }

    public static func power(base: Float32, exponent: Float32): Float32 {
        return pow(base, exponent)
    }

    public static func log(a: Float32): Float32 {
        return mlog(a)
    }

    public static func log2(a: Float32): Float32 {
        return mlog2(a)
    }

    public static func log10(a: Float32): Float32 {
        return mlog10(a)
    }

    public static func exp(a: Float32): Float32 {
        return mexp(a)
    }

    public static func eps(): Float32 {
        return Float32(1.1920929e-07)
    }

    public static func getSize(): UInt64 {
        return 4
    }

    public static func getType(): String {
        return "Float32"
    }
}

extend Float64 <: Float<Float64> {
    public static func fromInt(n: Int64): Float64 {
        return Float64(n)
    }

    public func toFloat64(): Float64 {
        return Float64(this)
    }

    public static func fromFloat(a: Float64): Float64 {
        return a
    }

    public static func abs(a: Float64): Float64 {
        return mabs(a)
    }

    public static func sqrt(a: Float64): Float64 {
        return msqrt(a)
    }

    public static func power(base: Float64, exponent: Float64): Float64 {
        return pow(base, exponent)
    }

    public static func log(a: Float64): Float64 {
        return mlog(a)
    }

    public static func log2(a: Float64): Float64 {
        return mlog2(a)
    }

    public static func log10(a: Float64): Float64 {
        return mlog10(a)
    }

    public static func exp(a: Float64): Float64 {
        return mexp(a)
    }

    public static func eps(): Float64 {
        return Float64(2.220446049250313e-16)
    }

    public static func getSize(): UInt64 {
        return 8
    }

    public static func getType(): String {
        return "Float64"
    }
}

public func assertApproxEqual<T>(a:T, b:T, atol!:Float64 = 1e-7): Unit where T <: Float<T> {
    if (abs(a - b).toFloat64() < atol) {
        return ()
    } else {
        print("a = ${a.toFloat64()}, b = ${b.toFloat64()}\n")
        throw AssertionException()
    }
}

public func approxEqual<T>(a: T, b: T, atol!:Float64 = 1e-7): Bool where T <: Float<T> {
    return abs(a - b).toFloat64() < atol
}

/* Test function */
public func sqrtsum<T>(a: Array<T>): T where T <: Float<T> {
    var res = T.fromInt(0)
    for (val in a) {
        res = res + power(val, T.fromFloat(0.5))
    }
    return res
}

public func testNumbers() {
  print("  + testNumbers\n")

  let a1 = Array<Int32>([1, 2, 3, 4])
  let a2 = Array<Int64>([1, 2, 3, 4])
  let a3 = Array<Float32>([1.0, 2.0, 3.0, 4.0])
  let a4 = Array<Float64>([1.0, 2.0, 3.0, 4.0])
  assertApproxEqual(sqrtsum(a3), Float32(6.14626), atol:1e-5)
  assertApproxEqual(sqrtsum(a4), Float64(6.14626), atol:1e-5)
}
