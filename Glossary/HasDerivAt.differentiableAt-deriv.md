# `HasDerivAt.differentiableAt` and `HasDerivAt.deriv`

**Meaning.** If `h : HasDerivAt f L a`, then `h.differentiableAt : DifferentiableAt ℝ f a` and `h.deriv : deriv f a = L`. One [`HasDerivAt`](HasDerivAt.md) proof gives both other ways of talking about the derivative: that $f$ is [differentiable](DifferentiableAt.md) at $a$, and that [`deriv`](deriv.md) gives the value $L$ there.

**Example.**
```lean
import Mathlib

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    DifferentiableAt ℝ f a :=
  h.differentiableAt

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    deriv f a = L :=
  h.deriv
```

**Use it when** you have proved `HasDerivAt` and need a differentiability hypothesis or a value of `deriv`. The equation `deriv f a = L` from `h.deriv` is safe: `h` shows that `L` is the real derivative, not the default value `0`.

**Reference.** [Mathlib documentation — `HasDerivAt.differentiableAt`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Basic.html#HasDerivAt.differentiableAt), [`HasDerivAt.deriv`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Basic.html#HasDerivAt.deriv), [Mathematics in Lean — Section 12.1](https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus)
