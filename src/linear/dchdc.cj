package linear
foreign func dchdc(a: CPointer<Float64>, lda: IntNative, p: IntNative,
                   work: CPointer<Float64>, ipvt: CPointer<IntNative>, job: IntNative): IntNative

external func cholesky(a: Matrix): Int64 {
  let lda = a.row
  let p = a.col
  let work = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let ipvt = IntVector(p, Array<IntNative>(p, { i => IntNative(0) }))
  let job: Int64 = 0
  let info = unsafe { dchdc(a.data, IntNative(lda), IntNative(p), work.data, ipvt.data, IntNative(job)) }
  return Int64(info)
}


external func testDchdc() {

  print("----DCHDC test start----\n")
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

  // for (i in 0..N) {
  //   for (j in 0..N) {
  //     print("i=${i},j=${j},a[i,j]=${a[(i,j)]}\n")
  //   }
  //   print("\n")
  // }

  /*
    Zero out the lower diagonal.
  */
  for (i in 1..N) {
    for (j in 0..i) {
      //print("i=${i},j=${j},a[i,j]=${a[(i,j)]}\n")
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

  print("----DCHDC test end----\n")
}