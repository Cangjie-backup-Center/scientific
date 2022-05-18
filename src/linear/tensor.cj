package linear

from std import math.*
from std import time.*

import numbers.Number
import numbers.Integer
import numbers.Float
import stats.random.Random
import stats.normal.normalSampleFloat64
import stats.normal.truncNormalSampleFloat64
import utils.assertEqual
import numbers.assertApproxEqual
import utils.AssertionException

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(ptr: Int64): Unit

public class Tensor<T> where T <: Number<T> {
  public var ptr: Int64 = 0
  public var dims: Array<Int64>

  public init(size: Int64) {
    if (size <= 0) {
      throw IllegalArgumentException("init: size must be positive.")
    }
    this.dims = Array<Int64>([size])
    var a = unsafe { malloc(UIntNative(T.getSize() * UInt64(size))) }
    this.ptr = a.getAddress()
  }

  public init(size: Int64, f: (Int64) -> T) {
    if (size <= 0) {
      throw IllegalArgumentException("init: size must be positive.")
    }
    this.dims = Array<Int64>([size])
    var a = unsafe { malloc(UIntNative(T.getSize() * UInt64(size))) }
    this.ptr = a.getAddress()
    for (i in 0..size) {
      this.set(i, f(i))
    }
  }

  public init(rows: Int64, cols: Int64) {
    if (rows <= 0 || cols <= 0) {
      throw IllegalArgumentException("init: rows and cols must be positive.")
    }
    this.dims = Array<Int64>([rows, cols])
    var a = unsafe { malloc(UIntNative(T.getSize() * UInt64(rows) * UInt64(cols))) }
    this.ptr = a.getAddress()
  }

  public init(dims: Array<Int64>) {
    this.dims = dims
    var size = T.getSize()
    for (i in this.dims) {
      if (i <= 0) {
        throw IllegalArgumentException("init: each dimension must be positive.")
      }
      size = size * UInt64(i)
    }
    var a = unsafe { malloc(UIntNative(size)) }
    this.ptr = a.getAddress()
  }

  /*
   * Returns whether the tensor has dimension 1.
   */
  public func isVector(): Bool {
    return this.dims.size() == 1
  }

  /*
   * Returns whether the tensor has dimension 2.
   */
  public func isMatrix(): Bool {
    return this.dims.size() == 2
  }

  /*
   * Obtain the size of the tensor (in number of elements).
   */
  public func getSize(): Int64 {
    var res = 1
    for (i in this.dims) {
      res = res * i
    }
    return res
  }

  /*
   * Obtain the dimensions of the tensor
   */
  public func getDims(): Array<Int64> {
    return this.dims
  }

  /*
   * Obtain number of rows in a matrix.
   */
  public func getRows(): Int64 {
    return this.dims[0]
  }

  /*
   * Obtain number of columns in a matrix.
   */
  public func getCols(): Int64 {
    return this.dims[1]
  }

  /*
   * Return a string representing type of elements.
   */
  public func getType(): String {
    return T.getType()
  }

  public func copy(): Tensor<T> {
    var res = Tensor<T>(this.dims)
    let size = this.getSize()
    for (i in 0..size) {
      res.set(i, this.get(i))
    }
    return res
  }

  public func toFloat64(): Tensor<Float64> {
    var res = Tensor<Float64>(this.dims)
    let size = this.getSize()
    for (i in 0..size) {
      res.set(i, this.get(i).toFloat64())
    }
    return res
  }

  public static func fromList(a: Array<T>): Tensor<T> {
    var res = Tensor<T>(a.size())
    for (i in 0..a.size()) {
      res[i] = a[i]
    }
    return res
  }

  public static func fromMatrix(a: Array<Array<T>>): Tensor<T> {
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

  public func get(index: Int64): T {
    return T.readFromPtr(this.ptr, index)
  }

  /*
   * Access i'th element of a vector.
   */
  public operator func [](index: Int64): T {
    if (this.dims.size() != 1) {
      throw IllegalArgumentException()
    }
    return T.readFromPtr(this.ptr, index)
  }

  /*
   * Access i,j'th element of a matrix.
   */
  public operator func [](index: Int64*Int64): T {
    if (this.dims.size() != 2) {
      throw IllegalArgumentException()
    }
    return T.readFromPtr(this.ptr, index[0] + index[1] * this.dims[0])
  }

  /*
   * Access element of tensor by list of indices.
   */
  public operator func [](index: Array<Int64>): T {
    if (this.dims.size() != index.size()) {
      throw IllegalArgumentException()
    }
    let d = index.size()
    var idx:Int64 = index[d-1]
    for (j in d-2..=0:-1) {
      idx = idx * this.dims[j] + index[j]
    }
    return T.readFromPtr(this.ptr, idx)
  }

  public func set(index: Int64, value: T): Unit {
    T.writeToPtr(this.ptr, value, index)
  }
  
  /*
   * Write i'th element of the vector.
   */
  public operator func [](index: Int64, value: T): Unit {
    if (this.dims.size() != 1) {
      throw IllegalArgumentException()
    }
    T.writeToPtr(this.ptr, value, index)
  }

  /*
   * Write i,j'th element of a matrix.
   */
  public operator func [](index: Int64*Int64, value: T): Unit {
    if (this.dims.size() != 2) {
      throw IllegalArgumentException()
    }
    T.writeToPtr(this.ptr, value, index[0] + index[1] * this.dims[0])
  }

  /*
   * Write to element of tensor by list of indices.
   */
  public operator func [](index: Array<Int64>, value: T): Unit {
    if (this.dims.size() != index.size()) {
      throw IllegalArgumentException()
    }
    let d = index.size()
    var idx:Int64 = index[d-1]
    for (j in d-2..=0:-1) {
      idx = idx * this.dims[j] + index[j]
    }
    T.writeToPtr(this.ptr, value, idx)
  }

  public operator func [](index: Int64, value: Tensor<T>): Unit {
    if((this.dims.size() != value.dims.size() + 1) || (this.dims[1..] != value.dims)){
      throw IllegalArgumentException()
    }
    let sz = value.getSize()
    let rows = this.dims[0]
    for(j in 0..sz) {
      T.writeToPtr(this.ptr, value.get(j), rows * j + index)
    }
  }

  /*
   * Obtain the i'th subtensor.
   */
  public func subtensor(index: Int64): Tensor<T> {
    if (this.dims.size() == 1) {
      throw IllegalArgumentException("Calling subtensor on a tensor of dimension 1.")
    }
    var res = Tensor<T>(this.dims[1..])
    let size = res.getSize()
    for (i in 0..size) {
      res.set(i, this.get(i * this.dims[0] + index))
    }
    return res
  }

  // ~init() {
  //   unsafe { free(this.ptr) }
  // }

  public func apply(f: (T) -> T): Tensor<T> {
    var res = Tensor<T>(this.dims)
    var size = this.getSize()
    for (i in 0..size) {
      res.set(i, f(this.get(i)))
    }
    return res
  }

  public func transpose(): Tensor<T> {
    if (!this.isMatrix()) {
      throw IllegalArgumentException("transpose: input must be a matrix.")
    }

    let r = this.getRows()
    let c = this.getCols()
    var res = Tensor<T>(c, r)
    for (i in 0..r) {
      for (j in 0..c) {
        res[(j,i)] = this[(i,j)]
      }
    }
    return res
  }

  public func toMatrix(): Tensor<T> {
    if(this.getDims().size() != 1) {
      throw AssertionException("toMatrix: tensor dimension is not 1.")
    }
    let size = this.getSize()
    var res = Tensor<T>(size, 1)
    for(i in 0..size) {
      res[(i, 0)] = this.get(i)
    }
    return res
  }

  public func toTensor(): Tensor<T> {
    if(this.getDims().size() != 2 || this.getDims()[1] != 1) {
      throw AssertionException("toMatrix: tensor dimension is not n*1.")
    }
    let size = this.getSize()
    var res = Tensor<T>(size)
    for(i in 0..size) {
      res[i] = this.get(i)
    }
    return res
  }
}

public func assertApproxEqual<T>(a:Tensor<T>, b:Tensor<T>, atol!:T = T.fromFloat(1e-7)): Unit
	 where T <: Float<T> {
  if (a.dims != b.dims) {
    throw AssertionException("assertApproxEqual: tensor dimension is not same.")
  }
  var size = a.getSize()
  for (i in 0..size) {
    assertApproxEqual(a.get(i), b.get(i), atol:atol)
  }
}

public func linspace<T>(start: T, stop: T, num!:Int64 = 100): Tensor<T> where T <: Float<T> {
  var res = Tensor<T>(num)
  var diff = (stop - start) / T.fromInt(num - 1)
  for (i in 0..num) {
    res[i] = start + diff * T.fromInt(i)
  }
  return res
}

public func logspace<T>(start: T, stop: T, num!:Int64 = 50): Tensor<T> where T <: Float<T> {
  var res = linspace<T>(start, stop, num: num)
  return res.apply({x => T.power(T.fromFloat(10.0), x)})
}

public func randn(m: Random, size: Int64, mean: Float64, std: Float64): Tensor<Float64> {
  let x = Tensor<Float64>(size)
  for (i in 0..size) {
    x.set(i, normalSampleFloat64(m, mean, std))
  }
  return x
}

public func randn(m: Random, rows: Int64, cols: Int64, mean: Float64, std: Float64): Tensor<Float64> {
  let x = Tensor<Float64>(rows, cols)
  for (i in 0..rows*cols) {
    x.set(i, normalSampleFloat64(m, mean, std))
  }
  return x
}

public func randn_trunc(m: Random, size: Int64, mean: Float64, std: Float64, start: Float64, end: Float64): Tensor<Float64> {
  let x = Tensor<Float64>(size)
  for (i in 0..size) {
    x.set(i, truncNormalSampleFloat64(m, mean, std, start, end))
  }
  return x
}

public func randn_trunc(m: Random, rows: Int64, cols: Int64, mean: Float64, std: Float64, start: Float64, end: Float64): Tensor<Float64> {
  let x = Tensor<Float64>(rows, cols)
  for (i in 0..rows*cols) {
    x.set(i, truncNormalSampleFloat64(m, mean, std, start, end))
  }
  return x
}

public func matprod<T>(a: Tensor<T>, b: Tensor<T>): Tensor<T> where T <: Float<T> {
  if (a.getCols() != b.getRows()) {
    throw IllegalArgumentException("Matrix multiplication: dimension mismatch")
  }

  let r = a.getRows()
  let c = b.getCols()
  let n = a.getCols()
  let res = Tensor<T>(r, c)
  for (i in 0..r) {
    for (j in 0..c) {
      res[(i,j)] = T.fromInt(0)
      for (k in 0..n) {
        res[(i,j)] = res[(i,j)] + a[(i,k)] * b[(k,j)]
      }
    }
  }
  return res
}

public func scaprod(a: Float64, b: Tensor<Float64>): Tensor<Float64> {

  let r = b.getRows()
  let c = b.getCols()
  //let n = a.getCols()
  let res = Tensor<Float64>(r, c)
  for (i in 0..r) {
    for (j in 0..c) {
      res[(i,j)] = a * b[(i,j)]
    }
  }
  return res
}


public func matadd<T>(a: Tensor<T>, b: Tensor<T>): Tensor<T> where T <: Float<T> {
  if(a.getDims() != b.getDims()) {
    throw IllegalArgumentException("Matrix add: dimension mismatch")
  }

  let r = a.getRows()
  let c = a.getCols()
  let res = Tensor<T>(r, c)
  for (i in 0..r) {
    for (j in 0..c) {
      res[(i,j)] = a[(i,j)] + b[(i,j)]
    }
  }
  return res
}


public func tensorAdd<T>(a: Tensor<T>, b: Tensor<T>): Tensor<T> where T <: Float<T> {
  if(a.getDims() != b.getDims()) {
    throw IllegalArgumentException("tensor add: dimension mismatch")
  }


  let res = Tensor<T>(a.dims)
  for (i in 0..a.getSize()) {
    res.set(i, a.get(i) + b.get(i))
  }
  return res
}

public func tensorMinus<T>(a: Tensor<T>, b: Tensor<T>): Tensor<T> where T <: Float<T> {
  if(a.getDims() != b.getDims()) {
    throw IllegalArgumentException("tensor add: dimension mismatch")
  }

  let res = Tensor<T>(a.dims)
  for (i in 0..a.getSize()) {
    res.set(i, a.get(i) - b.get(i))
  }
  return res
}

public func eye(size: Int64): Tensor<Float64> {
  let res = Tensor<Float64>(size, size)
  for (i in 0..size) {
    for (j in 0..size) {
      if(i==j) {
        res[(i,j)] = 1.0 
      } else {
        res[(i,j)] = 0.0
      }
    }
  }
  return res
}

public func diag<T>(a: Tensor<T>): Tensor<T> where T <: Float<T> {
  if(!a.isVector()) {
    throw IllegalArgumentException("diag: input not a tensor")
  }

  let n = a.getSize()
  let res = Tensor<T>(n, n)

  for(i in 0..n) {
    res[(i,i)] = a[i]
  }

  return res
}

public func diag<T>(a: Array<T>): Tensor<T> where T <: Float<T> {

  let n = a.size()
  let res = Tensor<T>(n, n)

  for(i in 0..n) {
    res[(i,i)] = a[i]
  }

  return res
}


public func trace<T>(a: Tensor<T>): T where T <: Float<T> {
  if(!a.isMatrix() || a.dims[0] != a.dims[1]) {
    throw IllegalArgumentException("trace: dimension mismatch")
  }
  
  let n = a.dims[0]
  var res = T.fromFloat(0.0)
  for(i in 0..n) {
    res += a[(i, i)]
  }

  return res
}

/*
 *  用于将矩阵展开，b=true按行展开，b=flase按列展开
 */
public func flatten<T>(a: Tensor<T>, order!: Bool = true): Tensor<T> where T <: Float<T> {
  if(!a.isMatrix()) {
    throw IllegalArgumentException("flatten: input not a matrix") 
  }

  let temp: Tensor<T>
  let n = a.getSize()
  let res = Tensor<T>(n)
  let row = a.dims[0]
  let col = a.dims[1]


  if(order == true) {
    for(i in 0..row) {
      for(j in 0..col) {
        res[i * col + j] = a[(i, j)]
      }
    }
  } else {
    for(j in 0..col) {
      for(i in 0..row) {
        res[j * row + i] = a[(i, j)]
      }
    }
  }

  return res
}


/*
 * Compute the Kronecker product
 */
public func kron<T>(a: Tensor<T>, b: Tensor<T>): Tensor<T> where T <: Float<T> {
  if(!a.isMatrix() || !b.isMatrix()) {
    throw IllegalArgumentException("kron: input not a matrix") 
  }
  let row_a = a.dims[0]
  let col_a = a.dims[1]
  let row_b = b.dims[0]
  let col_b = b.dims[1]

  let row_res = row_a * row_b
  let col_res = col_a * col_b

  let res = Tensor<T>(row_res, col_res)
  for(i in 0..row_res) {
    for(j in 0..col_res) {
      res[(i, j)] = a[(i / row_b, j / col_b)] * b[(i % row_b, j % col_b)]
    }
  }

  return res
}


public func sum<T>(a: Tensor<T>): T where T <: Float<T> {
  var res = T.fromFloat(0.0)
  for(i in 0..a.getSize()) {
    res += a.get(i)
  }

  return res
}


public func matDotProd(a: Tensor<Float64>, b: Tensor<Float64>): Float64 {
  if(a.getDims() != b.getDims()) {
    throw IllegalArgumentException("Matrix matDotProd: dimension mismatch")
  }
  var res = 0.0
  for(i in 0..a.getSize()) {
    res += a.get(i)*b.get(i)
  }
  return res
}


public func tensorMean(a: Tensor<Float64>): Float64 {
  var res = 0.0
  for(i in 0..a.getSize()) {
    res += a.get(i)
  }
  return res / Float64(a.getSize())
}

public func tensorVar(a: Tensor<Float64>): Float64 {
  if(a.getDims().size() != 1) {
    throw IllegalArgumentException("tensorVar: dimension mismatch")
  }

  var res = 0.0
  let n = a.getSize()

  let mean: Float64 = tensorMean(a)

  for(i in 0..a.getSize()) {
    res += (a.get(i) - mean) * (a.get(i) - mean)
  }
  return res / Float64(n)
}

public func matDet(a: Tensor<Float64>): Float64 {
  if(!a.isMatrix()) {
    throw IllegalArgumentException("matDet: please input a matrix")
  }
  let temp = a.copy()

  let det = Tensor<Float64>(2)
  let info = dpofa(temp)
  assertEqual(info, 0)

  let job: Int64 = 10
  dpodi(temp, det, job)

  return det[0] * pow(10.0, det[1])
}

public func matInv(a: Tensor<Float64>): Tensor<Float64> {
  if(!a.isMatrix()) {
    throw IllegalArgumentException("matInv: please input a matrix")
  }

  let temp = a.copy()

  let det = Tensor<Float64>(2)
  let info = dpofa(temp)
  assertEqual(info, 0)

  let job: Int64 = 11
  dpodi(temp, det, job)

  let n = a.dims[0]
  for(i in 1..n) {
    for(j in 0..i) {
      temp[(i, j)] = temp[(j, i)]
    }
  }

  return temp
}


public func testTensor() {
  print("  + testTensor\n")

  var a1 = Tensor<Float32>(10)
  var a2 = Tensor<Float64>(5, 5)
  var a3 = Tensor<Float32>([2, 2, 2])
  
  assertEqual(a1.getType(), "Float32")
  assertEqual(a1.getDims(), [10])
  assertEqual(a1.getSize(), 10)
  assertEqual(a2.getType(), "Float64")
  assertEqual(a2.getDims(), [5, 5])
  assertEqual(a2.getSize(), 25)
  assertEqual(a3.getType(), "Float32")
  assertEqual(a3.getDims(), [2, 2, 2])
  assertEqual(a3.getSize(), 8)

  for (i in 0..10) {
    a1[i] = Float32(i)
  }
  assertApproxEqual(a1, Tensor<Float32>.fromList(
    [0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0]
  ))
  
  for (i in 0..5) {
    for (j in 0..5) {
      a2[(i,j)] = Float64(i * 10 + j)
    }
  }
  assertApproxEqual(a2, Tensor.fromMatrix(
    [[ 0.0,  1.0,  2.0,  3.0,  4.0],
     [10.0, 11.0, 12.0, 13.0, 14.0],
     [20.0, 21.0, 22.0, 23.0, 24.0],
     [30.0, 31.0, 32.0, 33.0, 34.0],
     [40.0, 41.0, 42.0, 43.0, 44.0]]
  ))

  for (i in 0..2) {
    for (j in 0..2) {
      for (k in 0..2) {
        a3[[i,j,k]] = Float32(i * 100 + j * 10 + k)
      }
    }
  }
  let a3_0 = a3.subtensor(0)
  let a3_1 = a3.subtensor(1)
  assertApproxEqual(a3_0, Tensor<Float32>.fromMatrix(
    [[ 0.0,  1.0],
     [10.0, 11.0]]
  ))
  assertApproxEqual(a3_1, Tensor<Float32>.fromMatrix(
    [[100.0, 101.0],
     [110.0, 111.0]]
  ))

  var ls1 = linspace(Float64(0.0), Float64(1.0), num:11)
  assertApproxEqual(ls1, Tensor.fromList(
    [0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0]
  ))

  var ls2 = ls1.apply(sin)
  assertApproxEqual(ls2, Tensor.fromList(
    [0.000000, 0.099833, 0.198669, 0.295520, 0.389418, 0.479426,
     0.564642, 0.644218, 0.717356, 0.783327, 0.841471]
  ), atol:1e-6)

  var ls3 = ls1.apply({a: Float64 => 2.0 * a})
  assertApproxEqual(ls3, Tensor.fromList(
    [0.0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2, 1.4, 1.6, 1.8, 2.0]
  ))
}

public func testTensorLarge() {
  let m = Random()
  m.setSeed(2)

  print("Multiplication of two random matrices\n")
  let dims = [100, 200, 300, 400, 500]
  for (dim in dims) {
    let a = randn(m, dim, dim, 0.0, 1.0)
    let b = randn(m, dim, dim, 0.0, 1.0)

    let start = Time.now()
    let c = matprod(a, b)
    let exectime = Time.since(start)
    let ms = Float64(exectime.microseconds()) / 1000.0
    print("Dimension ${dim}, time taken: ${ms} ms\n")
  }
}
