package stats.random

let RK_STATE_LEN = 624  
foreign func malloc(size: UIntNative): CPointer<Unit>

@c
external record mt19937_state {
  var key: CPointer<UInt32>
  var pos: Int32

  init() {
    this.pos = 0
    var p1 = unsafe { malloc(UIntNative(4 * RK_STATE_LEN))}
    this.key = unsafe { CPointer<UInt32>(p1) }
  }
}


foreign func mt19937_seed(state: CPointer<mt19937_state>, s: UInt32): Unit
foreign func mt19937_gen(state: CPointer<mt19937_state>): Unit
foreign func mt19937_next64(state: CPointer<mt19937_state>): UInt64
foreign func mt19937_next32(state: CPointer<mt19937_state>): UInt32
foreign func mt19937_next_double(state: CPointer<mt19937_state>): Float64



// external func seed(state: CPointer<mt19937_state>, s: UInt32) {
//   unsafe { mt19937_seed(state, s) }
// }

// external func gen(state: CPointer<mt19937_state>) {
//   unsafe { mt19937_gen(state) }
// }

// external func next64(state: CPointer<mt19937_state>): UInt64 {
//   return unsafe { mt19937_next64(state) }
// }

// external func next32(state: CPointer<mt19937_state>): UInt32 {
//   return unsafe { mt19937_next32(state) }
// }

// external func nextDouble(state: CPointer<mt19937_state>): Float64 {
//   return unsafe { mt19937_next_double(state) }
// }

@c
external record Random {

  var pc: CPointer<mt19937_state>

  init() {

    var p2 = unsafe{ malloc(UIntNative(4 * (RK_STATE_LEN + 1))) }
    this.pc = unsafe{ CPointer<mt19937_state>(p2) }

  }

  func setSeed(s: UInt32) {
    unsafe { mt19937_seed(pc, s) }
  }

  func gen() {
    unsafe { mt19937_gen(pc) }
  }

  func next64(): UInt64 {
    return unsafe { mt19937_next64(pc) }
  }

  func next32(): UInt32 {
    return unsafe { mt19937_next32(pc) }
  }

  func nextDouble(): Float64 {
    return unsafe { mt19937_next_double(pc) }
  }

}


















