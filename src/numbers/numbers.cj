interface Integer {
  static func zero(): Integer
  func add(right: Integer): Integer
}

extend Int32 <: Integer {
  static func zero(): Int32 {
    return Int32(0)
  }

  func add(right: Int32): Int32 {
    return this + right
  }
}

extend Int64 <: Integer {
  static func zero(): Int64 {
    return Int64(0)
  }

  func add(right: Int64): Int64 {
    return this + right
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
  let s1 = sum(a1)
  let s2 = sum(a2)
  // print("${s1} ${s2}\n")
}