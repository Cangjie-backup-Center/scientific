package linear
// TODO: dchex result is not correct!
foreign func dchex(a: CPointer<Float64>, ldr: IntNative, p: IntNative, k: IntNative, l: IntNative,
                   z: CPointer<Float64>, ldz: IntNative, nz: IntNative, c: CPointer<Float64>, 
                   s: CPointer<Float64>, job: IntNative): IntNative

external func choleskyex(a: Matrix, k: Int64, l: Int64, job: Int64): Unit {
  let ldr = a.row
  let p = a.col
  //let amountz = z.size
  let ldz = p
  let nz = 1
  print("ldz:${ldz},nz:${nz}\n")
//   let ldz = z.row
//   let nz = z.col
  let z = FloatVector(p, Array<Float64>(p, { i => Float64(i+1) }))
  let c = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  let s = FloatVector(p, Array<Float64>(p, { i => Float64(0.0) }))
  unsafe { dchex(a.data, IntNative(ldr), IntNative(p), IntNative(k), IntNative(l), z.data, IntNative(ldz),
                 IntNative(nz), c.data, s.data, IntNative(job)) }
}