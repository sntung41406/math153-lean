# `Continuous` and `ContinuousAt`

**Meaning.** `ContinuousAt f a` says that `f` is continuous at the point `a`: $f(x) \to f(a)$ as $x \to a$. It is defined as [`Tendsto`](Filter.Tendsto.md) `f (𝓝 a) (𝓝 (f a))`, with ordinary [neighborhoods](nhds-nhdsWithin.md) on both sides. `Continuous f` says that `f` is continuous at every point.

The lemma `Continuous.continuousAt` goes from the global fact to one point: if `h : Continuous f`, then `h.continuousAt : ContinuousAt f a` for every `a`.

**Example.**
```lean
import Mathlib

example : Continuous (fun x : ℝ => x ^ 2 + 1) := by fun_prop

example : ContinuousAt (fun x : ℝ => x ^ 2 + 1) 0 := by
  have h : Continuous (fun x : ℝ => x ^ 2 + 1) := by fun_prop
  exact h.continuousAt
```

**Use it when** you state that a function has no jumps. Prove `Continuous f` with [`fun_prop`](fun_prop.md), then use `h.continuousAt` for a single point, or [`h.tendsto a`](Continuous.tendsto.md) for the limit at `a`.

**Reference.** [Mathlib documentation — `Continuous`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Defs/Basic.html#Continuous), [`ContinuousAt`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Defs/Filter.html#ContinuousAt), [`Continuous.continuousAt`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Continuous.html#Continuous.continuousAt)
