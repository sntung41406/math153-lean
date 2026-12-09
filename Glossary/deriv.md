# `deriv`

**Meaning.** `deriv f : ℝ → ℝ` is the derivative function of `f`, and `deriv f a` is its value at `a`. It is defined for *every* function and every point: it equals the derivative when `f` is differentiable at `a`, and it is `0` when `f` is not. So `deriv f a = 0` alone does not tell you that `f` is differentiable at `a`.

**Example.**
```lean
import Mathlib

example : deriv (fun x : ℝ => x ^ 3) 2 = 12 := by norm_num
```

**Use it when** you compute a derivative. Many rules for `deriv`, such as the power rule, are [`simp`](simp.md) lemmas, so [`simp`](simp.md) or [`norm_num`](norm_num.md) can often compute it. Rules that need differentiability, such as the sum rule [`deriv_fun_add`](deriv_fun_add.md), take [`DifferentiableAt`](DifferentiableAt.md) hypotheses. To get `deriv f a = L` from a [`HasDerivAt`](HasDerivAt.md) proof, use [`.deriv`](HasDerivAt.differentiableAt-deriv.md).

**Reference.** [Mathlib documentation — `deriv`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Basic.html#deriv), [Mathematics in Lean — Section 12.1](https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus)
