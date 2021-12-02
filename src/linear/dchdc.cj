package linear
foreign func dchdc(a: CPointer<Float64>, lda: IntNative, p: IntNative,
                   work: CPointer<Float64>, ipvt: CPointer<IntNative>, job: IntNative): IntNative

external func cholesky(a: Matrix): Int64 {
  let lda = a.row
  let p = a.col
  let work = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let ipvt = IntVector(p, Array<IntNative>(p, { i => IntNative(0) }))
  let job: Int64 = 0
  let info = unsafe { dchdc(a.data, IntNative(lda), IntNative(p), work.data, ipvt.data, IntNative(job)) }
  return Int64(info)
}