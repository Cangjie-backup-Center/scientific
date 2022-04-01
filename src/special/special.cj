package special

from std import math.*
// from std import util.*

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func rjbesl(x: Float64, alpha: Float64, nb: IntNative, b: CPointer<Float64>,
                    ncalc: CPointer<IntNative>): Unit

/*
 * BesselJ function.
 */
func besselJ(x: Float64, n: Int64): Float64 {
  var p1 = unsafe { malloc(4) }
  var ncalc = unsafe { CPointer<IntNative>(p1) }

  var p2 = unsafe { malloc(UIntNative(8*(n+1))) }
  var pb = unsafe { CPointer<Float64>(p2) }

  unsafe { rjbesl(x, 0.0, IntNative(n)+1, pb, ncalc) }
  let ncalcVal = unsafe { ncalc.read() }
  if (ncalcVal < 0) {
    throw IllegalArgumentException("besselJ: argument out of range")
  }
  if (ncalcVal < IntNative(n)) {
    throw IllegalArgumentException("besselJ: insufficient accuracy of result")
  }

  let pb_last = unsafe { pb + n }
  let b = unsafe { pb_last.read() }
  return b
}

func testSpecial() {
  /* n = 0 */
  print("besselJ(0.0, 0) = ${besselJ(0.0, 0)}\n")
  print("besselJ(1.0, 0) = ${besselJ(1.0, 0)}\n")
  print("besselJ(2.0, 0) = ${besselJ(2.0, 0)}\n")
  print("besselJ(3.0, 0) = ${besselJ(3.0, 0)}\n")

  /* n = 1 */
  print("besselJ(0.0, 1) = ${besselJ(0.0, 1)}\n")
  print("besselJ(1.0, 1) = ${besselJ(1.0, 1)}\n")
  print("besselJ(2.0, 1) = ${besselJ(2.0, 1)}\n")
  print("besselJ(3.0, 1) = ${besselJ(3.0, 1)}\n")

  /* n = 2 */
  print("besselJ(0.0, 2) = ${besselJ(0.0, 2)}\n")
  print("besselJ(1.0, 2) = ${besselJ(1.0, 2)}\n")
  print("besselJ(2.0, 2) = ${besselJ(2.0, 2)}\n")
  print("besselJ(3.0, 2) = ${besselJ(3.0, 2)}\n")

  /* n = 3 */
  print("besselJ(0.0, 3) = ${besselJ(0.0, 3)}\n")
  print("besselJ(1.0, 3) = ${besselJ(1.0, 3)}\n")
  print("besselJ(2.0, 3) = ${besselJ(2.0, 3)}\n")
  print("besselJ(3.0, 3) = ${besselJ(3.0, 3)}\n")
}
