package linear

foreign func dgefa(a: CPointer<Float64>, lda: IntNative, n: IntNative, ipvt: CPointer<IntNative>): IntNative
foreign func dgesl(a: CPointer<Float64>, lda: IntNative, n: IntNative, ipvt: CPointer<IntNative>, b: CPointer<Float64>, job: IntNative): Unit

external func dgefa(a: Matrix, ipvt: IntVector): IntNative {
  let lda = a.row
  let n = a.col
  
  let info = unsafe { dgefa(a.data, IntNative(lda), IntNative(n), ipvt.data) }
  return info
}

external func dgesl(a: Matrix, b: FloatVector, ipvt: IntVector, job: Int64): Unit {
  let lda = a.row
  let n = a.col
  //let ipvt = IntVector(n, Array<IntNative>(n, { i => IntNative(0) }))
  unsafe { dgesl(a.data, IntNative(lda), IntNative(n), ipvt.data, b.data, IntNative(job)) }
} 

external func testDgesl() {
  print("\n")
  print("----DGESL test start----\n")
  
  let N: Int64 = 3
  let LDA: Int64 = N
  var arra = Array<Float64>([1.0, 4.0, 7.0, 2.0, 5.0, 8.0, 3.0, 6.0, 0.0])
  var arrb = Array<Float64>([6.0, 15.0, 15.0])
  var a = Matrix(LDA, N, arra)
  var b = FloatVector(N, arrb)
  var ipvt = IntVector(N, Array<IntNative>(N, { i => IntNative(0) }))
  print("The matrix A:\n")
  for (i in 0..N) {
    for (j in 0..N) {
      print(" ${a[(i,j)]}")
    }
    print("\n")
  }

  print("The right hand side B:\n")
  for (i in 0..N) {
    print(" ${b[i]}")
  }

  print("\n")
  print("Factor the matrix.\n")
  
  let info = dgefa(a, ipvt)
  
  if(info != 0) {
    print("DGEFA returned an error flag INFO = ${info}\n")
  }

  /*
    Solve the system.
  */
  let job: Int64 = 0
  dgesl(a, b, ipvt, job)

  print("\n")
  print("DGESL returns the solution\n")
  print("should be (1,1,1)\n")
  print("\n")

  for (i in 0..N) {
    print(" ${b[i]}")
  }


  print("\n")
  print("----DGESL test end----\n")

}

