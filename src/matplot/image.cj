package matplot

from std import ffi.c.*

import linear.Tensor
import linear.tensor

@c
record ImageInfo {
    let data: CPointer<UInt8>
    let nchannel: Int64
    let row: Int64
    let col: Int64

    public init(data: CPointer<UInt8>, nchannel: Int64, row: Int64, col: Int64) {
        this.data = data
        this.nchannel = nchannel
        this.row = row
        this.col = col
    }
}

/* Loading and displaying images */
foreign func c_imread(filename: CString): ImageInfo
foreign func c_imshow(data: CPointer<UInt8>, nchannel: Int64, row: Int64, col: Int64): Unit
foreign func c_imshow_gray(data: CPointer<UInt8>, row: Int64, col: Int64): Unit
foreign func c_imshow_file(filename: CString): Unit

public func imread(filename: String): Tensor<UInt8> {
    let info: ImageInfo = unsafe { c_imread(CString(filename)) }
    let res = tensor<UInt8>(info.data, [info.nchannel, info.row, info.col])
    return res
}

public func imshow(img: Tensor<UInt8>): Unit {
    let shape = img.shape()
    if (shape.size() != 3) {
        throw IllegalArgumentException("imshow: tensor argument must have 3 dimensions")
    }
    unsafe { c_imshow(img.ptr, shape[0], shape[1], shape[2]) }
}

public func imshow(img: Matrix<UInt8>): Unit {
    unsafe { c_imshow_gray(img.ptr, img.getRows(), img.getCols()) }
}

public func imshow(filename: String): Unit {
    unsafe { c_imshow_file(CString(filename)) }
}

public func testImageShow1() {
    let image = imread("./tests/imgs/imshow/lena_gray.tiff")
    imshow(image)
    save("./tests/imgs/imshow/imshow_1.png", "png")
    clear()
}

public func testImageShow2() {
    let image = imread("./tests/imgs/imshow/lena_color.tiff")
    imshow(image)
    save("./tests/imgs/imshow/imshow_2.png", "png")
    clear()    
}

public func testImageShow3() {
    let image = imread("./tests/imgs/imshow/lena_gray.tiff")
    let gray = image[0].asMatrix()
    let h = gray.getRows()
    let w = gray.getCols()
    var mean_density: Float64 = 0.0
    for (i in 0..h) {
        for (j in 0..w) {
            mean_density += Float64(gray[i,j])
        }
    }
    mean_density /= Float64(h * w)
    for (i in 0..h) {
        for (j in 0..w) {
            if (Float64(gray[i,j]) > mean_density) {
                gray[i,j] = 255
            } else {
                gray[i,j] = 0
            }
        }
    }
    imshow(gray)
    save("./tests/imgs/imshow/imshow_3.png", "png")
    clear()
}

public func testImageShow4() {
    imshow("./tests/imgs/imshow/lena_color.tiff")
    save("./tests/imgs/imshow/imshow_4.png", "png")
    clear()
}

public func testImageShow() {
    // testImageShow1()
    // testImageShow2()
    // testImageShow3()
    testImageShow4()
}
