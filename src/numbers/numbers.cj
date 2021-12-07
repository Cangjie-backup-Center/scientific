package numbers

from std import math.abs as mabs

external interface Number<T> {
  static func fromInt(n:Int64): T
}

external interface Integer<T> <: Number<T> {
  operator func +(right: T): T
  operator func *(right: T): T
}

extend Int8 <: Integer<Int8> {
  static func fromInt(n:Int64): Int8 {
    return Int8(n)
  }
}

extend Int16 <: Integer<Int16> {
  static func fromInt(n:Int64): Int16 {
    return Int16(n)
  }
}

extend Int32 <: Integer<Int32> {
  static func fromInt(n:Int64): Int32 {
    return Int32(n)
  }
}

extend Int64 <: Integer<Int64> {
  static func fromInt(n:Int64): Int64 {
    return n
  }
}

external interface Float<T> <: Number<T> {
  static func fromInt(n:Int64): T
  static func fromFloat(n:Float64): T
  static func abs(n:T): T
  operator func +(right: T): T
  operator func -(right: T): T
  operator func *(right: T): T
  operator func /(right: T): T
  operator func <(right: T): Bool
}

extend Float16 <: Float<Float16> {
  static func fromInt(n:Int64): Float16 {
    return Float16(n)
  }

  static func fromFloat(n:Float64): Float16 {
    return Float16(n)
  }

  static func abs(n:Float16): Float16 {
    return mabs(n)
  }
}

extend Float32 <: Float<Float32> {
  static func fromInt(n:Int64): Float32 {
    return Float32(n)
  }

  static func fromFloat(n:Float64): Float32 {
    return Float32(n)
  }

  static func abs(n:Float32): Float32 {
    return mabs(n)
  }
}

extend Float64 <: Float<Float64> {
  static func fromInt(n:Int64): Float64 {
    return Float64(n)
  }

  static func fromFloat(n:Float64): Float64 {
    return n
  }

  static func abs(n:Float64): Float64 {
    return mabs(n)
  }
}

func sum<T>(a: Array<T>) where T <: Integer<T> {
  var res = T.fromInt(0)
  for (val in a) {
    res = res + val
  }
  return res
}

func sum<T>(a: Array<T>) where T <: Float<T> {
  var res = T.fromFloat(0.0)
  for (val in a) {
    res = res + val
  }
  return res
}

func product<T>(a: Array<T>) where T <: Integer<T> {
  var res = T.fromInt(1)
  for (val in a) {
    res = res * val
  }
  return res
}

func product<T>(a: Array<T>) where T <: Float<T> {
  var res = T.fromFloat(1.0)
  for (val in a) {
    res = res * val
  }
  return res
}

external func testNumbers() {
  let a1 = Array<Int32>([1, 2, 3, 4])
  let a2 = Array<Int64>([1, 2, 3, 4])
  let a3 = Array<Float32>([1.0, 2.0, 3.0, 4.0])
  let a4 = Array<Float64>([1.0, 2.0, 3.0, 4.0])
  let s1 = sum(a1)
  let s2 = sum(a2)
  let s3 = sum(a3)
  let s4 = sum(a4)
  let p1 = product(a1)
  let p2 = product(a2)
  let p3 = product(a3)
  let p4 = product(a4)
  print("${s1} ${s2}\n")
  print("${s3} ${s4}\n")
  print("${p1} ${p2}\n")
  print("${p3} ${p4}\n")
}
