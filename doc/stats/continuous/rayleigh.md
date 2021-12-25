# stats.continuous

A rayleigh continuous random variable.



**Notes**

----

The probability density function for `rayleigh` is:
$$
f(x) = \frac{x}{\sigma ^{2} }e^{-x^{2}/2\sigma ^{2}} \ x > 0
$$

for a real number $x > 0$, and $\sigma > 0$.



**Examples**

---



**Methods**

---

| **method**                                              | introduction                  |
| ------------------------------------------------------- | ----------------------------- |
| **rayleighPDF(x: Float64, $\sigma$: Float64): Float64** | Probability density function. |
| **rayleighSample( $\sigma$: Float64 ): Float64**        | Random variates.              |

