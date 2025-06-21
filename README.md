# scientific

## Introduction

`scientific` is library for statistical analysis, linear algebra solver and
data visualization in Cangjie. We are interested in some other areas related
with scientific computing as well, which could be features we develop in the future.

## How To Build

### Prerequisites

- cmake version at least 3.15, e.g. `sudo apt install cmake`
- Fortran compiler, e.g. `sudo apt install gfortran`
- For viewing plots, make sure gnuplot is installed, e.g. `sudo apt install gnuplot`

### Build steps

- `make all` for all C dependencies.
- Add `.so` path for third-party libraries to your environment.

  ```bash
  export LD_LIBRARY_PATH={{path to scientific}}/src/thirdParty/solib:$LD_LIBRARY_PATH
  ```

- `./run.sh` for matplot++ and openBlas dependencies.
- `cjpm build` build entire module.

If the compilation is successful, the generated executable file is located at
`./target/release/bin/main`. For example, to run benchmarks on multiplication,
use

```bash
./target/release/bin/main --test mult --size 1000 --seed 1
```

## Unit tests

To run unit tests, use the same build step as above, but running
`cjpm test` at the end.

## Using `scientific` in your code

In `cjpm.toml`, add the following to `compile-option` under `[package]`:

```
-Woff unused -L{path_to_scientific}/src/thirdParty/solib/ -lcdf -lbesselj -lcjmat -lasa111 -lmt19937 -lutils -lopenblas -lcephes -lpocketfft
```

Also, add the following binary dependency at root level:

```
[target.x86_64-unknown-linux-gnu]
  [target.x86_64-unknown-linux-gnu.bin-dependencies]
    path-option = ["{path_to_scientific}/target/release/scientific"]
```

For example, if your scientific library is under `/home`, then a sample `cjpm.toml` file is as follows:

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

Then, your can import the appropriate packages under `scientific`. Below is a simple test program:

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

The following demonstrates simple plotting (make sure `gnuplot` is installed):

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

## Codebase Structure Overview

- `docs`- docs for scientific library base on [sphinx](https://www.sphinx-doc.org/en/master/).
- `src/numbers`- numeric types definitions and their hierarchy.
- `src/linear`- Tensor definition and linear algebra functions, an encapsulation of LAPACK functions.
- `src/stats`- statistical analysis functions, include random number generation, probability distribution sampling, statistical summary, etc.
- `src/special`- compute special functions, such as Bessel functions.
- `src/matplot`- data visualization, an encapsulation of matplot++.
- `src/thridParty`- all 3rd party dependency.
