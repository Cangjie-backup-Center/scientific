package numbers

from std import math.abs as mabs
from std import math.sqrt as msqrt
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

extend Int8 <: Integer<Int8> {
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

extend Int16 <: Integer<Int16> {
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

extend Int32 <: Integer<Int32> {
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

extend Int64 <: Integer<Int64> {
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

public interface Float<T> <: Real<T> {
  static func fromFloat(n: Float64): T
  static func sqrt(n: T): T
  static func power(base: T, exponent: T): T
  operator func /(right: T): T
}

public func sqrt<T>(a: T): T where T <: Float<T> {
    return T.sqrt(a)
}

public func power<T>(base: T, exponent: T): T where T <: Float<T> {
    return T.power(base, exponent)
}

extend Float16 <: Float<Float16> {
  public static func fromInt(n:Int64): Float16 {
    return Float16(n)
  }

  public func toFloat64(): Float64 {
    return Float64(this)
  }

  public static func fromFloat(n:Float64): Float16 {
    return Float16(n)
  }

  public static func abs(n:Float16): Float16 {
    return mabs(n)
  }

  public static func sqrt(n:Float16): Float16 {
    return msqrt(n)
  }

  public static func power(base: Float16, exponent: Float16): Float16 {
    return pow(base, exponent)
  }

  public static func getSize(): UInt64 {
    return 2
  }

  public static func getType(): String {
    return "Float16"
  }
}

extend Float32 <: Float<Float32> {
  public static func fromInt(n:Int64): Float32 {
    return Float32(n)
  }

  public func toFloat64(): Float64 {
    return Float64(this)
  }

  public static func fromFloat(n:Float64): Float32 {
    return Float32(n)
  }

  public static func abs(n:Float32): Float32 {
    return mabs(n)
  }

  public static func sqrt(n:Float32): Float32 {
    return msqrt(n)
  }

  public static func power(base: Float32, exponent: Float32): Float32 {
    return pow(base, exponent)
  }

  public static func getSize(): UInt64 {
    return 4
  }

  public static func getType(): String {
    return "Float32"
  }
}

extend Float64 <: Float<Float64> {
  public static func fromInt(n:Int64): Float64 {
    return Float64(n)
  }

  public func toFloat64(): Float64 {
    return Float64(this)
  }

  public static func fromFloat(n:Float64): Float64 {
    return n
  }

  public static func abs(n:Float64): Float64 {
    return mabs(n)
  }

  public static func sqrt(n:Float64): Float64 {
    return msqrt(n)
  }

  public static func power(base: Float64, exponent: Float64): Float64 {
    return pow(base, exponent)
  }

  public static func getSize(): UInt64 {
    return 8
  }

  public static func getType(): String {
    return "Float64"
  }
}

public func assertApproxEqual<T>(a:T, b:T, atol!:T = T.fromFloat(1e-7)): Unit where T <: Float<T> {
    if (abs(a - b) < atol) {
      return ()
    } else {
      throw AssertionException()
    }
}

public func approxEqual<T>(a: T, b: T, atol!:T = T.fromFloat(1e-7)): Bool where T <: Float<T> {
    return abs(a - b) < atol
}

/* Test function */
public func sqrtsum<T>(a: Array<T>): T where T <: Float<T> {
    var res = T.fromFloat(0.0)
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
  assertApproxEqual(sqrtsum(a3), Float32(6.14626), atol:Float32(1e-5))
  assertApproxEqual(sqrtsum(a4), Float64(6.14626), atol:1e-5)
}
