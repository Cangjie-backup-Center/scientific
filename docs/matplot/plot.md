# matplot.plot

> A Cangjie Graphics Library for Data Visualization. This is the plot part.

## Functions


| **Function** | Introduction                  |
| ------------------------------------------------------------ | ----------------------------- |
| **func save(filename: String, format: String): Bool** | Save the image with specified format. |
| **func plot(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line** | Plot y versus x as lines. |
| **func plot(y: Tensor<Float64>, line_spec!:String = ""): Line** | Plot y as lines. |
| **func plot\<T>(x: Tensor\<T>, y: Tensor\<T>, line_spec!:String = ""): Line** | Plot y versus x as lines. |
| **func plot\<T>(y: Tensor\<T>, line_spec!:String = ""): Line** | Plot y as lines. |
| **func hold(v: Bool): Unit** | |
| **func show(): Unit** | Display all open figures. |
| **func clear(): Unit** | |
| **func subplot(rows: Int64, cols: Int64, plot_id: Int64): AxesType** | Get a handle of subplot. |
| **func title(str: String): Unit** | Set a title for a figure. |
| **func xlabel(str: String): Unit** | Set the label for the x-axis. |
| **func ylabel(str: String): Unit** | Set the label for the y-axis.|
| **func xrange(start: Float64, end: Float64): Unit** | Set the x-axis range. |
| **func yrange(start: Float64, end: Float64): Unit** | Set the y-axis range.|
| **func xticks(ticks: Tensor\<Float64>): Unit** | Set the current tick locations of the x-axis.|
| **func xticklabels(ticks: Array\<String>): Unit** | Set the current tick labels of the x-axis.|
| **func yticks(ticks: Tensor\<Float64>): Unit** | Set the current tick locations of the y-axis.|
| **func yticklabels(ticks: Array\<String>): Unit** | Set the current tick labels of the y-axis.|
| **func axis(style: AxisStyle): Unit** | Build a subplot layout. |
| **func tiledlayout(rows: Int64, cols: Int64): Unit** | Build a layout of Axes. |
| **func nexttile(): AxesType** | Get the handle of next Axes. |
| **func plot(axes: AxesType, x: Tensor\<Float64>, y: Tensor\<Float64>, line_spec!:String = ""): Line** | Plot y versus x as lines in the given Axes. |
| **func plot(axes: AxesType, y: Tensor\<Float64>, line_spec!:String = ""): Line** | Plot y as lines in the given Axes.|
| **func plot\<T>(axes: AxesType, x: Tensor\<T>, y: Tensor\<T>, line_spec!:String = ""): Line** | Plot y versus x as lines in the given Axes. |
| **func plot\<T>(axes: AxesType, y: Tensor\<T>, line_spec!:String = ""): Line** | Plot y as lines in the given Axes. |
| **func title(axes: AxesType, str: String): Unit** | Set a title for a figure in the given Axes. |
| **func xlabel(axes: AxesType, str: String): Unit** | Set the label for the x-axis in the given Axes. |
| **func ylabel(axes: AxesType, str: String): Unit** | Set the label for the y-axis in the given Axes. |

## Classes
- Line

| **Method** | Introduction                  |
| ------------------------------------------------------------ | ----------------------------- |
| **func marker_indices(indices: Tensor\<Int64>)** | Set markers in the line. |
| **func color(c: String)** | Set color of line. |
| **func color(r: Float32, g: Float32, b: Float32)** | Set color of line. |
| **func line_width(line_width: Float32)** | Set width of line. |
| **func marker(c: String)** | Set style of marker. |
| **func marker(style: MarkerStyle)** | Set style of marker. |
| **func marker_size(marker_size: Float32)** | Set size of marker. |
| **func marker_color(c: String)** | Set color of marker.|
| **func marker_color(r: Float32, g: Float32, b: Float32)** | Set style of marker. |
| **func marker_face_color(c: String)** | Set color of marker face. |
| **func marker_face_color(r: Float32, g: Float32, b: Float32)** | Set color of marker face. |