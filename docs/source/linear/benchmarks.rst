Benchmarks
==========

Matrix multiplication
---------------------

We compare running time of matrix multiplication between implementation in Cangjie,
Python (numpy) and Julia.

Cangjie code:

::

    let m = Random(UInt32(seed))
    print("Testing multiplication with dimension ${dim} and seed ${seed}:\n")

    var total_ms = 0.0
    let A = randn(m, dim, dim, 0.0, 1.0)
    let B = randn(m, dim, dim, 0.0, 1.0)

    let start = DateTime.now()
    let X = A * B
    let exectime = Time.since(start)
    total_ms += Float64(exectime.microseconds()) / 1000.0
    print("Time taken: ${total_ms.format("3.3")} ms\n")

Numpy code:

::

    print("Multiplication of two matrices")
    dims = [1000, 2000, 3000, 4000, 5000]
    for dim in dims:
        total_ms = 0.0
        repeat = 5
        for _ in range(repeat):
            a = np.random.randn(dim, dim)
            b = np.random.randn(dim, dim)
            total_ms += timeit(lambda: np.dot(a, b), number=1) * 1000
        avg_ms = total_ms / repeat
        print("dim = %d: %.3f ms" % (dim, avg_ms))

Julia code:

::

    println("Test A * B")
    to = TimerOutput()
    # Use 100 for precompile
    dims = [100, 1000, 2000, 3000, 4000, 5000]
    for dim = dims
        println("Dimension ", dim)
        for i = 1:5
            A = randn(rng, Float64, (dim, dim))
            B = randn(rng, Float64, (dim, dim))
            @timeit to string("dim ", dim) X = A * B
        end
    end
    println(to)

==============  =============  =========== ===========
Size of matrix  Cangjie (ms)   Numpy (ms)  Julia (ms)
==============  =============  =========== ===========
1000            26.90          26.31       28.3
2000            244.25         197.98      205
3000            722.30         686.82      692
4000            1771.71        1649.79     1690
5000            3778.09        3241.65     3330
==============  =============  =========== ===========

Solving linear equations
------------------------

We compare running time of solving linear equations between implementations in
Cangjie, Python (numpy) and Julia.

Cangjie code:

::

    let m = Random(UInt32(seed))
    print("Testing solve with dimension ${dim} and seed ${seed}:\n")

    var total_ms = 0.0
    let A = randn(m, dim, dim, 0.0, 1.0)
    let B = randn(m, dim, 0.0, 1.0)

    let start = DateTime.now()
    let X = solve(A, B)
    let exectime = Time.since(start)
    total_ms += Float64(exectime.microseconds()) / 1000.0
    print("Time taken: ${total_ms.format("3.3")} ms\n")

Numpy code:

::

    print("Solution of a linear system")
    dims = [1000, 2000, 3000, 4000, 5000]
    for dim in dims:
        total_ms = 0.0
        repeat = 5
        for _ in range(repeat):
            a = np.random.randn(dim, dim)
            b = np.random.randn(dim)
            total_ms += timeit(lambda: np.linalg.solve(a, b), number=1) * 1000
        avg_ms = total_ms / repeat
        print("dim = %d: %.3f ms" % (dim, avg_ms))

Julia code:

::

    println("Test A/B")
    to = TimerOutput()
    # Use 100 for precompile
    dims = [100, 1000, 2000, 3000, 4000, 5000]
    for dim = dims
        println("Dimension ", dim)
        for i = 1:5
            A = randn(rng, Float64, (dim, dim))
            B = randn(rng, Float64, dim)
            @timeit to string("dim ", dim) X = A \ B
        end
    end
    println(to)

==============  =============  ========== ==========
Size of matrix  Cangjie (ms)   Numpy (ms) Julia (ms)
==============  =============  ========== ==========
1000            22.33          19.393     19.6
2000            112.23         114.709    128
3000            378.42         375.912    325
4000            750.88         836.911    714
5000            1372.07        1621.160   1330
==============  =============  ========== ==========
