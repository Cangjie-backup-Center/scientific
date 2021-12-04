package linear.test

import linear.Matrix
import linear.cholesky

func cktest() {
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

