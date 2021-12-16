package stats.continuous

from std import time.*
import stats.random.*
import stats.utils.*


/**
*这个或许直接可以用nextDouble替代？
*/
external func uniformSample(): Float64 {

  var r: Random = Random()
  var seed:UInt32 = UInt32(Time.now().nanosecond())
  r.setSeed(seed)
  return Float64(r.next32()) / 4294967295.0

}


/**
* Random暂时没有nextFloat16()和nextFloat32()方法
*/
// external func nextUniformFloat16(m: Random, start: Float16, end: Float16) {
//   var r = m.nextFloat16()
//   return start + r * (end - start)
// }

// external func nextUniformFloat32(m: Random, start: Float32, end: Float32) {
//   var r = m.nextFloat32()
//   return start + r * (end - start)
// }
external func nextUniformFloat64(m: Random, start: Float64, end: Float64) {
  var r = m.nextDouble()
  return start + r * (end - start)
}

// func testUniform() {
//   //Uniform分布的密度函数测试
//   print("uniformPDF test:\n")
//   print("rayleigh(1) pdf in python: 0.6065306597126334,    in cangjie: ${rayleighPDF(1.0, 1.0)}\n")
//   print("rayleigh(2) pdf in python: 0.2706705664732254,    in cangjie: ${rayleighPDF(1.0, 2.0)}\n")
//   print("rayleigh(3) pdf in python: 0.03332698961472693,   in cangjie: ${rayleighPDF(1.0, 3.0)}\n")
//   print("rayleigh(4) pdf in python: 0.0013418505116100476, in cangjie: ${rayleighPDF(1.0, 4.0)}\n")
//   print("rayleigh(5) pdf in python: 1.863326586039334e-05, in cangjie: ${rayleighPDF(1.0, 5.0)}\n")
// }

