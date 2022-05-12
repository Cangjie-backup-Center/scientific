package numbers

from std import math.abs as mabs
from std import math.sqrt as msqrt
import utils.AssertionException
import utils.assertEqual

foreign func readInt8(ptr: Int64): Int8
foreign func readInt16(ptr: Int64): Int16
foreign func readInt32(ptr: Int64): Int32
foreign func readInt64(ptr: Int64): Int64
foreign func readFloat32(ptr: Int64): Float32
foreign func readFloat64(ptr: Int64): Float64

foreign func writeInt8(ptr: Int64, data: Int8): Unit
foreign func writeInt16(ptr: Int64, data: Int16): Unit
foreign func writeInt32(ptr: Int64, data: Int32): Unit
foreign func writeInt64(ptr: Int64, data: Int64): Unit
foreign func writeFloat32(ptr: Int64, data: Float32): Unit
foreign func writeFloat64(ptr: Int64, data: Float64): Unit

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(ptr: Int64): Unit

public interface Number<T> {
  static func fromInt(n: Int64): T
  func toFloat64(): Float64
  static func getSize(): UInt64
  static func getType(): String
  static func readFromPtr(ptr: Int64): T
  static func readFromPtr(ptr: Int64, offset: Int64): T
  static func writeToPtr(ptr: Int64, data: T): Unit
  static func writeToPtr(ptr: Int64, data: T, offset: Int64): Unit
}

public interface Integer<T> <: Number<T> {
  static func abs(n: T): T
  operator func +(right: T): T
  operator func -(right: T): T
  operator func *(right: T): T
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

  public static func readFromPtr(ptr: Int64): Int8 {
    return unsafe { readInt8(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Int8 {
    return unsafe { readInt8(ptr + offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Int8): Unit {
    return unsafe { writeInt8(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Int8, offset: Int64): Unit {
    return unsafe { writeInt8(ptr + offset, data) }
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

  public static func readFromPtr(ptr: Int64): Int16 {
    return unsafe { readInt16(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Int16 {
    return unsafe { readInt16(ptr + 2 * offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Int16): Unit {
    return unsafe { writeInt16(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Int16, offset: Int64): Unit {
    return unsafe { writeInt16(ptr + 2 * offset, data) }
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

  public static func readFromPtr(ptr: Int64): Int32 {
    return unsafe { readInt32(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Int32 {
    return unsafe { readInt32(ptr + 4 * offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Int32): Unit {
    return unsafe { writeInt32(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Int32, offset: Int64): Unit {
    return unsafe { writeInt32(ptr + 4 * offset, data) }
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

  public static func readFromPtr(ptr: Int64): Int64 {
    return unsafe { readInt64(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Int64 {
    return unsafe { readInt64(ptr + 8 * offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Int64): Unit {
    return unsafe { writeInt64(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Int64, offset: Int64): Unit {
    return unsafe { writeInt64(ptr + 8 * offset, data) }
  }

  public static func abs(n: Int64): Int64 {
    return mabs(n)
  }
}

public interface Float<T> <: Number<T> {
  static func fromFloat(n: Float64): T
  static func abs(n: T): T
  static func sqrt(n: T): T
  static func power(base: T, exponent: T): T
  operator func +(right: T): T
  operator func -(right: T): T
  operator func *(right: T): T
  operator func /(right: T): T
  operator func <(right: T): Bool
  operator func <=(right: T): Bool
  operator func >(right: T): Bool
  operator func >=(right: T): Bool
  operator func ==(right: T): Bool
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

  public static func readFromPtr(ptr: Int64): Float16 {
    throw IllegalArgumentException()
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Float16 {
    throw IllegalArgumentException()
  }

  public static func writeToPtr(ptr: Int64, data: Float16): Unit {
    throw IllegalArgumentException()
  }

  public static func writeToPtr(ptr: Int64, data: Float16, offset: Int64): Unit {
    throw IllegalArgumentException()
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

  public static func readFromPtr(ptr: Int64): Float32 {
    return unsafe { readFloat32(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Float32 {
    return unsafe { readFloat32(ptr + 4 * offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Float32): Unit {
    return unsafe { writeFloat32(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Float32, offset: Int64): Unit {
    return unsafe { writeFloat32(ptr + 4 * offset, data) }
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

  public static func readFromPtr(ptr: Int64): Float64 {
    return unsafe { readFloat64(ptr) }
  }

  public static func readFromPtr(ptr: Int64, offset: Int64): Float64 {
    return unsafe { readFloat64(ptr + 8 * offset) }
  }

  public static func writeToPtr(ptr: Int64, data: Float64): Unit {
    return unsafe { writeFloat64(ptr, data) }
  }

  public static func writeToPtr(ptr: Int64, data: Float64, offset: Int64): Unit {
    return unsafe { writeFloat64(ptr + 8 * offset, data) }
  }
}

public func assertApproxEqual<T>(a:T, b:T, atol!:T = T.fromFloat(1e-7)): Unit where T <: Float<T> {
  if (T.abs(a - b) < atol) {
    return ()
  } else {
    throw AssertionException()
  }
}

/*
 * Testing functions.
 * The tensor library will provide better versions of sum and product.
 */
public func sum<T>(a: Array<T>): T where T <: Integer<T> {
  var res = T.fromInt(0)
  for (val in a) {
    res = res + val
  }
  return res
}

public func sum<T>(a: Array<T>): T where T <: Float<T> {
  var res = T.fromFloat(0.0)
  for (val in a) {
    res = res + val
  }
  return res
}

public func product<T>(a: Array<T>): T where T <: Integer<T> {
  var res = T.fromInt(1)
  for (val in a) {
    res = res * val
  }
  return res
}

public func product<T>(a: Array<T>): T where T <: Float<T> {
  var res = T.fromFloat(1.0)
  for (val in a) {
    res = res * val
  }
  return res
}

public func sqrtsum<T>(a: Array<T>): T where T <: Float<T> {
  var res = T.fromFloat(0.0)
  for (val in a) {
    res = res + T.power(val, T.fromFloat(0.5))
  }
  return res
}

public func testNumbers() {
  print("  + testNumbers\n")

  let a1 = Array<Int32>([1, 2, 3, 4])
  let a2 = Array<Int64>([1, 2, 3, 4])
  let a3 = Array<Float32>([1.0, 2.0, 3.0, 4.0])
  let a4 = Array<Float64>([1.0, 2.0, 3.0, 4.0])
  assertEqual(sum(a1), Int32(10))
  assertEqual(sum(a2), Int64(10))
  assertApproxEqual(sum(a3), Float32(10.0))
  assertApproxEqual(sum(a4), Float64(10.0))
  assertEqual(product(a1), Int32(24))
  assertEqual(product(a2), Int64(24))
  assertApproxEqual(product(a3), Float32(24.0))
  assertApproxEqual(product(a4), Float64(24.0))
  assertApproxEqual(sqrtsum(a3), Float32(6.14626), atol:Float32(1e-5))
  assertApproxEqual(sqrtsum(a4), Float64(6.14626), atol:1e-5)

  var c1 = unsafe { malloc(1) }
  var ptr1 = c1.getAddress()
  Int8.writeToPtr(ptr1, Int8(30))
  var d1:Int8 = Int8.readFromPtr(ptr1)
  assertEqual(d1, Int8(30))
  unsafe { free(ptr1) }

  var c2 = unsafe { malloc(2) }
  var ptr2 = c2.getAddress()
  Int16.writeToPtr(ptr2, Int16(3000))
  var d2:Int16 = Int16.readFromPtr(ptr2)
  assertEqual(d2, Int16(3000))
  unsafe { free(ptr2) }

  var c3 = unsafe { malloc(4) }
  var ptr3 = c3.getAddress()
  Int32.writeToPtr(ptr3, Int32(3000000))
  var d3:Int32 = Int32.readFromPtr(ptr3)
  assertEqual(d3, Int32(3000000))
  unsafe { free(ptr3) }

  var c4 = unsafe { malloc(8) }
  var ptr4 = c4.getAddress()
  Int64.writeToPtr(ptr4, Int64(300000000000))
  var d4:Int64 = Int64.readFromPtr(ptr4)
  assertEqual(d4, Int64(300000000000))
  unsafe { free(ptr4) }

  var c5 = unsafe { malloc(4) }
  var ptr5 = c5.getAddress()
  Float32.writeToPtr(ptr5, Float32(1.2345))
  var d5:Float32 = Float32.readFromPtr(ptr5)
  assertEqual(d5, Float32(1.2345))
  unsafe { free(ptr5) }

  var c6 = unsafe { malloc(8) }
  var ptr6 = c6.getAddress()
  Float64.writeToPtr(ptr6, Float64(1.23456789))
  var d6:Float64 = Float64.readFromPtr(ptr6)
  assertEqual(d6, Float64(1.23456789))
  unsafe { free(ptr6) }
}
