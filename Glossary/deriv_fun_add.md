# `deriv_fun_add`

**Meaning.** `deriv_fun_add (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) : deriv (fun y => f y + g y) x = deriv f x + deriv g x`. This is the sum rule. Both [differentiability](DifferentiableAt.md) hypotheses are needed. Without them the equation can be false, because [`deriv`](deriv.md) returns `0` at points where a function is not differentiable: for $|x| + x$ at $0$, the left side is $0$ but the right side is $0 + 1 = 1$.

Mathlib states the same rule as `deriv_add` for the sum `f + g` of two functions, as in Mathematics in Lean. Use `deriv_fun_add` when the function is written as `fun y => f y + g y`.

**Example.**
```lean
import Mathlib

example : deriv (fun x : ℝ => x ^ 2 + x) 1 = 3 := by
  have hf : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) 1 := by fun_prop
  have hg : DifferentiableAt ℝ (fun x : ℝ => x) 1 := by fun_prop
  rw [deriv_fun_add hf hg]
  norm_num
```

**Use it when** you split the derivative of a sum into the derivatives of its summands. Prove the two hypotheses first, often with [`fun_prop`](fun_prop.md), then [`rw`](rw.md) `[deriv_fun_add hf hg]`.

**Reference.** [Mathlib documentation — `deriv_fun_add`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Add.html#deriv_fun_add), [Mathematics in Lean — Section 12.1](https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus)
