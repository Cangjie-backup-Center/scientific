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
100             111            1.472
200             1093           9.372
300             4005           25.093
400             9404           59.589
500             18329          122.820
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
100             0.128          4.937
200             1.045          10.725
300             3.921          20.591
400             10.624         36.221
500             24.318         59.746
==============  =============  ==========


dgesl/dgesv performance:

==============  ============= ========================== ========== ========== ==================== =================== ===========
Size of matrix  Cangjie (ms)  Cangjie (lapacke version)  Numpy (ms) Julia (ms) C linpackd interface C lapacke interface openBlas (ms)
==============  ============= ========================== ========== ========== ==================== =================== ===========
1000             340.270       125.375                   186.829     41        313.753              126.585             52.192
2000             3674.323      974.752                   1250.239    196       3390.147             971.393             328.736
3000             15043.755     3257.794                  4171.829    603       10742.520            3263.68
4000             41151.748     7681.819                  9722.714    1300      23207.895            7633.707
5000             92723.470     15238.474                 18603.503   2722      44541.29             15904.272
==============  ============= ========================== ========== ========== ==================== =================== ===========

dgesv performance (11th Gen Intel(R) Core(TM) i7-11370H @ 3.30GHz)

==============  =================  ==================
Size of matrix  Cangjie (lapacke)  Cangjie (openblas)
==============  =================  ==================
1000            189.82             106.59
2000            2066.53            494.55
3000            4777.52            1600.32
4000            12122.64           3718.22
5000            23850.63           6432.41
==============  =================  ==================

inv performance (11th Gen Intel(R) Core(TM) i7-11370H @ 3.30GHz)

==============  =================  ==================
Size of matrix  Cangjie (lapacke)  Cangjie (openblas)
==============  =================  ==================
1000            1400.84            835.92
1500            2270.74            2358.41
2000            5702.23            5507.97
2500            11029.24           4474.58
3000            19389.68           7547.63
==============  =================  ==================

dchdc performance:

==============  =============  ========== ==========
Size of matrix  Cangjie (ms)   Numpy (ms) Julia (ms)
==============  =============  ========== ==========
1000             137.705       19.688     10.002
2000             1879.354      90.010     58.268
3000             8033.227      476.813    184.280
4000             21301.467     777.430    441.641
5000             47374.876     1240.075   764.785
==============  =============  ========== ==========



dgemm performance:

==============  =============  =====================
Size of matrix  Cangjie (ms)   c blas interface(ms)
==============  =============  =====================
100             319.190        0.403    
200             2448.444       2.898    
500             38909.199      41.602   
1000            312507.786     772.572 
2000            2617898.405    6346.144
==============  =============  =====================


inv performance:

==============  =============  =====================  =====================
Size of matrix  cj_inv (ms)    scipy (ms)             julia(ms)
==============  =============  =====================  =====================
100             1.945          20.403                 0.159
200             8.613          27.080                 0.672
500             78.428         56.818                 6.461
1000            587.432        454.568                40.527
2000            6358.074       4120.232               268.428
==============  =============  =====================  =====================