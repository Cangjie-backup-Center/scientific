package linear

foreign func dpbdi(abd: CPointer<Float64>, lda: IntNative, n: IntNative, m: IntNative, b: CPointer<Float64>): Unit

external func dpbdi(a: Matrix, m: Int64, det: FloatVector): Unit {
  let lda = a.col
  let n = a.row
  unsafe { dpbdi(a.data, IntNative(lda), IntNative(n), IntNative(m), det.data) }
}

external func testDpbdi() {
  print("\n")
  print("----DPBDI test start----\n")

  let N_MAX: Int64 = 128
  let LDA: Int64 = 2
  
  //let a = Matrix(LDA, N_MAX)
  let det = FloatVector(2)
  let m: Int64 = 1
  
  print("\n")
  print("N  Mantissa  Exponent\n")
  print("\n")
  
  var nnn: Int64 = 1
  let max: Int64 = 7
  for (n_log in 1..=max) {
    
    nnn = 2 * nnn

    let a = Matrix(LDA, nnn)
    a[(0,0)] = 0.0
    for (j in 2..=nnn) {
      a[(0,j-1)] = -1.0
    }
    for ( j in 1..=nnn) {
      a[(1, j-1)] = 2.0
    }
    let at = a.transpose()
    let info = cj_dpbfa(at, m)
    
    if (info != 0) {
      print("Error! DPBFA returns info = ${info}")
      return
    }
    dpbdi(at, m, det)
    print("${nnn}  ${det[0]}  ${det[1]}\n")
  }


  print("\n")
  print("----DPBDI test end----\n")

}
