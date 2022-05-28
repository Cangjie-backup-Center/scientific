package linear

@c
record FloatComplex {
  init(real!: Float64, imag!: Float64) {
    this.real = real
    this.imag = imag
  }

  var real: Float64
  var imag: Float64
}

foreign func creal(c: FloatComplex): Float64
foreign func cimag(c: FloatComplex): Float64
foreign func carg(c: FloatComplex): Float64
foreign func cabs(c: FloatComplex): Float64

func testComplex() {
  let c = FloatComplex(real: 1.0, imag: 2.0)
  let re = unsafe { creal(c) }
  let im = unsafe { cimag(c) }
  let arg = unsafe { carg(c) }
  let abs = unsafe { cabs(c) }
  print("real part = ${re}\n")
  print("imaginary part = ${im}\n")
  print("argument = ${arg}\n")
  print("absolute value = ${abs}\n")
}