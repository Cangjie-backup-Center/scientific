package stats.random

import numbers.assertApproxEqual
from std import time.*

let RK_STATE_LEN = 624  
foreign func malloc(size: UIntNative): CPointer<Unit>

@c
public record mt19937_state {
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


@c
public record Random {
    var pc: CPointer<mt19937_state>

    public init() {
        var p2 = unsafe { malloc(UIntNative(4 * (RK_STATE_LEN + 1))) }
        this.pc = CPointer<mt19937_state>(p2)
        this.setSeed()
    }

    public init(s: UInt32) {
        var p2 = unsafe { malloc(UIntNative(4 * (RK_STATE_LEN + 1))) }
        this.pc = CPointer<mt19937_state>(p2)
        this.setSeed(s)
    }

    public func setSeed(s: UInt32) {
        unsafe { mt19937_seed(pc, s) }
    }

    public func setSeed() {
        var t = Time.now()
        unsafe { mt19937_seed(pc, UInt32(t.nanosecond() % 10000)) }
    }

    public func gen() {
        unsafe { mt19937_gen(pc) }
    }

    public func next64(): UInt64 {
        return unsafe { mt19937_next64(pc) }
    }

    public func next32(): UInt32 {
        return unsafe { mt19937_next32(pc) }
    }

    public func nextDouble(): Float64 {
        return unsafe { mt19937_next_double(pc) }
    }
}


public func testRandom() {
    // Test random
    print("  + testRandom\n")
    /**
    * import numpy as np
    * np.random.seed(2)
    * print(np.random.rand(10))
    */
    var m: Random = Random(2)
    let xs = [0.4359949, 0.02592623, 0.54966248, 0.43532239,
              0.4203678, 0.33033482, 0.20464863, 0.61927097,
              0.29965467, 0.26682728]
    for (i in 0..10) {
        let y: Float64 = m.nextDouble()
        assertApproxEqual(y, xs[i], atol:1e-6)
    }
}
