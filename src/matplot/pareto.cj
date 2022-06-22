package matplot

from std import io.*
from std import ffi.c.*
from std import math.*
from std import collection.*

import numbers.Number
import linear.Vector

/* Return pointer to pair<matplot::bars*, matplot::line*>. */
foreign func c_pareto(
    y: CPointer<Float64>, y_len: Int64, 
    names: CPointer<CString>, names_len: Int64,
    p_threshold: Float64, item_threshold: Int64): CPointer<Unit>
foreign func c_pareto_y(
    y: CPointer<Float64>, y_len: Int64): CPointer<Unit>
foreign func c_pareto_y_name(
    y: CPointer<Float64>, y_len: Int64, 
    names: CPointer<CString>, names_len: Int64): CPointer<Unit>
foreign func c_pareto_y_name_p(
    y: CPointer<Float64>, y_len: Int64, 
    names: CPointer<CString>, names_len: Int64,
    p_threshold: Float64): CPointer<Unit>

func pareto(y: Vector<Float64>): Pareto {
    let size = y.size()
    let handle = unsafe { c_pareto_y(y.ptr, size) }
    return Pareto(handle)
}

func pareto(y: Vector<Float64>, names: Array<String>): Pareto {
    let y_len = y.size()
    let names_len = names.size()
    var a = unsafe { malloc(UIntNative(8 * names_len)) }
    var names_ptr = CPointer<CString>(a)
    for (i in 0..names_len) {
        unsafe { names_ptr.write(i, CString(names[i])) }
    }
    let handle = unsafe{ c_pareto_y_name(y.ptr, y_len, names_ptr, names_len) }
    return Pareto(handle)
}

func pareto(y: Vector<Float64>, names: Array<String>, p_threshold: Float64): Pareto {
    let y_len = y.size()
    let names_len = names.size()
    var a = unsafe { malloc(UIntNative(8 * names_len)) }
    var names_ptr = CPointer<CString>(a)
    for (i in 0..names_len) {
        unsafe { names_ptr.write(i, CString(names[i])) }
    }
    let handle = unsafe{ c_pareto_y_name_p(y.ptr, y_len, names_ptr, names_len, p_threshold) }
    return Pareto(handle)
}

func pareto(y: Vector<Float64>, names: Array<String>, p_threshold: Float64, item_threshold: Int64): Pareto {
    let y_len = y.size()
    let names_len = names.size()
    var a = unsafe { malloc(UIntNative(8 * names_len)) }
    var names_ptr = CPointer<CString>(a)
    for (i in 0..names_len) {
        unsafe { names_ptr.write(i, CString(names[i])) }
    }
    let handle = unsafe{ c_pareto(y.ptr, y_len, names_ptr, names_len, p_threshold, item_threshold) }
    return Pareto(handle)
}

public class Pareto {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to pair<matplot::bars*, matplot::line*>. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }
}

public func testPareto1() {
    let y = vector<Float64>([90.0, 75.0, 30.0, 60.0, 5.0, 40.0, 40.0, 5.0])

    pareto(y)
    save("./tests/imgs/pareto/pareto_1.svg", "svg")
    clear()
}

public func testPareto2() {
    let codelines = vector<Float64>([200.0, 120.0, 555.0, 608.0, 1024.0, 101.0, 57.0, 687.0])
    let coders = Array<String>(["Fred", "Ginger", "Norman", "Max", 
                                "Julia", "Wally", "Heidi", "Pat"])

    pareto(codelines, coders)
    title("Lines of Code by Programmer")

    save("./tests/imgs/pareto/pareto_2.svg", "svg")
    clear()
}

public func testPareto3() {
    let votes = vector<Float64>([35.0, 50.0, 30.0, 5.0, 80.0])
    let pies = Array<String>(["Chocolate", "Apple", "Pecan", "Cherry", "Pumpkin"])

    pareto(votes, pies, 1.0)
    ylabel("Votes")

    save("./tests/imgs/pareto/pareto_3.svg", "svg")
    clear()
}

public func testPareto(){
    // testPareto1()
    // testPareto2()
    testPareto3()
}