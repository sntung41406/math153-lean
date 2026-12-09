# `hasDerivAt_pow`

**Meaning.** `hasDerivAt_pow n x : HasDerivAt (fun x => x ^ n) (↑n * x ^ (n - 1)) x`. This is the power rule: for a natural number $n \ge 1$, the function $x^n$ has derivative $n x^{n-1}$ at every point `x`. Here `↑n` is the natural number `n` viewed as a real number.

On paper the formula needs $n \ge 1$: for $n = 0$ it would read $0 \cdot x^{-1}$, which is undefined at $x = 0$. The constant function $x^0 = 1$ has derivative $0$. Lean's formula covers `n = 0` too, because `n - 1` is subtraction of natural numbers, where `0 - 1 = 0`. So for `n = 0` it gives `↑0 * x ^ 0 = 0 * 1 = 0`, the correct derivative of a constant.

**Example.**
```lean
import Mathlib

example : HasDerivAt (fun x : ℝ => x ^ 4) 4 1 := by
  have h := hasDerivAt_pow 4 (1 : ℝ)
  norm_num at h
  exact h
```

**Use it when** you prove [`HasDerivAt`](HasDerivAt.md) for a power at a specific point. The derivative comes out in the form `↑n * x ^ (n - 1)`, such as `↑4 * 1 ^ (4 - 1)`. Use [`norm_num`](norm_num.md), as `norm_num at h`, to compute it to a number before closing the goal.

**Reference.** [Mathlib documentation — `hasDerivAt_pow`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Pow.html#hasDerivAt_pow)
