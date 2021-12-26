# stats.continuous

A erlang continuous random variable.



**Notes**

----

The probability density function for `erlang` is:
$$
f(x)=\left\{\begin{matrix}
\frac{\beta ^{-m}x^{m-1}}{(m-1)!}e^{-\frac{x}{\beta }} & x\geqslant 0,\beta > 0\\ 
0 & x< 0
\end{matrix}\right.
$$

The mean of the Ellang distribution is $m\beta$ , the variance is $m\beta^2$ , obviously, when $m == 1$, this is the probability density function of the exponential distribution with parameter $\beta$.



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                  |
| ------------------------------------------------------------ | ----------------------------- |
| **erlangPDF(x: Float64, m: Float64, beta: Float64): Float64** | Probability density function. |
| **erlangSample(m: Float64, beta: Float64): Float64**         | Random variates.              |

