package fft

import numbers.Complex64
import numbers.sqrt
import linear.empty
import linear.vector
import linear.Vector
import linear.assertApproxEqual
import linear.assertApproxEqualC

/* Complex FFT */
foreign func make_cfft_plan(length: UIntNative): CPointer<Unit>
foreign func destroy_cfft_plan(plan: CPointer<Unit>): Unit
foreign func cfft_backward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func cfft_forward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func cfft_length(plan: CPointer<Unit>): UIntNative

/* Real FFT */
foreign func make_rfft_plan(length: UIntNative): CPointer<Unit>
foreign func destroy_rfft_plan(plan: CPointer<Unit>): Unit
foreign func rfft_backward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func rfft_forward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func rfft_length(plan: CPointer<Unit>): UIntNative


public class CFFTPlan {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    public init(length: Int64) {
        this.ptr = unsafe { make_cfft_plan(UIntNative(length)) }
    }

    public func getLength(): UIntNative {
        return unsafe { cfft_length(this.ptr) }
    }

    public func fftForward(data: Vector<Complex64>, fct: Float64) {
        if (data.size() != Int64(this.getLength())) {
            throw IllegalArgumentException("fftForward: unexpected length")
        }
        unsafe { cfft_forward(this.ptr, data.ptr, fct) }
    }

    public func fftBackward(data: Vector<Complex64>, fct: Float64) {
        if (data.size() != Int64(this.getLength())) {
            throw IllegalArgumentException("fftBackward: unexpected length")
        }
        unsafe { cfft_backward(this.ptr, data.ptr, fct) }
    }

    ~init() {
        unsafe { destroy_cfft_plan(ptr) }
    }
}

public class RFFTPlan {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    public init(length: Int64) {
        this.ptr = unsafe { make_rfft_plan(UIntNative(length)) }
    }

    public func getLength(): UIntNative {
        return unsafe { rfft_length(this.ptr) }
    }

    public func fftForward(data: Vector<Float64>, fct: Float64) {
        if (data.size() != Int64(this.getLength())) {
            throw IllegalArgumentException("fftForward: unexpected length")
        }
        unsafe { rfft_forward(this.ptr, data.ptr, fct) }
    }

    public func fftBackward(data: Vector<Float64>, fct: Float64) {
        if (data.size() != Int64(this.getLength())) {
            throw IllegalArgumentException("fftBackward: unexpected length")
        }
        unsafe { rfft_backward(this.ptr, data.ptr, fct) }
    }

    ~init() {
        unsafe { destroy_rfft_plan(ptr) }
    }
}

public func cfft(data: Vector<Complex64>, norm!:String = "backward"): Vector<Complex64>{
    let n = data.size()
    var fct: Float64
    if (norm == "backward") {
        fct = 1.0
    } else if (norm == "forward") {
        fct = 1.0 / Float64(n)
    } else if (norm == "ortho") {
        fct = 1.0 / sqrt(Float64(n))
    } else {
        throw IllegalArgumentException("cfft: unknown norm")
    }

    let data_copy: Vector<Complex64> = data.copy()
    let plan: CFFTPlan = CFFTPlan(n)
    plan.fftForward(data_copy, fct)
    return data_copy
}

public func icfft(data: Vector<Complex64>, norm!:String = "backward") {
    let n = data.size()
    var fct: Float64
    if (norm == "backward") {
        fct = 1.0 / Float64(n)
    } else if (norm == "forward") {
        fct = 1.0
    } else if (norm == "ortho") {
        fct = 1.0 / sqrt(Float64(n))
    } else {
        throw IllegalArgumentException("icfft: unknown norm")
    }

    let data_copy: Vector<Complex64> = data.copy()
    let plan: CFFTPlan = CFFTPlan(n)
    plan.fftBackward(data_copy, fct)
    return data_copy
}

public func rfft(data: Vector<Float64>, norm!:String = "backward"): Vector<Complex64> {
    let n = data.size()
    var fct: Float64
    if (norm == "backward") {
        fct = 1.0
    } else if (norm == "forward") {
        fct = 1.0 / Float64(n)
    } else if (norm == "ortho") {
        fct = 1.0 / sqrt(Float64(n))
    } else {
        throw IllegalArgumentException("rfft: unknown norm")
    }

    let data_copy: Vector<Float64> = data.copy()
    let plan: RFFTPlan = RFFTPlan(n)
    plan.fftForward(data_copy, fct)

    /* The result has length n // 2 + 1 */
    if (n % 2 == 0) {
        let res = empty<Complex64>(n / 2 + 1)
        res[0] = Complex64(data_copy[0], 0.0)
        for (i in 1..n/2) {
            res[i] = Complex64(data_copy[2*i-1], data_copy[2*i])
        }
        res[n/2] = Complex64(data_copy[n-1], 0.0)
        return res
    } else {
        let res = empty<Complex64>(n / 2 + 1)
        res[0] = Complex64(data_copy[0], 0.0)
        for (i in 1..n/2+1) {
            res[i] = Complex64(data_copy[2*i-1], data_copy[2*i])
        }
        return res
    }
}

public func irfft(data: Vector<Complex64>, norm!:String = "backward"): Vector<Float64> {
    // First, copy input to an array of Float64
    var data_copy: Vector<Float64>
    let n = data.size()
    if (data[n-1].imag == 0.0) {
        data_copy = empty<Float64>(2 * n - 2)
        data_copy[0] = data[0].real
        for (i in 1..n-1) {
            data_copy[2*i-1] = data[i].real
            data_copy[2*i] = data[i].imag
        }
        data_copy[2*n-3] = data[n-1].real
    } else {
        data_copy = empty<Float64>(2 * n - 1)
        data_copy[0] = data[0].real
        for (i in 1..n) {
            data_copy[2*i-1] = data[i].real
            data_copy[2*i] = data[i].imag
        }
    }

    // Let n be the length of data_copy
    let n_copy = data_copy.size()
    var fct: Float64
    if (norm == "backward") {
        fct = 1.0 / Float64(n_copy)
    } else if (norm == "forward") {
        fct = 1.0
    } else if (norm == "ortho") {
        fct = 1.0 / sqrt(Float64(n_copy))
    } else {
        throw IllegalArgumentException("irfft: unknown norm")
    }

    let plan: RFFTPlan = RFFTPlan(n_copy)
    plan.fftBackward(data_copy, fct)
    return data_copy
}

public func testFFT1() {
    let a: Vector<Complex64> = vector<Complex64>([
        Complex64(1.0, 0.0), Complex64(0.0, 1.0), Complex64(-1.0, 0.0), Complex64(0.0, -1.0)
    ])
    let b = cfft(a)
    let c = icfft(b)
    let expected_b = vector<Complex64>([
        Complex64(0.0, 0.0), Complex64(4.0, 0.0), Complex64(0.0, 0.0), Complex64(0.0, 0.0)
    ])
    assertApproxEqualC(b, expected_b)
    assertApproxEqualC(a, c)
}

public func testFFT2() {
    let a = vector<Float64>([1.0, 2.0, 3.0, 4.0, 3.0, 2.0, 1.0, 2.0])
    let b = rfft(a)
    let c = irfft(b)
    assertApproxEqual(a, c)
}

public func testFFT3() {
    let a = vector<Float64>([1.0, 2.0, 3.0, 4.0, 3.0, 2.0, 1.0])
    let b = rfft(a)
    let c = irfft(b)
    assertApproxEqual(a, c)
}

public func testFFT() {
    testFFT1()
    testFFT2()
    testFFT3()
}
