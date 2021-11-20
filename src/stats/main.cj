// import Random.*
import stats.DiscreteDistributions.poissonSampleUInt64


func main() {
    let a = 1
    let b = 2
    // let c = add(a, b)

    // var t: Test = Test()
    // let c = R.rand_Int(0,10)
    let c = poissonSampleUInt64(3.0)

    print("${c}\n")
}