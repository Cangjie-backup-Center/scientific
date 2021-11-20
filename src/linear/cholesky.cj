from math import math.*

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func dchdc(a: CPointer<Float64>, lda: IntNative, p: IntNative,
                   work: CPointer<Float64>, ipvt: CPointer<IntNative>, job: IntNative): IntNative

func cholesky(a: Array<Float64>, lda: Int64, p: Int64, work: Array<Float64>,
              ipvt: Array<Int64>, job: Int64): Int64 {
  var p1 = unsafe { malloc(UIntNative(8*lda*p)) }
  var pa = unsafe { CPointer<Float64>(p1) }
  var p2 = unsafe { malloc(UIntNative(8*p)) }
  var pwork = unsafe { CPointer<Float64>(p2) }
  var p3 = unsafe { malloc(UIntNative(4*p)) }
  var pipvt = unsafe { CPointer<IntNative>(p3) }
  for (i in 0..lda*p) {
    unsafe { pa.write(i, a[i]) }
  }
  for (i in 0..p) {
    unsafe { pwork.write(i, work[i]) }
    unsafe { pipvt.write(i, IntNative(ipvt[i])) }
  }
  let info = unsafe { dchdc(pa, IntNative(lda), IntNative(p), pwork, pipvt, IntNative(job)) }
  for (i in 0..lda*p) {
    a[i] = pa.read(i)
  }
  return Int64(info)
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
  info = cholesky(a, LDA, N, work, ipvt, job)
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
