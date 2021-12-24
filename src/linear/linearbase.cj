package linear
foreign func malloc(size: UIntNative): CPointer<Unit>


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

  /*
   * Access i'th element of the vector.
   */
  operator func[](index: Int64) {
    unsafe { this.data.read(index) }
  }

  /*
   * Assign to i'th element of the vector.
   */
  operator func[](index: Int64, value: Float64) {
    unsafe { this.data.write(index, value) }
  }
}

@c
external record MatrixR {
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

  /*
   * Access (i,j)'th element of the matrix.
   */
  operator func[](index: Int64*Int64) {
    return unsafe { this.data.read(index[0]*this.col+index[1]) }
  }

  /*
   * Assign to (i,j)'th element of the matrix.
   */
  operator func[](index: Int64*Int64, value: Float64) {
    unsafe { this.data.write(index[0]*this.col+index[1], value) }
  }

  /*
   * Matrix multiplication.
   */
  operator func *(b: MatrixR): MatrixR {
    if (this.col != b.row) {
      throw IllegalArgumentException("Matrix multiplication: dimension mismatch")
    }

    let c = MatrixR(this.row, b.col)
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

  /*
   * Matrix transpose.
   */
  func transpose(): MatrixR {
    let c = MatrixR(this.col, this.row)
    for (i in 0..this.row) {
      for (j in 0..this.col) {
        let val = this[(i,j)]
        c[(j,i)] = val
      }
    }
    return c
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
    for (j in 0..row) {
      for (i in 0..col) {
        unsafe { this.data.write(j*row+i, a[i][j]) }
      }
    }
  }

  /*
   * Return the Array representation of matrix.
   */
  func toArray(): Array<Array<Float64>> {
    return Array<Array<Float64>>(
      this.row,
      { j => Array<Float64>(
        this.col,
        { i => unsafe { this.data.read(j*row+i) } }
      )}
    )
  }

  /*
   * Access (i,j)'th element of the matrix.
   */
  operator func[](index: Int64*Int64) {
    return unsafe { this.data.read(index[1]*this.row+index[0]) }
  }

  /*
   * Assign to (i,j)'th element of the matrix.
   */
  operator func[](index: Int64*Int64, value: Float64) {
    unsafe { this.data.write(index[1]*this.row+index[0], value) }
  }

  /*
   * Matrix multiplication.
   */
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

  /*
   * Matrix transpose.
   */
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