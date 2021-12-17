package linear

foreign func dpbfa(abd: CPointer<Float64>, lda: IntNative, n: IntNative, m: IntNative): IntNative
foreign func dpbsl(abd: CPointer<Float64>, lda: IntNative, n: IntNative, m: IntNative, b: CPointer<Float64>): Unit

external func cj_dpbfa(a: Matrix, m: Int64): Int64{
  let lda = a.col
  let n = a.row
  let info = unsafe { dpbfa(a.data, IntNative(lda), IntNative(n),IntNative(m)) }
  return Int64(info)
}

external func dpbsl(a: Matrix, m: Int64, b: FloatVector): Unit {
  let lda = a.col
  let n = a.row
  unsafe { dpbsl(a.data, IntNative(lda), IntNative(n), IntNative(m), b.data) }
}



external func testDpbsl(){
  print("\n")
  print("----DPBSL test start----\n")
  
  let N: Int64 = 10
  let LDA: Int64 = 2
  
  var a = Matrix(LDA, N)
  var b = FloatVector(N)
  
  b[0] = 1.0
  for (i in 2..=N-1) {
    b[i-1] = 0.0
  }
  b[N-1] = 1.0

  /*
    Set the number of nonzero diagonals.
  */
  let m: Int64 = 1
  /*
    Set the value of the subdiagonal and diagonal.
  */
  for (j in 1..=N) {
    a[(0,j-1)] = -1.0
    a[(1,j-1)] = 2.0
  }

  /*
    Factor the matrix.
  */
  print("\n")
  print("Factor the matrix.\n")

  let at = a.transpose()
  let info = cj_dpbfa(at, m)
  
  if (info != 0) {
    print("Error! DPBFA returns info = ${info}")
    return
  }
  /*
    Solve the linear system.
  */
  print("\n")
  print("Solve the linear system.\n")

  dpbsl(at, m, b)

  /*
    Print the results.
  */
  print("\n")
  print("The first and last 5 entries of solution:\n")
  print("(should be (1,1,1,1,1,...,1,1)\n")
  print("\n")

  for (i in 1..=N) {
    if (i <= 5 || N-5 < i) {
      print("${i} ${b[i-1]}\n")
    }
    if (i == 5) {
      print("...... ..............\n")
    }
  }

  print("\n")
  print("----DPBSL test end----\n")
}