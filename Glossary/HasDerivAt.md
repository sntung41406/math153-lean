# `HasDerivAt`

**Meaning.** `HasDerivAt f L a` says that the function `f` has derivative `L` at the point `a`: the difference quotient $\dfrac{f(a+h) - f(a)}{h}$ tends to $L$ as $h \to 0$. The arguments come in the order: function, derivative, point. It states both that the derivative exists and what its value is. From a proof `h` of it, [`h.differentiableAt` and `h.deriv`](HasDerivAt.differentiableAt-deriv.md) give the other two ways of talking about the derivative.

**Example.**
```lean
import Mathlib

example : HasDerivAt (fun x : ℝ => x ^ 3) 12 2 := by
  have h := hasDerivAt_pow 3 (2 : ℝ)
  norm_num at h
  exact h
```

**Use it when** you prove that a function has a specific derivative at a point. Start from a rule such as the power rule [`hasDerivAt_pow`](hasDerivAt_pow.md), then compute the value to match the goal. To see it as a limit of difference quotients, use [`hasDerivAt_iff_tendsto_slope`](hasDerivAt_iff_tendsto_slope.md).

**Reference.** [Mathlib documentation — `HasDerivAt`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Basic.html#HasDerivAt), [Mathematics in Lean — Section 12.1](https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus)
