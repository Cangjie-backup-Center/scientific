interface Integer {
  static func zero(): Integer
  func toInt32(): Int32
  func toInt64(): Int64
  func add(right: Integer): Integer
}

extend Int32 <: Integer {
  static func zero(): Int32 {
    return Int32(0)
  }

  func toInt32(): Int32 {
    return this
  }

  func toInt64(): Int64 {
    return Int64(this)
  }

  func add(right: Integer): Int32 {
    return this + right.toInt32()
  }
}

extend Int64 <: Integer {
  static func zero(): Int64 {
    return Int64(0)
  }

  func toInt32(): Int32 {
    return Int32(this)
  }

  func toInt64(): Int64 {
    return this
  }

  func add(right: Integer): Int64 {
    return this + right.toInt64()
  }
}

func sum<T>(a: Array<T>) where T <: Integer {
  var res = T.zero()
  for (val in a) {
    res = res.add(val)
  }
  return res
}

func main() {
  let a1 = Array<Int32>([1, 2, 3, 4])
  let a2 = Array<Int64>([1, 2, 3, 4])
  // let s1 = sum(a1)
  // let s2 = sum(a2)
  // print("${s1} ${s2}\n")
}