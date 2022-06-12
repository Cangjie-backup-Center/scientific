package matplot

from std import io.*
from std import ffi.c.*
from std import math.*
from std import collection.*

import numbers.Number
import linear.Vector

foreign func c_wordcloud(text: CString, black_list: CPointer<CString>, len: Int64): Unit
foreign func c_tokenize(text: CString): CPointer<CString>

public func wordcloud(text: String, black_list: Array<String>) {
    let size = black_list.size()
    var a = unsafe { malloc(UIntNative(8 * size)) }
    var b_list_ptr = CPointer<CString>(a)
    for (i in 0..size) {
        unsafe { b_list_ptr.write(i, CString(black_list[i])) }
    }
    unsafe{ c_wordcloud(CString(text), b_list_ptr, size) }
}

// public func tokenize(text: String):Array<String> {
//     let tokens = unsafe { c_tokenize(CString(text)) }
//     let res = ArrayList<String>()
//     //how wo know nums?
//     for (i in 0..nums) {
//         res.append(String(unsafe {tokens.read(i)}))
//     }
//     return res.toArray()
// }

public func testWordCloud1() {
    let path = "./tests/imgs/wordcloud/shakespeare_sonnets.txt"
    var fs: FileStream = FileStream(path)
    fs.openFile()
    var text = fs.readAllText()
    fs.close()

    wordcloud(text,[])

    save("./tests/imgs/wordcloud/wordcloud_1.svg", "svg")
    clear()
}

public func testWordCloud() {
    testWordCloud1()
}