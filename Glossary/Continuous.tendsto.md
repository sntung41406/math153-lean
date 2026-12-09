# `Continuous.tendsto`

**Meaning.** If `hf : Continuous f`, then `hf.tendsto a : Tendsto f (𝓝 a) (𝓝 (f a))`. A continuous function approaches its value: $f(x) \to f(a)$ as $x \to a$, for every point $a$.

**Example.**
```lean
import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => x ^ 2) (𝓝 3) (𝓝 9) := by
  have hc : Continuous (fun x : ℝ => x ^ 2) := by fun_prop
  have h := hc.tendsto 3
  norm_num at h
  exact h
```

**Use it when** you want a limit of a continuous function. The limit comes out as `f a`, for example `3 ^ 2`. Use [`norm_num`](norm_num.md), as `norm_num at h`, to compute it to a number such as `9`.

**Reference.** [Mathlib documentation — `Continuous.tendsto`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Continuous.html#Continuous.tendsto)
