package linear

foreign func dchex(a: CPointer<Float64>, ldr: IntNative, p: IntNative, k: IntNative, l: IntNative,
                   z: CPointer<Float64>, ldz: IntNative, nz: IntNative, c: CPointer<Float64>, 
                   s: CPointer<Float64>, job: IntNative): IntNative

external func dchex(a: Matrix, k: Int64, l: Int64, job: Int64): Unit {
  let ldr = a.row
  let p = a.col
  let ldz = p
  let nz = 1
  var z = FloatVector(p)

  for (i in 1..=p) {
     z[i-1] = Float64(i)
  }
  let c = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let s = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  unsafe { dchex(a.data, IntNative(ldr), IntNative(p), IntNative(k), IntNative(l), z.data, IntNative(ldz),
                 IntNative(nz), c.data, s.data, IntNative(job)) }
}

external func testDchex() {
  print("\n")
  print("----DCHEX test start----\n")
  let N: Int64 = 5
  let NZ: Int64 = 1
  let LDA: Int64 = N
  var a = Matrix(LDA, N)

  let k: Int64 = 1
  let l: Int64 = 3
  var z = FloatVector(N)
  
  /*
    Set the values of the matrix A.
  */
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
      //a[(j,i)] = a[(i,j)]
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
    Right circular shift columns L through K.
  */
  print("\n")
  print("Right circular shift columns K = ${k} through L = ${l}\n")
  var job: Int64 = 1
  //let at = a.transpose()
  //dchex(at, k, l, job)
  dchex(a, k, l, job)
  /*
    Left circular shift columns K+1 through L.
  */
  print("\n")
  print("Left circular shift columns K+1 = ${k+1} through L = ${l}\n")
  job = 2
  dchex(a, k+1, l, job)

  /*
    Print the factorization.
  */
  print("\n")
  print("The Shifted Cholesky factor U:\n")
  print("\n")
  //let att = a.transpose()
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }

  /*
    Compute the Cholesky product.
  */
  let c = a.transpose()
  print("transpose of a:\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${c[(i,j)]}")
    }
    print("\n")
  }

  let cc = c * a
  print("\n")
  print("The Shifted product U' * U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${cc[(i,j)]}")
    }
    print("\n")
  }

  print("\n")
  print("----DCHEX test end----\n")
}