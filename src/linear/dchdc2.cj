package linear

from math import math.*
from util import util.*

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func dchdc(a: CPointer<Float64>, lda: Int64, p: Int64, work: CPointer<Float64>,
                     ipvt: CPointer<Int64>, job: Int64): Int64

func main() {
  let N: Int64 = 4
  let LDA: Int64 = N
  let job: Int64 = 0
  var pa = unsafe { malloc(UIntNative(8*(N*LDA+1))) }
  var a = unsafe { CPointer<Float64>(pa) }
  var pb = unsafe { malloc(UIntNative(8*(N*LDA+1))) }
  var b = unsafe { CPointer<Float64>(pb) }

  var pwork = unsafe { malloc(UIntNative(8*(N+1))) }
  var work = unsafe { CPointer<Float64>(pwork) }
  var pipvt = unsafe { malloc(UIntNative(8*(N+1))) }
  var ipvt = unsafe { CPointer<Int64>(pipvt) }

  var info: Int64 = 0
  /*
    Set the values of the matrix A.
  */
  for (j in 1..=N) {
    for (i in 1..=N) {
      if (i == j-1) {
        unsafe { a.write((i-1+(j-1)*LDA), -1.0) }
      } else if (i == j) {
        unsafe { a.write((i-1+(j-1)*LDA), 2.0) }
      } else if (i == j+1) {
        unsafe { a.write((i-1+(j-1)*LDA), -1.0) }
      } else {
        unsafe { a.write((i-1+(j-1)*LDA), 0.0) }
      }
    }
  }

  print("The matrix A:\n")
  for (i in 1..=N) {
    for (j in 1..=N) {
      print(" ${unsafe{ a.read(i-1+(j-1)*LDA) }}")
    }
    print("\n")
  }

  /*
    Decompose the matrix.
  */
  print("Decompose the matrix.\n")

  for (i in 0..N) {
    unsafe{ ipvt.write(i, 0) }
  }
  info = unsafe { dchdc(a, LDA, N, work, ipvt, job) }

  if (info != N) {
    print("DCHDC returned INFO = ${info}\n")
    print("This means the matrix is not positive definite.\n")
  }
  /*
    Zero out the lower diagonal.
  */
  for (i in 2..=N) {
    for (j in 1..=i-1) {
      unsafe{ a.write((i-1+(j-1)*LDA), 0.0) }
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
      print(" ${unsafe{ a.read(i-1+(j-1)*LDA) }}")
    }
    print("\n")
  }

  /*
    Compute the Cholesky product.
  */
  for (i in 1..=N) {
    for (j in 1..=N) {
      unsafe{ b.write((i-1+(j-1)*LDA), 0.0) }
      for (k in 1..=N) {       
        var tempb = unsafe { b.read(i-1+(j-1)*LDA) }
        var temp1 = unsafe { a.read(k-1+(i-1)*LDA) }
        var temp2 = unsafe { a.read(k-1+(j-1)*LDA) }
        var bb = tempb + temp1 * temp2
        unsafe{ b.write((i-1+(j-1)*LDA), bb) }
      }
    }
  }
  print("\n")
  print("The product U' * U:\n")
  print("\n")
  for (i in 1..=N) {
    for (j in 1..=N) {
      print(" ${unsafe{ b.read(i-1+(j-1)*LDA) }}")
    }
    print("\n")
  }

}
