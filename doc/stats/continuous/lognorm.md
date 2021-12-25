# stats.continuous

A lognormal continuous random variable.



**Notes**

----

The probability density function for `lognormal` is:
$$
f(x)=\left\{\begin{matrix}
\frac{1}{x\sqrt{2\pi }\sigma }exp\left ( - \frac{(lnx-\mu )^{2}}{2\sigma ^{2}} \right ) & x> 0\\ 
0 & x \leqslant 0
\end{matrix}\right.
$$

for a real number $x$, and $\sigma > 0$.



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                  |
| ------------------------------------------------------------ | ----------------------------- |
| **lognormalPDF(x: Float64, $\sigma$: Float64, $\mu$: Float64): Float64** | Probability density function. |
| **lognormmalSample( $\sigma$: Float64 , $\mu$: Float64): Float64** | Random variates.              |

