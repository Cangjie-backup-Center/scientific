package linear

foreign func dpofa(a: CPointer<Float64>, lda: IntNative, n: IntNative): IntNative
foreign func dpodi(a: CPointer<Float64>, lda: IntNative, n: IntNative, det: CPointer<Float64>, job: IntNative): Unit

external func dpofa(a: Matrix): IntNative {
  let lda = a.row
  let n = a.col
  let info = unsafe { dpofa(a.data, IntNative(lda), IntNative(n)) }
  return info
}

external func dpodi(a:Matrix, det: FloatVector, job: Int64): Unit {
  let lda = a.row
  let n = a.col
  unsafe { dpodi(a.data, IntNative(lda), IntNative(n), det.data, IntNative(job)) }
}


external func testDpodi() {
  print("\n")
  print("----DPODI test start----\n")
  
  let N: Int64 = 5
  let LDA: Int64 = N

  var a = Matrix(LDA, N)
  var det = FloatVector(N, Array<Float64>(N, { i => Float64(0.0) }))

  /*
    Set the matrix A.
  */
  for (i in 0..N) {
    a[(i,i)] = 2.0
    if(1 < i) {
      a[(i,i-1)] = -1.0
    }
    if(i < N) {
      a[(i,i+1)] = -1.0
    }
  }

  print("\n")
  print("Factor the matrix.\n")

  let info = dpofa(a)
  
  if(info != 0) {
    print("Error, DPOFA returns INFO = ${info}\n")
  }

  /*
    Invert the matrix.
  */
  print("\n")
  print("Get the determinant and inverse\n")
  let job: Int64 = 11
  dpodi(a, det, job)

  /*
    Print the results.
  */
  print("\n")
  print("Determinant = ${det[0]} *10^${det[1]}\n")
  
  print("\n")
  print("First row of inverse:\n")
  for (j in 0..N) {
    print("  ${a[(0,j)]}")
  }

  print("\n")
  print("----DPODI test end----\n")
}