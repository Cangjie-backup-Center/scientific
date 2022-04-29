// package matplot

// from std import ffi.c.*
// from std import math.*
// import numbers.Number
// import linear.Tensor
// import linear.linspace

// foreign func c_fplot(f: CFunc<(Float64) -> Float64>, start: Float64, end: Float64,
//                     line_spec: CString): CPointer<Unit>

//TODO: how to transform cangjie function to cfunc or cpp lambda?
//update: 得到吴森老师回答，没有办法，c不能调用仓颉的普通函数

// public func fplot(f: (Float64)->Float64, start: Float64, end: Float64, line_spec!:String = "") {
//     let cfunc: CFunc<(Float64) -> Float64> = {x => f(x)}
//     let handle = unsafe { c_fplot(cfunc, start, end, CString(line_spec)) }
//     return Line(handle)
// }

