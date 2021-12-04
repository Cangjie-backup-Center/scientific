package linear.test

import linear.Matrix
import linear.choleskyex

func dchextest() {
  let N: Int64 = 5
  let NZ: Int64 = 1
  let LDA: Int64 = N
  var a = Matrix(LDA, N)
//   var arrz = Array<Float64>(N*NZ, { i => Float64(0.0) })
  
  let k: Int64 = 1
  let l: Int64 = 3
  
  

  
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
//   print("\n")
//   print("The vector Z:\n")
//   print("\n")
//   for (i in 1..=N) {
//     print(" ${arrz[i-1]}\n")
//   }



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
  choleskyex(a, k, l, job)
//     var cc = FloatVector(5, Array<Float64>(5, { i => Float64(0.0) }))
//   var s = FloatVector(5, Array<Float64>(5, { i => Float64(0.0) }))
//   unsafe { dchex(a.data, 5, 5, 1, 3, z.data, 5, 1, cc.data, s.data, 1) }
  /*
    Print the factorization.
  */
  print("\n")
  print("The 1st Cholesky factor U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }

  
  /*
    Left circular shift columns K+1 through L.
  */
  print("\n")
  print("Left circular shift columns K+1 = ${k+1} through L = ${l}\n")
  job = 2
  print("${job}\n")
  choleskyex(a, k+1, l, job)


  /*
    Print the factorization.
  */
  print("\n")
  print("The 2nd Shifted Cholesky factor U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }
//   print("\n")
//   print("The Shifted vector Z:\n")
//   print("\n")
//   for (i in 1..=N) {
//     print(" ${arrz[i-1]}\n")
//   }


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
  print("The Shifted product U' * U:\n")
  print("\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${c[(i,j)]}")
    }
    print("\n")
  }
}

