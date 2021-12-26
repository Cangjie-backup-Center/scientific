# stats.continuous

A beta continuous random variable.



**Notes**

----

The probability density function for `beta` is:
$$
f(x, a, b) = \frac{\Gamma(a+b) x^{a-1} (1-x)^{b-1}}
                  {\Gamma(a) \Gamma(b)}
$$

for $0 <= x <= 1$, $a > 0$, $b > 0$ , where $\Gamma$ is the gamma function



**Examples**

---



**Methods**

---

| **method**                                               | introduction                      |
| -------------------------------------------------------- | --------------------------------- |
| **betaPDF(x: Float64, a: Float64, b: Float64): Float64** | Probability density function.     |
| **betaCDF(x: Float64, a: Float64, b: Float64): Float64** | Cumulative distribution function. |
| **betaPPF(p: Float64, a: Float64, b: Float64): Float64** | Percent point function            |
| **betaSample(a: Float32, b: Float32): Float32**          | Random variates.                  |

