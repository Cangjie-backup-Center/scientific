package scientific

import std.io.*
import std.process.*
import std.argopt.*
import std.convert.*
import encoding.json.*

import scientific.linear.benchmarks.*
import scientific.matplot.testTCDF


func runTests(): Unit {
    // Import and run any tests here.
    // testTCDF()
}


main() {
    // Check for system arguments
    let args = Process.arguments
    let argOpt = ArgOpt(args, "", Array<String>(["size=", "seed=", "test="]))
    let test: Option<String> = argOpt.getArg("--test")
    match (test) {
        case Some(v) =>
            let size = Int64.tryParse(argOpt.getArg("--size").getOrThrow()).getOrThrow()
            let seed = Int64.tryParse(argOpt.getArg("--seed").getOrThrow()).getOrThrow()
            var time: Float64 = 0.0
            if (test == "mult") {
                time = multPerformance(size, seed)
            } else if (test == "solve") {
                time = solvePerformance(size, seed)
            } else if (test == "inv") {
                time = invPerformance(size, seed)
            } else {
                throw IllegalArgumentException("Unrecognized testname.")
            }
            println(time)
            return
        case None => ()
    }

    // Otherwise, run unit tests
    runTests()
}