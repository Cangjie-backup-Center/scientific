# scientific

## 简介

`scientific` 是仓颉编程语言中用于统计分析、线性代数求解和数据可视化的库。
我们也对科学计算相关的其他领域感兴趣，这些可能成为未来开发的功能。

## 构建指南

### 前提条件

- cmake 版本至少为 3.15，例如 `sudo apt install cmake`
- Fortran 编译器，例如 `sudo apt install gfortran`
- 如需查看图表，请确保安装 gnuplot，例如 `sudo apt install gnuplot`

### 构建步骤

- `make all` 编译所有 C 依赖项
- 将第三方库的 `.so` 路径添加到环境变量中

  ```bash
  export LD_LIBRARY_PATH={{path to scientific}}/src/thirdParty/solib:$LD_LIBRARY_PATH
  ```

- `./run.sh` 安装 matplot++ 和 openBlas 依赖
- `cjpm build` 构建整个模块

如果编译成功，生成的可执行文件位于 `./target/release/bin/main`。例如，要运行乘法基准测试，请使用：

```bash
./target/release/bin/main --test mult --size 1000 --seed 1
```

## 单元测试

运行单元测试时使用相同的构建步骤，但最后执行 `cjpm test`。

## 在代码中使用 `scientific` 库

在 `cjpm.toml` 文件中，在 `[package]` 下的 `compile-option` 添加以下内容：

```
-Woff unused -L{path_to_scientific}/src/thirdParty/solib/ -lcdf -lbesselj -lcjmat -lasa111 -lmt19937 -lutils -lopenblas -lcephes -lpocketfft"
```

同时，在根级别添加以下二进制依赖：

```
[target.x86_64-unknown-linux-gnu]
  [target.x86_64-unknown-linux-gnu.bin-dependencies]
    path-option = ["{path_to_scientific}/target/release/scientific"]
```

例如，如果您的 scientific 库位于 `/home` 下，则示例 `cjpm.toml` 文件如下：

```toml
[package]
  cjc-version = "0.60.5"
  name = "test"
  description = "nothing here"
  version = "1.0.0"
  target-dir = ""
  src-dir = ""
  output-type = "executable"
  compile-option = "-Woff unused -L/home/scientific/src/thirdParty/solib/ -lcdf -lbesselj -lcjmat -lasa111 -lmt19937 -lutils -lopenblas -lcephes -lpocketfft"
  override-compile-option = ""
  link-option = ""
  package-configuration = {}

[target.x86_64-unknown-linux-gnu]
  [target.x86_64-unknown-linux-gnu.bin-dependencies]
    path-option = ["/home/scientific/target/release/scientific"]
```

然后，您可以导入 `scientific` 下的相应包。以下是一个简单的测试程序：

```cangjie
package test

import scientific.linear.*

main(): Int64 {
    var a1: Vector<Float32> = empty(10)
    println(a1.dtype())
    println(a1.size())
    return 0
}
```

以下演示简单的绘图功能（确保已安装 `gnuplot`）：

```cangjie
package test

import std.math.*
import scientific.linear.*
import scientific.matplot.*

main(): Int64 {
    let x = linspace<Float64>(0.0, 2.0 * Float64.getPI())
    let y = x.apply({t => sin(t)})
    plot(x, y, line_spec:"-o")
    show()
    return 0
}
```

## 代码库结构概览

- `docs` - 基于 [sphinx](https://www.sphinx-doc.org/en/master/) 的库文档
- `src/numbers` - 数值类型定义及其层次结构
- `src/linear` - 张量定义和线性代数函数，封装了 LAPACK 函数
- `src/stats` - 统计分析函数，包括随机数生成、概率分布抽样、统计摘要等
- `src/special` - 特殊函数计算，如贝塞尔函数
- `src/matplot` - 数据可视化，封装了 matplot++
- `src/thridParty` - 所有第三方依赖项