# `Filter.Tendsto.mono_left`

**Meaning.** If `h : Tendsto f l₁ l₂` and `hl : l₀ ≤ l₁`, then `h.mono_left hl : Tendsto f l₀ l₂`. Read `l₀ ≤ l₁` as "`l₀` asks about fewer inputs than `l₁`": a limit over all the inputs of `l₁` is also a limit over the inputs of `l₀`. The main use in this course is to remove the point $a$ itself: from a limit over `𝓝 a` to a limit over `𝓝[≠] a`.

**Example.**
```lean
import Mathlib

open Filter Topology

example (f : ℝ → ℝ) (L : ℝ) (h : Tendsto f (𝓝 0) (𝓝 L)) :
    Tendsto f (𝓝[≠] 0) (𝓝 L) :=
  h.mono_left nhdsWithin_le_nhds
```

**Use it when** you have a limit for all inputs near $a$ and need it only for the inputs near $a$ with $x \ne a$, as in the Module 12 limit example. The second argument is usually [`nhdsWithin_le_nhds`](nhdsWithin_le_nhds.md).

**Reference.** [Mathlib documentation — `Filter.Tendsto.mono_left`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Order/Filter/Tendsto.html#Filter.Tendsto.mono_left)
