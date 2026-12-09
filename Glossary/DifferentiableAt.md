# `DifferentiableAt`

**Meaning.** `DifferentiableAt ℝ f a` says that `f` is differentiable at the point `a`: it has *some* derivative there, without saying which. The `ℝ` says that we mean differentiable as a function of a real variable; Mathlib also has complex differentiability, which is a different notion.

**Example.**
```lean
import Mathlib

example : DifferentiableAt ℝ (fun x : ℝ => x ^ 3 + x) 1 := by fun_prop
```

**Use it when** a rule needs a differentiability hypothesis, such as the sum rule [`deriv_fun_add`](deriv_fun_add.md). Prove it with [`fun_prop`](fun_prop.md), or from a [`HasDerivAt`](HasDerivAt.md) proof with [`.differentiableAt`](HasDerivAt.differentiableAt-deriv.md).

**Reference.** [Mathlib documentation — `DifferentiableAt`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/FDeriv/Defs.html#DifferentiableAt), [Mathematics in Lean — Section 12.1](https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus)
