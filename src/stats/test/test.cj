package stats.test

foreign func gamma(t: Float64): Float64
foreign func psi(t: Float64): Float64
foreign func stdtr(t: Int32, k: Float64): Float64


main() {

    let res1 = unsafe{ psi(2.0) }
    let res2 = unsafe{ stdtr(Int32(5), -3.0) }
    let res3 = unsafe{ gamma(2.0) }
    let res4 = unsafe{ igamc(0.5, 0.25) }

    print("psi(2.0): ${res1}\n")
    print("stdtr(5, -3.0): ${res2}\n")
    print("gamma(2.0): ${res3}\n")
}

