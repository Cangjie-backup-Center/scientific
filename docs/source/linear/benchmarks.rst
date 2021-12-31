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
        let ms = Float64(exectime.microseconds()) / 1000.0
        print("Dimension ${dim}, time taken: ${ms} ms\n")
    }

Numpy code:

::

    print("Multiplication of two matrices")
    dims = [100, 200, 300, 400, 500]
    for dim in dims:
        total_ms = 0.0
        repeat = 1000 if dim <= 200 else 100
        for _ in range(repeat):
            a = np.random.randn(dim, dim)
            b = np.random.randn(dim, dim)
            total_ms += timeit(lambda: np.dot(a, b), number=1) * 1000
        avg_ms = total_ms / repeat
        print("dim = %d: %.3f ms" % (dim, avg_ms))

==============  =============  ===========
Size of matrix  Cangjie (ms)   Numpy (ms)
==============  =============  ===========
100             175            1.472
200             1428           9.372
300             4717           25.093
400             9886           59.589
500             18178          122.820
==============  =============  ===========

It can be seen that the Cangjie version is much slower.


Solving linear equations
------------------------

We compare running time of solving linear equations between calling LAPACK function
from Cangjie and implementation in numpy.

Cangjie code:

::

    print("Solution of linear systems\n")
    let dims = [100, 200, 300, 400, 500]
    let job: Int64 = 0
    let repeat = 100
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let b = randn(m, dim, 0.0, 1.0)
            var ipvt = Tensor<Int64>(dim, { i => Int64(0) })
            let start = Time.now()
            dgesl(a, b, ipvt, job)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms} ms\n")
    }

Numpy code:

::

    print("Solution of a linear system")
    for dim in dims:
        total_ms = 0.0
        repeat = 100
        for _ in range(repeat):
            a = np.random.randn(dim, dim)
            b = np.random.randn(dim)
            total_ms += timeit(lambda: np.linalg.solve(a, b), number=1) * 1000
        avg_ms = total_ms / repeat
        print("dim = %d: %.3f ms" % (dim, avg_ms))

==============  =============  ==========
Size of matrix  Cangjie (ms)   Numpy (ms)
==============  =============  ==========
100             0.037          4.937
200             0.098          10.725
300             0.225          20.591
400             0.406          36.221
500             1.063          59.746
==============  =============  ==========
