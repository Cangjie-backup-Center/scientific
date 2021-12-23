 package linear

// foreign func dchud(r: CPointer<Float64>, ldr: IntNative, p: IntNative, x: CPointer<Float64>,
//                    z: CPointer<Float64>, ldz: IntNative, nz: IntNative, y: CPointer<Float64>, 
//                    rho: CPointer<Float64>, c: CPointer<Float64>, s: CPointer<Float64>): IntNative

// foreign func r8mat_uniform_01(m: IntNative, n: IntNative, seed:): Unit
// external func cheloskyud():Unit{
  
// }


// external func testDchud() {
//   print("\n")
//   print("----DCHUD test start----\n")
  
//   let P: Int64 = 20
//   let NZ: Int64 = 1
//   let LDR: Int64 = N
  
//   var r = Matrix(LDR, P)
//   var z = Matrix(P, NZ)
//   var x = FloatVector(P)

//   for (j in 1..=P) {
//     for (i in 1..=P) {
//       r[(i,j)] = 0.0
//     }
//   }
//   for (j in 1..=NZ) {
//     for (i in 1..=P) {
//       z[(i,j)] = 0.0
//     }
//   }
//   for (i in 1..=P) {
//     x[i-1] = Float64(i)
//   }
//   /*
//     Use DCHUD to form R, Z and RHO by adding X and Y a row at a time.
//     X is a row of the least squares matrix and Y the right hand side.
//   */
//   let seed: Int64 = 123456789
//   var pseed
//   for (i in 1..=P) {
//     unsafe { r8mat_uniform_01(1, P, seed, row) }
//     y[0] = 0.0
//     for (j in 1..=P) {
//       y[0] = y[0] + row[j-1] * x[j-1]
//     }
//     rho[0] = 0.0
//     unsafe { dchud(r, LDR, P, row, z, P, NZ, y, rho, c, s) }
//   }
  

//   for(j in 1..=NZ) {
//     for(i in 1..=P) {
//       b[i-1] = z[(i,j)]
//     }
//   }
//   job = 1

//   info = unsafe { dtrsl(r, LDR, P, b, job) }

//   for(i in 1..=P) {
//     if(i<=5 || P-5<i) {
//       print("${i},${b[i-1]}")
//     }
//     if(i = 5) {
//       print("......\n")
//     }
//   } 
//   print("\n")
//   print("----DCHUD test end----\n")

// }