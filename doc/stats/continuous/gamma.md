# stats.continuous

A gamma continuous random variable.



**Notes**

----

The probability density function for `gamma` is:
$$
f(x, \alpha, \beta) = \frac{\beta^\alpha x^{\alpha-1}e^{-\beta x}}
                  {\Gamma(\alpha)}
$$

for $\alpha > 0 $, $\beta > 0$, $x > 0$ , where $\Gamma$ is the gamma function



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                      |
| ------------------------------------------------------------ | --------------------------------- |
| **gammaPDF(x: Float64, alpha: Float64, beta: Float64): Float64** | Probability density function.     |
| **gammaCDF(x: Float64, alpha: Float64, beta: Float64): Float64** | Cumulative distribution function. |
| **gammaPPF(p: Float64, alpha: Float64, beta: Float64): Float64** | Percent point function            |
| **gammaSample(alpha: Float32, beta: Float32): Float32**      | Random variates.                  |

