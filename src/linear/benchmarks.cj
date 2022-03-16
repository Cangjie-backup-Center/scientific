package linear
from std import format.*
external func dgeslPerformance() {

    let m = Random()
    m.setSeed(2)

    print("Testing performance of dgesl:\n")
    let dims = [1000, 2000, 3000, 4000, 5000]
    let job: Int64 = 0
    let repeat = 1
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let b = randn(m, dim, 0.0, 1.0)
            var ipvt = Tensor<Int64>(dim, { i => Int64(0) })
            let start = Time.now()
            let info = dgefa(a, ipvt)
            assertEqual(info, 0)
            dgesl(a, b, ipvt, job)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")
    }
}

external func dchdcPerformance() {

    let m = Random()
    m.setSeed(29)
    
    print("Testing performance of dchdc:\n")
    let dims = [1000, 2000, 3000, 4000, 5000]
    let repeat = 1
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let at = a.transpose()
            let b = matadd(a, at)
            let neyen = scaprod(Float64(dim), eye(dim))
            let c = matadd(neyen, b)
            let start = Time.now()
            let info = dchdc(c)
            assertEqual(info, dim)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")
    }

}

external func dgemmPerformance() {

    let m = Random()
    m.setSeed(29)
    
    print("Testing performance of dgemm:\n")
    let dim = 2000
    let repeat = 1
    var total_ms = 0.0
    
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            
            let b = randn(m, dim, dim, 0.0, 1.0)
            let start = Time.now()
            //let c = cj_dgemm(a,b)
            let c = matprod(a,b)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")


}