package fft

import numbers.Complex64
import numbers.sqrt
import linear.vector
import linear.Vector

foreign func make_cfft_plan(length: UIntNative): CPointer<Unit>
foreign func destroy_cfft_plan(plan: CPointer<Unit>): Unit
foreign func cfft_backward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func cfft_forward(plan: CPointer<Unit>, data: CPointer<Float64>, fct: Float64): Int64
foreign func cfft_length(plan: CPointer<Unit>): UIntNative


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
            throw IllegalArgumentException("CFFTPlan: unexpected length")
        }
        unsafe { cfft_forward(this.ptr, data.ptr, fct) }
    }

    public func fftBackward(data: Vector<Complex64>, fct: Float64) {
        if (data.size() != Int64(this.getLength())) {
            throw IllegalArgumentException("CFFTPlan: unexpected length")
        }
        unsafe { cfft_backward(this.ptr, data.ptr, fct) }
    }

    ~init() {
        unsafe { destroy_cfft_plan(ptr) }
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
        throw IllegalArgumentException("fft: unknown norm")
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
        throw IllegalArgumentException("ifft: unknown norm")
    }

    let data_copy: Vector<Complex64> = data.copy()
    let plan: CFFTPlan = CFFTPlan(n)
    plan.fftBackward(data_copy, fct)
    return data_copy
}

public func testFFT1() {
    // let a: Vector<Complex64> = vector<Complex64>(4, {i => Complex64(Float64(i), 0.0)})
    let a: Vector<Complex64> = vector<Complex64>([
        Complex64(1.0, 0.0), Complex64(0.0, 1.0), Complex64(-1.0, 0.0), Complex64(0.0, -1.0)
    ])
    let b = cfft(a)
    let c = icfft(b)
    println(b)
    println(c)
}

public func testFFT() {
    testFFT1()
}
