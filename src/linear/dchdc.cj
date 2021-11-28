package linear
from math import math.*

func simpledswap(length: Int64, arr:Array<Float64>, x:Int64, y:Int64): Unit {
  var m = length % 3
  for(i in 0..m) {
    var temp = 0.0
    temp = arr[x+i]
    arr[x+i] = arr[y+i]
    arr[y+i] = temp
  }
  for(i in m..length:3) {
    var temp = 0.0
    temp = arr[x+i]
    arr[x+i] = arr[y+i]
    arr[y+i] = temp

    temp = arr[x+i+1]
    arr[x+i+1] = arr[y+i+1]
    arr[y+i+1] = temp

    temp = arr[x+i+2]
    arr[x+i+2] = arr[y+i+2]
    arr[y+i+2] = temp
  }
}

func simpledaxpy(length: Int64, da: Float64, dx: Array<Float64>, x: Int64,
                 dy: Array<Float64>, y:Int64): Unit {
  var m = length % 4
  for(i in 0..m) {
    dy[y+i] = dy[y+i] + da * dx[x+i]
  }
  for(i in m..length:4) {
    dy[y+i] = dy[y+i] + da * dx[x+i]
    dy[y+i+1] = dy[y+i+1] + da * dx[x+i+1]
    dy[y+i+2] = dy[y+i+2] + da * dx[x+i+2]
    dy[y+i+3] = dy[y+i+3] + da * dx[x+i+3]
  }

}

func dchdc(a: Array<Float64>, lda: Int64, p: Int64, work: Array<Float64>,
                     ipvt: Array<Int64>, job: Int64): Int64 {
  var info: Int64 = p
  var jp: Int64 = 0
  var jt: Int64 = 0
  var maxdia: Float64 = 0.0
  var maxl: Int64 = 0
  var negk: Bool = false
  var pl: Int64 = 1
  var pu: Int64 = 0
  var swapk: Bool = false
  var temp: Float64 = 0.0
  
  /*
    Pivoting has been requested.
    Rearrange the the elements according to IPVT.
  */
  if (job != 0) {
    for (k in 1..=p) {
      swapk = (0 < ipvt[k-1])
      negk = (ipvt[k-1] < 0)
      if (negk) {
        ipvt[k-1] = -k
      } else {
        ipvt[k-1] = k
      }
      if (swapk) {
        if (k != pl) {
          simpledswap(pl-1, a, (k-1)*lda, (pl-1)*lda)
          
          temp = a[k-1+(k-1)*lda]
          a[k-1+(k-1)*lda] = a[pl-1+(pl-1)*lda]
          a[pl-1+(pl-1)*lda] = temp
          
          for (j in pl+1..=p) {
            if (j < k) {
              temp = a[k-1+(j-1)*lda]
              a[k-1+(j-1)*lda] = a[pl-1+(j-1)*lda]
              a[pl-1+(j-1)*lda] = temp
            }
          }
          ipvt[k-1] = ipvt[pl-1]
          ipvt[pl-1] = k
        }
        pl = pl + 1
      }
    }
    pu = p

    for (k in p..=pl:-1) {
      if (ipvt[k-1] < 0) {
        ipvt[k-1] = -ipvt[k-1]

        if (pu != k) {
          
          simpledswap(k-1, a, (k-1)*lda, (pu-1)*lda)
          
          temp = a[k-1+(k-1)*lda]
          a[k-1+(k-1)*lda] = a[pu-1+(pu-1)*lda]
          a[pu-1+(pu-1)*lda] = temp

          for (j in k+1..=p) {
            if (j < pu) {
              temp = a[k-1+(j-1)*lda]
              a[k-1+(j-1)*lda] = a[j-1+(pu-1)*lda]
              a[j-1+(pu-1)*lda] = temp
            } else if (pu < j) {
              temp = a[k-1+(j-1)*lda]
              a[k-1+(j-1)*lda] = a[pu-1+(j-1)*lda]
              a[pu-1+(j-1)*lda] = temp
            }
          }
          jt = ipvt[k-1]
          ipvt[k-1] = ipvt[pu-1]
          ipvt[pu-1] = jt
        }
        pu = pu - 1
      }
    }
  }

  for (k in 1..=p) {
    /*
      Reduction loop.
    */
    maxdia = a[k-1+(k-1)*lda]
    maxl = k
    /*
      Determine the pivot element.
    */
    if (pl <= k && k < pu) {
      for (l in k+1..=pu) {
        if (maxdia < a[l-1+(l-1)*lda]) {
          maxdia = a[l-1+(l-1)*lda]
          maxl = l
        }
      }
    }
    /*
      Quit if the pivot element is not positive.
    */
    if (maxdia <= 0.0) {
      info = k - 1
      return info
    }
    /*
      Start the pivoting and update IPVT.
    */
    if (k !=maxl) {
      
      simpledswap(k-1, a, (k-1)*lda, (maxl-1)*lda)

      a[maxl-1+(maxl-1)*lda] = a[k-1+(k-1)*lda]
      a[k-1+(k-1)*lda] = maxdia
      jp = ipvt[maxl-1]
      ipvt[maxl-1] = ipvt[k-1]
      ipvt[k-1] = jp
    }
    /*
      Reduction step.
      Pivoting is contained across the rows.
    */
    work[k-1] = sqrt (a[k-1+(k-1)*lda])
    a[k-1+(k-1)*lda] = work[k-1]

    for (j in k+1..=p) {
      if (k != maxl) {
        if (j < maxl) {
          temp = a[k-1+(j-1)*lda]
          a[k-1+(j-1)*lda] = a[j-1+(maxl-1)*lda]
          a[j-1+(maxl-1)*lda] = temp
        } else if (maxl < j) {
          temp = a[k-1+(j-1)*lda]
          a[k-1+(j-1)*lda] = a[maxl-1+(j-1)*lda]
          a[maxl-1+(j-1)*lda] = temp
        }
      }
      a[k-1+(j-1)*lda] = a[k-1+(j-1)*lda] / work[k-1]
      work[j-1] = a[k-1+(j-1)*lda]
      temp = -a[k-1+(j-1)*lda]
      
      simpledaxpy(j-k, temp, work, k, a, k+(j-1)*lda)

    }
  }
  return info
}

func main() {
  let N: Int64 = 4
  let LDA: Int64 = N
  var a = Array<Float64>(N*LDA, { i => Float64(0.0) })
  var b = Array<Float64>(N*LDA, { i => Float64(0.0) })
  var work = Array<Float64>(N, { i => Float64(0.0) })
  var ipvt = Array<Int64>(N, {i => Int64(0)})
  let job: Int64 = 0
  var info: Int64 = 0
  /*
    Set the values of the matrix A.
  */
  for (j in 1..=N) {
    for (i in 1..=N) {
      if (i == j-1) {
        a[i-1+(j-1)*LDA] = -1.0
      } else if (i == j) {
        a[i-1+(j-1)*LDA] = 2.0
      } else if (i == j+1) {
        a[i-1+(j-1)*LDA] = -1.0
      } else {
        a[i-1+(j-1)*LDA] = 0.0
      }
    }
  }

  print("The matrix A:\n")
  for (i in 1..=N) {
    for (j in 1..=N) {
      print(" ${a[i-1+(j-1)*LDA]}")
    }
    print("\n")
  }

  /*
    Decompose the matrix.
  */
  print("Decompose the matrix.\n")
  
  for (i in 0..N) {
    ipvt[i] = 0
  }
  info = dchdc(a, LDA, N, work, ipvt, job)
  if (info != N) {
    print("DCHDC returned INFO = ${info}\n")
    print("This means the matrix is not positive definite.\n")
  }

  /*
    Zero out the lower diagonal.
  */
  for (i in 2..=N) {
    for (j in 1..=i-1) {
      a[i-1+(j-1)*LDA] = 0.0
    }
  }

  /*
    Print the factorization.
  */
  print("\n")
  print("The Cholesky factor U:\n")
  print("\n")
  for (i in 1..=N) {
    for (j in 1..=N) {
      print(" ${a[i-1+(j-1)*LDA]}")
    }
    print("\n")
  }

  /*
    Compute the Cholesky product.
  */
  for (i in 1..=N) {
    for (j in 1..=N) {
      b[i-1+(j-1)*LDA] = 0.0
      for (k in 1..=N) {       
        b[i-1+(j-1)*LDA] = b[i-1+(j-1)*LDA] + a[k-1+(i-1)*LDA] * a[k-1+(j-1)*LDA]
      }
    }
  }
  print("\n")
  print("The product U' * U:\n")
  print("\n")
  for (i in 1..=N) {
    for (j in 1..=N) {
      print(" ${b[i-1+(j-1)*LDA]}")
    }
    print("\n")
  }
}
