package linear

from std import math.*

import numbers.Float
import utils.assertApproxEqual
import utils.AssertionException

foreign func free(ptr: Int64): Unit

external class Tensor<T> where T <: Float<T> {
  var ptr: Int64 = 0
  var dims: List<Int64>

  init(size: Int64) {
    this.dims = List<Int64>([size])
    var a = unsafe { malloc(UIntNative(T.getSize() * size)) }
    this.ptr = a.getAddress()
  }

  init(row: Int64, col: Int64) {
    this.dims = List<Int64>([row, col])
    var a = unsafe { malloc(UIntNative(T.getSize() * row * col)) }
    this.ptr = a.getAddress()
  }

  init(dims: List<Int64>) {
    this.dims = dims
    var size = T.getSize()
    for (i in this.dims) {
      size = size * i
    }
    var a = unsafe { malloc(UIntNative(size)) }
    this.ptr = a.getAddress()
  }

  /*
   * Obtain the size of the tensor (in number of elements).
   */
  func getSize() {
    var res = 1
    for (i in this.dims) {
      res = res * i
    }
    return res
  }

  /*
   * Obtain the dimensions of the tensor
   */
  func getDims() {
    return this.dims
  }

  /*
   * Return a string representing type of elements.
   */
  func getType() {
    return T.getType()
  }

  static func fromList(a: List<T>): Tensor<T> {
    var res = Tensor<T>(a.size())
    for (i in 0..a.size()) {
      res[i] = a[i]
    }
    return res
  }

  static func fromMatrix(a: List<List<T>>): Tensor<T> {
    var row = a.size()
    if (row == 0) {
      throw IllegalArgumentException("fromMatrix: empty matrix.")
    }
    var col = a[0].size()
    for (i in 1..row) {
      if (a[i].size() != col) {
        throw IllegalArgumentException(
	  "fromMatrix: column size mismatch, ${col} vs ${a[i].size()}.")
      }
    }
    var res = Tensor<T>(row, col)
    for (i in 0..row) {
      for (j in 0..col) {
        res[(i,j)] = a[i][j]
      }
    }
    return res
  }

  operator func ==(other: Tensor<T>): Bool {
    if (this.dims != other.dims) {
      return false
    }
    var size = this.getSize()
    for (i in 0..size) {
      if (this[i] != other[i]) {
        return false
      }
    }
    return true
  }

  /*
   * Access i'th element of the tensor.
   */
  operator func [](index: Int64): T {
    return T.readFromPtr(this.ptr, index)
  }

  /*
   * Access i,j'th element of a matrix.
   */
  operator func [](index: Int64*Int64): T {
    if (this.dims.size() != 2) {
      throw IllegalArgumentException()
    }
    return T.readFromPtr(this.ptr, index[0] * this.dims[0] + index[1])
  }

  /*
   * Access element of tensor by list of indices.
   */
  operator func [](index: List<Int64>): T {
    if (this.dims.size() != index.size()) {
      throw IllegalArgumentException()
    }
    var idx = index[0]
    for (j in 1..index.size()) {
      idx = idx * this.dims[j-1] + index[j]
    }
    return T.readFromPtr(this.ptr, idx)
  }

  /*
   * Write i'th element of the tensor.
   */
  operator func [](index: Int64, value: T): Unit {
    T.writeToPtr(this.ptr, value, index)
  }

  /*
   * Write i,j'th element of a matrix.
   */
  operator func [](index: Int64*Int64, value: T): Unit {
    if (this.dims.size() != 2) {
      throw IllegalArgumentException()
    }
    T.writeToPtr(this.ptr, value, index[0] * this.dims[0] + index[1])
  }

  /*
   * Write to element of tensor by list of indices.
   */
  operator func [](index: List<Int64>, value: T): Unit {
    if (this.dims.size() != index.size()) {
      throw IllegalArgumentException()
    }
    var idx:Int64 = index[0]
    for (j in 1..index.size()) {
      idx = idx * this.dims[j-1] + index[j]
    }
    T.writeToPtr(this.ptr, value, idx)
  }

  ~init() {
    unsafe { free(this.ptr) }
  }

  func apply(f: (T) -> T): Tensor<T> {
    var res = Tensor<T>(this.dims)
    var size = this.getSize()
    print("size = ${size}\n")
    for (i in 0..size) {
      res[i] = f(this[i])
    }
    return res
  }
}

external func assertApproxEqual<T>(a:Tensor<T>, b:Tensor<T>): Unit
	 where T <: Float<T> {
  if (a.dims != b.dims) {
    throw AssertionException("assertApproxEqual: tensor dimension is not same.")
  }
  var size = a.getSize()
  for (i in 0..size) {
    assertApproxEqual(a[i], b[i])
  }
}

external func assertApproxEqual<T>(a:Tensor<T>, b:Tensor<T>, atol:T): Unit
	 where T <: Float<T> {
  if (a.dims != b.dims) {
    throw AssertionException("assertApproxEqual: tensor dimension is not same.")
  }
  var size = a.getSize()
  for (i in 0..size) {
    assertApproxEqual(a[i], b[i], atol)
  }
}

func linspace<T>(start: T, stop: T, num: Int64) where T <: Float<T> {
  var res = Tensor<T>(num)
  var diff = (stop - start) / T.fromInt(num - 1)
  for (i in 0..num) {
    res[i] = start + diff * T.fromInt(i)
  }
  return res
}

external func testTensor() {
  var a1 = Tensor<Float32>(10)
  var a2 = Tensor<Float64>(5, 5)
  var a3 = Tensor<Float32>([2, 2, 2])
  print("${a1.getType()} ${a1.getDims()} ${a1.getSize()}\n")
  print("${a2.getType()} ${a2.getDims()} ${a2.getSize()}\n")
  print("${a3.getType()} ${a3.getDims()} ${a3.getSize()}\n")
  for (i in 0..10) {
    a1[i] = Float32(i)
  }
  for (i in 0..10) {
    print("${a1[i]} ")
  }
  print("\n\n")
  
  for (i in 0..5) {
    for (j in 0..5) {
      a2[(i,j)] = Float64(i * 10 + j)
    }
  }
  for (i in 0..5) {
    for (j in 0..5) {
      print("${a2[(i,j)]} ")
    }
    print("\n")
  }
  print("\n")

  for (i in 0..2) {
    for (j in 0..2) {
      for (k in 0..2) {
        a3[[i,j,k]] = Float32(i * 100 + j * 10 + k)
      }
    }
  }
  for (i in 0..2) {
    for (j in 0..2) {
      for (k in 0..2) {
        print("${a3[[i,j,k]]} ")
      }
      print("\n")
    }
    print("\n")
  }

  var ls1 = linspace(Float64(0.0), 1.0, 11)
  for (i in 0..11) {
    print("${ls1[i]} ")
  }
  print("\n")

  var ls2 = ls1.apply(sin)
  for (i in 0..11) {
    print("${ls2[i]} ")
  }
  print("\n")

  var ls3 = ls1.apply({a: Float64 => 2.0 * a})
  for (i in 0..11) {
    print("${ls3[i]} ")
  }
  print("\n")
  assertApproxEqual(ls3, Tensor.fromList(
    [0.0, 2.0, 4.0, 6.0, 8.0, 10.0, 12.0, 14.0, 16.0, 18.0, 20.0]
  ))
}