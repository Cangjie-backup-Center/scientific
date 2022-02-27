package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func c_save(filename: CString, format: CString): Bool

/* x and y are pointers. Return pointer to matplot::line. */
foreign func c_plot(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_hold(v: Bool): Unit
foreign func c_show(): Unit
foreign func c_clear(): Unit
/* Return pointer to matplot::axes_type. */
foreign func c_subplot(rows: Int64, cols: Int64, plot_id: Int64): CPointer<Unit>
/* line, indices are pointers. Return pointer to matplot::line. */
foreign func c_marker_indices(line: Int64, indices: Int64, indices_len: Int64): CPointer<Unit>
/* line is a pointer. Return pointer to matplot::line. */
foreign func c_color_str(line: Int64, c: CString): CPointer<Unit>
foreign func c_color_rgb(line: Int64, r: Float32, g: Float32, b: Float32): CPointer<Unit>
foreign func c_line_width(line: Int64, line_width: Float32): CPointer<Unit>
foreign func c_marker_str(line: Int64, marker: CString): CPointer<Unit>
foreign func c_marker_size(line: Int64, marker_size: Float32): CPointer<Unit>
foreign func c_marker_color_str(line: Int64, c: CString): CPointer<Unit>
foreign func c_marker_color_rgb(line: Int64, r: Float32, g: Float32, b: Float32): CPointer<Unit>
foreign func c_marker_face(line: Int64, v: Bool): CPointer<Unit>
foreign func c_marker_face_color_str(line: Int64, c: CString): CPointer<Unit>
foreign func c_marker_face_color_rgb(line: Int64, r: Float32, g: Float32, b: Float32): CPointer<Unit>

foreign func c_title(str: CString): Unit
foreign func c_xlabel(str: CString): Unit
foreign func c_ylabel(str: CString): Unit
foreign func c_xrange(start: Float64, end: Float64): Unit
foreign func c_yrange(start: Float64, end: Float64): Unit
/* ticks is a pointer to doubles. */
foreign func c_xticks(ticks: Int64, len: Int64): Unit
foreign func c_xticklabels(ticks: CPointer<CString>, len: Int64): Unit
/* ticks is a pointer to doubles. */
foreign func c_yticks(ticks: Int64, len: Int64): Unit
foreign func c_yticklabels(ticks: CPointer<CString>, len: Int64): Unit
foreign func c_axis(str: CString): Unit

foreign func c_tiledlayout(rows: Int64, cols: Int64): Unit
/* Return pointer to matplot::axes_type. */
foreign func c_nexttile(): CPointer<Unit>
/* axes is a pointer to matplot::axes_type. x and y are pointers. Return pointer to matplot::line. */
foreign func c_axes_plot(axes: Int64, x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_axes_title(axes: Int64, str: CString): Unit
foreign func c_axes_xlabel(axes: Int64, str: CString): Unit
foreign func c_axes_ylabel(axes: Int64, str: CString): Unit


external enum MarkerStyle {
    | None
    | PlusSign
    | Circle
    | Asterisk
    | Point
    | Cross
    | Square
    | Diamond
    | UpwardPointingTriangle
    | DownwardPointingTriangle
    | RightPointingTriangle
    | LeftPointingTriangle
    | Pentagram
    | Hexagram

    func toString(): String {
        return match (this) {
            case $None => "none"
            case $PlusSign => "plus_sign"
            case $Circle => "circle"
            case $Asterisk => "asterisk"
            case $Point => "point"
            case $Cross => "cross"
            case $Square => "square"
            case $Diamond => "diamond"
            case $UpwardPointingTriangle => "upward_pointing_triangle"
            case $DownwardPointingTriangle => "downward_pointing_triangle"
            case $RightPointingTriangle => "right_pointing_triangle"
            case $LeftPointingTriangle => "left_pointing_triangle"
            case $Pentagram => "pentagram"
            case $Hexagram => "hexagram"
        }
    }
}

external enum AxisStyle {
    | Equal
    | Tight
    | Square

    func toString(): String {
        return match (this) {
            case $Equal => "equal"
            case $Tight => "tight"
            case $Square => "square"
        }
    }
}

external class AxesType {
    var ptr: Int64 = 0

    /* Input is a pointer to matplot::axes_type. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }

    func box(box_ctrl: Bool) {
        unsafe { c_axes_box(this.ptr, box_ctrl) }
    }

    func grid(v: Bool) {
        unsafe { c_axes_grid(this.ptr, v) }
    }
}

external class Line {
    var ptr: Int64 = 0

    /* Input is a pointer to matplot::line. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }

    func marker_indices(indices: Tensor<Int64>) {
        if (!indices.isVector()) {
            throw IllegalArgumentException("marker_indices: input must be a vector.")
        }
        let size = indices.getSize()
        this.ptr = unsafe { c_marker_indices(this.ptr, indices.ptr, size).getAddress() }
        return this
    }

    func color(c: String) {
        this.ptr = unsafe { c_color_str(this.ptr, CString(c)).getAddress() }
        return this
    }

    func color(r: Float32, g: Float32, b: Float32) {
        this.ptr = unsafe { c_color_rgb(this.ptr, r, g, b).getAddress() }
        return this
    }
    
    func line_width(line_width: Float32) {
        this.ptr = unsafe { c_line_width(this.ptr, line_width).getAddress() }
        return this
    }

    func marker(c: String) {
        this.ptr = unsafe { c_marker_str(this.ptr, CString(c)).getAddress() }
        return this
    }
    
    func marker(style: MarkerStyle) {
        return this.marker(style.toString())
    }
    
    func marker_size(marker_size: Float32) {
        this.ptr = unsafe { c_marker_size(this.ptr, marker_size).getAddress() }
        return this
    }

    func marker_color(c: String) {
        this.ptr = unsafe { c_marker_color_str(this.ptr, CString(c)).getAddress() }
        return this
    }

    func marker_color(r: Float32, g: Float32, b: Float32) {
        this.ptr = unsafe { c_marker_color_rgb(this.ptr, r, g, b).getAddress() }
        return this
    }

    func marker_face(v: Bool) {
        this.ptr = unsafe { c_marker_face(this.ptr, v).getAddress() }
    }

    func marker_face_color(c: String) {
        this.ptr = unsafe { c_marker_face_color_str(this.ptr, CString(c)).getAddress() }
        return this
    }

    func marker_face_color(r: Float32, g: Float32, b: Float32) {
        this.ptr = unsafe { c_marker_face_color_rgb(this.ptr, r, g, b).getAddress() }
        return this
    }
}

external func save(filename: String, format: String): Bool {
    return unsafe { c_save(CString(filename), CString(format)) }
}

external func plot(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!(x.isVector() && y.isVector() && x.getSize() == y.getSize())) {
        throw IllegalArgumentException("plot: input are not vectors of the same size.")
    }
    let size = x.getSize()
    let handle = unsafe { c_plot(x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

external func plot(y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!y.isVector()) {
        throw IllegalArgumentException("plot: input must be a vector.")
    }
    let size = y.getSize()
    let x = Tensor<Float64>(size, {i => Float64(i+1)})
    return plot(x, y, line_spec:line_spec)
}

external func plot<T>(x: Tensor<T>, y: Tensor<T>, line_spec!:String = ""): Line where T <: Number<T> {
    let x2 = x.toFloat64()
    let y2 = y.toFloat64()
    return plot(x2, y2, line_spec:line_spec)
}

external func plot<T>(y: Tensor<T>, line_spec!:String = ""): Line where T <: Number<T> {
    let y2 = y.toFloat64()
    return plot(y2, line_spec:line_spec)
}

external func hold(v: Bool): Unit {
    unsafe { c_hold(v) }
}

external func show(): Unit {
    unsafe { c_show() }
}

external func clear(): Unit {
    unsafe { c_clear() }
    // Additionally clear hold, tiled layout, title, xlabel and ylabel
    hold(false)
    tiledlayout(1, 1)
    nexttile()
    title("")
    xlabel("")
    ylabel("")
}

external func subplot(rows: Int64, cols: Int64, plot_id: Int64): AxesType {
    let handle = unsafe { c_subplot(rows, cols, plot_id) }
    return AxesType(handle)
}

external func title(str: String): Unit {
    unsafe { c_title(CString(str)) }
}

external func xlabel(str: String): Unit {
    unsafe { c_xlabel(CString(str)) }
}

external func ylabel(str: String): Unit {
    unsafe { c_ylabel(CString(str)) }
}

external func xrange(start: Float64, end: Float64): Unit {
    unsafe { c_xrange(start, end) }
}

external func yrange(start: Float64, end: Float64): Unit {
    unsafe { c_yrange(start, end) }
}

external func xticks(ticks: Tensor<Float64>): Unit {
    if (!ticks.isVector()) {
        throw IllegalArgumentException("xticks: input must be a vector.")
    }
    let size = ticks.getSize()
    unsafe { c_xticks(ticks.ptr, size) }
}

external func xticklabels(ticks: Array<String>): Unit {
    let size = ticks.size()
    var a = unsafe { malloc(UIntNative(8 * size)) }
    var ptr = CPointer<CString>(a)
    for (i in 0..size) {
        unsafe { ptr.write(i, CString(ticks[i])) }
    }
    unsafe { c_xticklabels(ptr, size) }
}

external func yticks(ticks: Tensor<Float64>): Unit {
    if (!ticks.isVector()) {
        throw IllegalArgumentException("yticks: input must be a vector.")
    }
    let size = ticks.getSize()
    unsafe { c_yticks(ticks.ptr, size) }
}

external func yticklabels(ticks: Array<String>): Unit {
    let size = ticks.size()
    var a = unsafe { malloc(UIntNative(8 * size)) }
    var ptr = CPointer<CString>(a)
    for (i in 0..size) {
        unsafe { ptr.write(i, CString(ticks[i])) }
    }
    unsafe { c_yticklabels(ptr, size) }
}

external func axis(style: AxisStyle): Unit {
    unsafe { c_axis(CString(style.toString())) }
}

external func tiledlayout(rows: Int64, cols: Int64): Unit {
    unsafe { c_tiledlayout(rows, cols) }
}

external func nexttile(): AxesType {
    let handle = unsafe { c_nexttile() }
    return AxesType(handle)
}

external func plot(axes: AxesType, x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!(x.isVector() && y.isVector() && x.getSize() == y.getSize())) {
        throw IllegalArgumentException("plot: input are not vectors of the same size.")
    }
    let size = x.getSize()
    let handle = unsafe { c_axes_plot(axes.ptr, x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

external func plot(axes: AxesType, y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!y.isVector()) {
        throw IllegalArgumentException("plot: input must be a vector.")
    }
    let size = y.getSize()
    let x = Tensor<Float64>(size, {i => Float64(i+1)})
    return plot(axes, x, y, line_spec:line_spec)
}

external func plot<T>(axes: AxesType, x: Tensor<T>, y: Tensor<T>, line_spec!:String = ""): Line where T <: Number<T> {
    let x2 = x.toFloat64()
    let y2 = y.toFloat64()
    return plot(axes, x2, y2, line_spec:line_spec)
}

external func plot<T>(axes: AxesType, y: Tensor<T>, line_spec!:String = ""): Line where T <: Number<T> {
    let y2 = y.toFloat64()
    return plot(axes, y2, line_spec:line_spec)
}

external func title(axes: AxesType, str: String): Unit {
    unsafe { c_axes_title(axes.ptr, CString(str)) }
}

external func xlabel(axes: AxesType, str: String): Unit {
    unsafe { c_axes_xlabel(axes.ptr, CString(str)) }
}

external func ylabel(axes: AxesType, str: String): Unit {
    unsafe { c_axes_ylabel(axes.ptr, CString(str)) }
}

external func testPlot1() {
    print("    - testPlot1\n")
    let x = linspace<Float64>(0.0, 2.0 * PI64)
    let y = x.apply(sin)
    plot(x, y, line_spec:"-o")
    hold(true)
    plot(x, y.apply({y => -y}), line_spec:"--xr")
    plot(x, x.apply({x => x / PI64 - 1.0}), line_spec:"-:gs")
    plot(Tensor<Float64>.fromList([1.0, 0.7, 0.4, 0.0, -0.4, -0.7, -1.0]), line_spec:"k")
    save("./tests/imgs/line_plot/plot_1.svg", "svg")
    clear()
}

external func testPlot2() {
    print("    - testPlot2\n")
    let y = [
        Tensor<Float64>.fromList([16.0, 5.0, 9.0, 4.0]),
        Tensor<Float64>.fromList([2.0, 11.0, 7.0, 14.0]),
        Tensor<Float64>.fromList([3.0, 10.0, 6.0, 15.0]),
        Tensor<Float64>.fromList([13.0, 8.0, 12.0, 1.0])
    ]
    plot(y[0])
    hold(true)
    plot(y[1])
    plot(y[2])
    plot(y[3])
    save("./tests/imgs/line_plot/plot_2.svg", "svg")
    clear()
}

external func testPlot3() {
    print("    - testPlot3\n")
    let x = linspace<Float64>(0.0, 2.0 * PI64)
    let y1 = x.apply(sin)
    let y2 = x.apply({x => sin(x - 0.25)})
    let y3 = x.apply({x => sin(x - 0.5)})
    plot(x, y1)
    hold(true)
    plot(x, y2, line_spec:"--")
    plot(x, y3, line_spec:":")
    save("./tests/imgs/line_plot/plot_3.svg", "svg")
    clear()
}

external func testPlot4() {
    print("    - testPlot4\n")
    let x = linspace<Float64>(0.0, 2.0 * PI64)
    let y1 = x.apply(sin)
    let y2 = x.apply({x => sin(x - 0.25)})
    let y3 = x.apply({x => sin(x - 0.5)})
    plot(x, y1, line_spec:"g")
    hold(true)
    plot(x, y2, line_spec:"b--o")
    plot(x, y3, line_spec:"c*")
    save("./tests/imgs/line_plot/plot_4.svg", "svg")
    clear()
}

external func testPlot5() {
    print("    - testPlot5\n")
    let x = linspace<Float64>(0.0, 10.0)
    let y = x.apply(sin)
    plot(x, y, line_spec:"-o").marker_indices(Tensor<Int64>.fromList(
        [0, 5, 10, 15, 20, 25, 30, 35, 40, 45,
         50, 55, 60, 65, 70, 75, 80, 85, 90, 95]))
    save("./tests/imgs/line_plot/plot_5.svg", "svg")
    clear()
}

external func testPlot6() {
    print("    - testPlot6\n")
    let x = linspace<Float64>(-PI64, PI64, num:20)
    let y = x.apply({x => tan(sin(x)) - sin(tan(x))})
    var line = plot(x, y, line_spec:"--gs").line_width(2.0).marker_size(10.0).marker_color("b").marker_face_color(0.5, 0.5, 0.5)
    save("./tests/imgs/line_plot/plot_6.svg", "svg")
    clear()
}

external func testPlot7() {
    print("    - testPlot7\n")
    let x = linspace<Float64>(0.0, 10.0, num:150)
    let y = x.apply({x => cos(5.0 * x)})
    plot(x, y).color(0.0, 0.7, 0.9)
    title("2-D Line Plot")
    xlabel("x")
    ylabel("cos(5x)")
    save("./tests/imgs/line_plot/plot_7.svg", "svg")
    clear()
}

external func testPlot8() {
    print("    - testPlot8\n")
    let x = linspace<Float64>(0.0, 180.0, num:7)
    let y = Tensor<Float64>.fromList([0.8, 0.9, 0.1, 0.9, 0.6, 0.1, 0.3])
    plot(x, y)
    title("Time Plot")
    xlabel("Time")
    yrange(0.0, 1.0)
    xticks(Tensor<Float64>.fromList([0.0, 30.0, 60.0, 90.0, 120.0, 150.0, 180.0]))
    xticklabels(Array<String>(["00:00s", "00:30", "01:00", "01:30", "02:00", "02:30", "03:00"]))
    save("./tests/imgs/line_plot/plot_8.svg", "svg")
    clear()
}

external func testPlot9() {
    print("    - testPlot9\n")
    let x = linspace<Float64>(0.0, 3.0)
    let y1 = x.apply({x => sin(5.0 * x)})
    let y2 = x.apply({x => sin(15.0 * x)})

    tiledlayout(2, 1)
    let ax1 = nexttile()
    plot(ax1, x, y1)
    title(ax1, "Top Plot")
    ylabel(ax1, "sin(5x)")

    let ax2 = nexttile()
    plot(ax2, x, y2)
    title(ax2, "Bottom Plot")
    ylabel(ax2, "sin(15x)")
    save("./tests/imgs/line_plot/plot_9.svg", "svg")
    clear()
}

external func testPlot10() {
    print("    - testPlot10\n")
    let x = linspace<Float64>(-2.0 * PI64, 3.0)
    let y1 = x.apply(sin)
    let y2 = x.apply(cos)

    let line1 = plot(x, y1)
    hold(true)
    let line2 = plot(x, y2)
    line1.line_width(2.0)
    line2.marker(MarkerStyle.Asterisk)
    save("./tests/imgs/line_plot/plot_10.svg", "svg")
    clear()
}

external func testPlot11() {
    print("    - testPlot11\n")
    let r: Float64 = 2.0
    let xc: Float64 = 4.0
    let yc: Float64 = 3.0
    let theta = linspace<Float64>(0.0, 2.0 * PI64)
    let x = theta.apply({theta => r * cos(theta) + xc})
    let y = theta.apply({theta => r * sin(theta) + yc})
    plot(x, y)
    axis(Equal)
    save("./tests/imgs/line_plot/plot_11.svg", "svg")
    clear()
}

external func testPlot12() {
    print("    - testPlot12\n")
    let y = Tensor<Int32>.fromList([2, 4, 7, 7, 6, 3, 9, 7, 3, 5])
    plot(y)
    save("./tests/imgs/line_plot/plot_12.svg", "svg")
    clear()
}

external func testPlot() {
    print("  + testPlot\n")
    testPlot1()
    testPlot2()
    testPlot3()
    testPlot4()
    testPlot5()
    testPlot6()
    testPlot7()
    testPlot8()
    testPlot9()
    testPlot10()
    testPlot11()
    testPlot12()
}