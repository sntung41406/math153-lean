# `nhdsWithin_le_nhds`

**Meaning.** `nhdsWithin_le_nhds : 𝓝[s] a ≤ 𝓝 a`. In particular `𝓝[≠] a ≤ 𝓝 a`: the punctured [neighborhood filter](nhds-nhdsWithin.md) is a restriction of the ordinary one. If a property holds for all $x$ with $|x - a| < \delta$, it holds in particular for all $x$ with $0 < |x - a| < \delta$.

**Example.**
```lean
import Mathlib

open Topology

example : 𝓝[≠] (0 : ℝ) ≤ 𝓝 0 := nhdsWithin_le_nhds
```

**Use it when** you pass a limit from `𝓝 a` to `𝓝[≠] a` with [`Tendsto.mono_left`](Filter.Tendsto.mono_left.md).

**Reference.** [Mathlib documentation — `nhdsWithin_le_nhds`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/NhdsWithin.html#nhdsWithin_le_nhds)
