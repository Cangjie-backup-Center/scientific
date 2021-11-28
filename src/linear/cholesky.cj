package linear
foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func dchdc(a: CPointer<Float64>, lda: IntNative, p: IntNative,
                   work: CPointer<Float64>, ipvt: CPointer<IntNative>, job: IntNative): IntNative

@c
external record IntVector {
  let size: Int64
  var data: CPointer<IntNative>

  /*
   * Initialize a vector with the given size.
   * The data is not initialized in any way.
   */
  init(size: Int64) {
    this.size = size
    var p = unsafe { malloc(UIntNative(8*size)) }
    this.data = unsafe { CPointer<IntNative>(p) }
  }

  init(size: Int64, a: Array<IntNative>) {
    this.size = size
    var p = unsafe { malloc(UIntNative(8*size)) }
    this.data = unsafe { CPointer<IntNative>(p) }
    for (i in 0..size) {
      unsafe { this.data.write(i, a[i]) }
    }
  }
}

@c
external record FloatVector {
  let size: Int64
  var data: CPointer<Float64>

  /*
   * Initialize a vector with the given size.
   * The data is not initialized in any way.
   */
  init(size: Int64) {
    this.size = size
    var p = unsafe { malloc(UIntNative(8*size)) }
    this.data = unsafe { CPointer<Float64>(p) }
  }

  init(size: Int64, a: Array<Float64>) {
    this.size = size
    var p = unsafe { malloc(UIntNative(8*size)) }
    this.data = unsafe { CPointer<Float64>(p) }
    for (i in 0..size) {
      unsafe { this.data.write(i, a[i]) }
    }
  }
}

@c
external record Matrix {
  let row: Int64
  let col: Int64
  var data: CPointer<Float64>

  /*
   * Initialize a matrix with given number of rows and columns.
   * The data is not initialized in any way.
   */
  init(row: Int64, col: Int64) {
    this.row = row
    this.col = col
    var p = unsafe { malloc(UIntNative(8*row*col)) }
    this.data = unsafe { CPointer<Float64>(p) }
  }

  /*
   * Initialize a matrix with given number of rows and columns,
   * as well as initial data, given as an Array of size row*col.
   */
  init(row: Int64, col: Int64, a: Array<Float64>) {
    this.row = row
    this.col = col
    var p = unsafe { malloc(UIntNative(8*row*col)) }
    this.data = unsafe { CPointer<Float64>(p) }
    for (i in 0..row*col) {
      unsafe { this.data.write(i, a[i]) }
    }
  }

  /*
   * Initialize a matrix with given number of rows and columns,
   * as well as initial data, given as a two-dimensional Array
   * of size (row, col).
   */
  init(row: Int64, col: Int64, a: Array<Array<Float64>>) {
    this.row = row
    this.col = col
    var p = unsafe { malloc(UIntNative(8*row*col)) }
    this.data = unsafe { CPointer<Float64>(p) }
    for (i in 0..row) {
      for (j in 0..col) {
        unsafe { this.data.write(i*col+j, a[i][j]) }
      }
    }
  }

  /*
   * Return the Array representation of matrix.
   */
  func toArray(): Array<Array<Float64>> {
    return Array<Array<Float64>>(
      this.row,
      { i => Array<Float64>(
        this.col,
        { j => unsafe { this.data.read(i*col+j) } }
      )}
    )
  }

  operator func[](index: Int64*Int64) {
    return unsafe { this.data.read(index[0]*this.col+index[1]) }
  }

  operator func[](index: Int64*Int64, value: Float64) {
    unsafe { this.data.write(index[0]*this.col+index[1], value) }
  }

  operator func *(b: Matrix): Matrix {
    if (this.col != b.row) {
      throw IllegalArgumentException("Matrix multiplication: dimension mismatch")
    }

    let c = Matrix(this.row, b.col)
    for (i in 0..this.row) {
      for (j in 0..b.col) {
        c[(i,j)] = 0.0
        for (k in 0..this.col) {
          c[(i,j)] += this[(i,k)] * b[(k,j)]
        }
      }
    }
    return c
  }

  func transpose(): Matrix {
    let c = Matrix(this.col, this.row)
    for (i in 0..this.row) {
      for (j in 0..this.col) {
        let val = this[(i,j)]
        c[(j,i)] = val
      }
    }
    return c
  }
}


func cholesky(a: Matrix): Int64 {
  let lda = a.row
  let p = a.col
  let work = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let ipvt = IntVector(p, Array<IntNative>(p, { i => IntNative(0) }))
  let job: Int64 = 0
  let info = unsafe { dchdc(a.data, IntNative(lda), IntNative(p), work.data, ipvt.data, IntNative(job)) }
  return Int64(info)
}

func main() {
  let N: Int64 = 4
  let LDA: Int64 = N
  var a = Matrix(LDA, N)
  for (j in 0..N) {
    for (i in 0..N) {
      if (i == j-1) {
        a[(i,j)] = -1.0
      } else if (i == j) {
        a[(i,j)] = 2.0
      } else if (i == j+1) {
        a[(i,j)] = -1.0
      } else {
        a[(i,j)] = 0.0
      }
    }
  }

  print("The matrix A:\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }

  /*
    Decompose the matrix.
  */
  print("Decompose the matrix.\n")
  let info = cholesky(a)
  if (info != N) {
    print("DCHDC returned INFO = ${info}\n")
    print("This means the matrix is not positive definite.\n")
  }

  /*
    Zero out the lower diagonal.
  */
  for (i in 1..N) {
    for (j in 0..i) {
      a[(j,i)] = a[(i,j)]
      a[(i,j)] = 0.0
    }
  }

  /*
    Print the factorization.
  */
  print("\n")
  print("The Cholesky factor U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }

  /*
    Transpose of U
  */
  let b = a.transpose()
  print("\n")
  print("Transpose of U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${b[(i,j)]}")
    }
    print("\n")
  }

  /*
    Compute the Cholesky product.
  */
  let c = b * a
  print("\n")
  print("The product U' * U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${c[(i,j)]}")
    }
    print("\n")
  }
}
