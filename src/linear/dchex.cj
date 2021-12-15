package linear

foreign func dchex(a: CPointer<Float64>, ldr: IntNative, p: IntNative, k: IntNative, l: IntNative,
                   z: CPointer<Float64>, ldz: IntNative, nz: IntNative, c: CPointer<Float64>, 
                   s: CPointer<Float64>, job: IntNative): IntNative

external func choleskyex(a: Matrix, k: Int64, l: Int64, job: Int64): Unit {
  let ldr = a.row
  let p = a.col
  //let amountz = z.size
  let ldz = p
  let nz = 1
//   print("ldz:${ldz},nz:${nz}\n")
//   let ldz = z.row
//   let nz = z.col
  let z = FloatVector(p, Array<Float64>(p, { i => Float64(i+1) }))
  let c = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let s = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  unsafe { dchex(a.data, IntNative(ldr), IntNative(p), IntNative(k), IntNative(l), z.data, IntNative(ldz),
                 IntNative(nz), c.data, s.data, IntNative(job)) }
}

external func choleskyex2(a: Matrix, lda: Int64, n: Int64, k: Int64, l: Int64, 
                        z: FloatVector, ldz: Int64, nz: Int64, c: FloatVector, s: FloatVector, job: Int64): Unit {

  unsafe { dchex(a.data, IntNative(lda), IntNative(n), IntNative(k), IntNative(l), z.data, IntNative(ldz),
                 IntNative(nz), c.data, s.data, IntNative(job)) }
}


external func testDchex() {
  print("\n")
  print("----DCHEX test start----\n")
  let N: Int64 = 5
  let NZ: Int64 = 1
  let LDA: Int64 = N
  var a = Matrix(LDA, N)
//   var arrz = Array<Float64>(N*NZ, { i => Float64(0.0) })
  
  let k: Int64 = 1
  let l: Int64 = 3
  var z = FloatVector(N)

  for (i in 1..=N) {
    z[i-1] = Float64(i)
  }

  let c = FloatVector(N, Array<Float64>(N, { i => Float64(0.0) }))
  let s = FloatVector(N, Array<Float64>(N, { i => Float64(0.0) }))
  

  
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
  
//   for (i in 1..=N) {
//     arrz[i-1] = Float64(i)
//   }
//   let z = FloatVector(N*NZ, arrz)

  print("The matrix A:\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }
  print("\n")
  print("The vector Z:\n")
  print("\n")
  for (i in 1..=N) {
    print(" ${z[i-1]}\n")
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
    Right circular shift columns L through K.
  */
  print("\n")
  print("Right circular shift columns K = ${k} through L = ${l}\n")
  var job: Int64 = 1
  let at = a.transpose()
  //choleskyex(a, k, l, job)
  choleskyex2(at, LDA, N, k, l, z, N, NZ, c, s, job)
//     var cc = FloatVector(5, Array<Float64>(5, { i => Float64(0.0) }))
//   var s = FloatVector(5, Array<Float64>(5, { i => Float64(0.0) }))
//   unsafe { dchex(a.data, 5, 5, 1, 3, z.data, 5, 1, cc.data, s.data, 1) }
  /*
    Print the factorization.
  */
//   print("\n")
//   print("The 1st Cholesky factor U:\n")
//   print("\n")
//   for (i in 0..N) {
//     for (j in 0..N) {
//       print(" ${a[(i,j)]}")
//     }
//     print("\n")
//   }

  
  /*
    Left circular shift columns K+1 through L.
  */
  print("\n")
  print("Left circular shift columns K+1 = ${k+1} through L = ${l}\n")
  job = 2
  //print("${job}\n")
  //choleskyex(a, k+1, l, job)
  //let at = a.transpose()
  choleskyex2(at, LDA, N, k+1, l, z, N, NZ, c, s, job)

  /*
    Print the factorization.
  */
  print("\n")
  print("The Shifted Cholesky factor U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }
  print("\n")
  print("The Shifted vector Z:\n")
  print("\n")
  for (i in 1..=N) {
    print(" ${z[i-1]}\n")
  }


  /*
    Transpose of U
  */
  let b = a.transpose()


  /*
    Compute the Cholesky product.
  */
  let cc = b * a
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