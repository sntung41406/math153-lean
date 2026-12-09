# `slope`

**Meaning.** `slope f a t = (t - a)⁻¹ • (f t - f a)`. For real functions `•` is multiplication, so for $t \ne a$ this is the usual difference quotient
$$\frac{f(t) - f(a)}{t - a},$$
the slope of the line through $(a, f(a))$ and $(t, f(t))$. At $t = a$ the formula gives $0$, because Lean defines $0^{-1} = 0$. This value does not matter for derivatives: the derivative is a limit over the [punctured neighborhood filter](nhds-nhdsWithin.md) `𝓝[≠] a`, which leaves out $t = a$ (see [`hasDerivAt_iff_tendsto_slope`](hasDerivAt_iff_tendsto_slope.md)).

**Example.**
```lean
import Mathlib

example : slope (fun x : ℝ => x ^ 2) 3 5 = 8 := by norm_num [slope]
```

**Use it when** you want the difference quotient of a function as a Lean term, for example to state the derivative as its limit. Writing $t = a + h$ turns it into the quotient $\dfrac{f(a+h) - f(a)}{h}$ from the pen-and-paper definition.

**Reference.** [Mathlib documentation — `slope`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/AffineSpace/Slope.html#slope)
