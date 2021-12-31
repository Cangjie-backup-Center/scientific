Benchmarks
==========

Matrix multiplication
---------------------

We compare running time of matrix multiplication between implementation in Cangjie
and Python's numpy.

Cangjie code:

::

    let m = Random()
    m.setSeed(2)

    print("Multiplication of two random matrices\n")
    let dims = [100, 200, 300, 400, 500]
    for (dim in dims) {
        let a = randn(m, dim, dim, 0.0, 1.0)
        let b = randn(m, dim, dim, 0.0, 1.0)

        let start = Time.now()
        let c = matprod(a, b)
        let exectime = Time.since(start)
        let ms = Float64(exectime.microseconds()) / 1000000.0
        print("Dimension ${dim}, time taken: ${ms}\n")
    }

Numpy code:

::

    dims = [100, 200, 300, 400, 500]
    for dim in dims:
        a = np.random.randn(dim, dim)
        b = np.random.randn(dim, dim)
        %timeit c = a * b

==============  =============  ===========
Size of matrix  Cangjie (ms)   Numpy (ms)
==============  =============  ===========
100             110            0.004
200             924            0.018
300             4130           0.038
400             9582           0.389
500             18414          0.613
==============  =============  ===========

It can be seen that the Cangjie version is much slower.


Solving linear equations
------------------------

We compare running time of solving linear equations between calling LAPACK function
from Cangjie and implementation in numpy.

Cangjie code:

::

    let m = Random()
    m.setSeed(2)

    print("Solution of linear systems\n")
    let dims = [100, 200, 300, 400, 500]
    let job: Int64 = 0
    for (dim in dims) {
        let a = randn(m, dim, dim, 0.0, 1.0)
        let b = randn(m, dim, 0.0, 1.0)
        var ipvt = Tensor<Int64>(dim, { i => Int64(0) })

        let start = Time.now()
        dgesl(a, b, ipvt, job)
        let exectime = Time.since(start)
        let ms = Float64(exectime.microseconds()) / 1000000.0
        print("Dimension ${dim}, time taken: ${ms}\n")
    }

Numpy code:

::

    dims = [100, 200, 300, 400, 500]
    for dim in dims:
        a = np.random.randn(dim, dim)
        b = np.random.randn(dim, dim)
        %timeit c = np.linalg.solve(a, b)

==============  =============  ==========
Size of matrix  Cangjie (ms)   Numpy (ms)
==============  =============  ==========
100             0.037          1.39
200             0.098          3.00
300             0.225          13.9
400             0.406          23.3
500             1.063          28.1
==============  =============  ==========
