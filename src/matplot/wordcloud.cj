package matplot

from std import io.*
from std import ffi.c.*
from std import math.*
from std import collection.*
from std import fs.*

import numbers.Number
import linear.Vector

foreign func c_wordcloud(text: CString, black_list: CPointer<CString>, len: Int64): Unit
foreign func c_tokenize(text: CString): Tokens

@c
struct Tokens{
    var tokens: CPointer<CString>
    var size: Int64
    init(tokens_: CPointer<CString>, size_: Int64) {
        tokens = tokens_
        size = size_
    }
}

public func wordcloud(text: String, black_list: Array<String>) {
    let size = black_list.size
    var a = unsafe { malloc(UIntNative(8 * size)) }
    var b_list_ptr = CPointer<CString>(a)
    for (i in 0..size) {
        unsafe { b_list_ptr.write(i, CString(black_list[i])) }
    }
    unsafe{ c_wordcloud(CString(text), b_list_ptr, size) }
}

public func tokenize(text: String): Array<String> {
    let tokens: Tokens = unsafe { c_tokenize(CString(text)) }
    let res = ArrayList<String>()
    for (i in 0..tokens.size) {
        res.append(unsafe{(tokens.tokens).read(i)}.toString())
    }
    return res.toArray()
}

// public func wordcount(text: String, black_list: Array<String>) {
//     let size = black_list.size()
//     var a = unsafe { malloc(UIntNative(8 * size)) }
//     var b_list_ptr = CPointer<CString>(a)
//     for (i in 0..size) {
//         unsafe { b_list_ptr.write(i, CString(black_list[i])) }
//     }

//     let tokens = unsafe{ c_wordcount_tokens(CString(text), b_list_ptr, size) }
//     let tokens_arrlst = ArrayList<String>()
//     let nums = unsafe{ c_wordcount_sz(CString(text), b_list_ptr, size) }
//     for (i in 0..nums) {
//         tokens_arrlst.append(unsafe{tokens.read(i)}.toString())
//     }
//     let tokens_arr = tokens_arrlst.toArray()
//     let count = vector<Int64>(unsafe{ c_wordcount_count(CString(text), b_list_ptr, size) })
//     return (tokens_arr, count)
// }

public func testWordCloud1() {
    let path = "./tests/imgs/wordcloud/shakespeare_sonnets.txt"
    var fs: File = File.openRead(path)
    var reader: StringReader = StringReader(fs)
    var text = reader.readToEnd()
    fs.close()
    var low_text = text.toAsciiLower()

    let black_path = "./tests/imgs/wordcloud/en_blacklist.txt"
    var bfs: File = File.openRead(black_path)
    var bReader: StringReader = StringReader(bfs)
    var bl_text = bReader.readToEnd()
    bfs.close()
    let bl_tokens = tokenize(bl_text)

    wordcloud(low_text, bl_tokens)
    save("./tests/imgs/wordcloud/wordcloud_1.svg", "svg")
    clear()
}

public func testWordCloud() {
    testWordCloud1()
}