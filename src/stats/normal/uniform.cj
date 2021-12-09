package stats.normal

from std import util.*

func nextUniformFloat16(m: Random, start: Float16, end: Float16) {
  var r = m.nextFloat16()
  return start + r * (end - start)
}

func nextUniformFloat32(m: Random, start: Float32, end: Float32) {
  var r = m.nextFloat32()
  return start + r * (end - start)
}

func nextUniformFloat64(m: Random, start: Float64, end: Float64) {
  var r = m.nextFloat64()
  return start + r * (end - start)
}

external func testUniform() {
  var m: Random = Random()
  m.setSeed(10)
  for (i in 0..5) {
    print("nextUniformFloat16(0.0, 10.0) = ${nextUniformFloat16(m, 0.0, 10.0)}\n")
  }
  for (i in 0..5) {
    print("nextUniformFloat32(-10.0, 10.0) = ${nextUniformFloat32(m, -10.0, 10.0)}\n")
  }
  for (i in 0..5) {
    print("nextUniformFloat64(-10.0, 0) = ${nextUniformFloat64(m, -10.0, 0.0)}\n")
  }
  return 0
}