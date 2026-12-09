# `nhds` (`𝓝`) and `nhdsWithin` (`𝓝[≠]`)

**Meaning.** `𝓝 a` (Lean name `nhds a`) is the **neighborhood filter** of `a`: it stands for "all $x$ close to $a$". For real numbers, a property holds for all $x$ in `𝓝 a` when there is a $\delta > 0$ such that it holds for every $x$ with $|x - a| < \delta$.

`𝓝[≠] a` is the **punctured** neighborhood filter: "all $x$ close to $a$, except $a$ itself". The property only has to hold for $x$ with $0 < |x - a| < \delta$. It is notation for `nhdsWithin a {a}ᶜ`, the neighborhoods of `a` restricted to the set of points different from `a`.

Both notations need `open Topology`. Limits use `𝓝[≠] a` for the input, because a limit ignores the value at $a$; continuity uses `𝓝 a`.

**Example.**
```lean
import Mathlib

open Topology

example : 𝓝[≠] (3 : ℝ) = nhdsWithin 3 {3}ᶜ := rfl
```

**Use it when** you write a limit or a continuity statement with [`Tendsto`](Filter.Tendsto.md). To pass from `𝓝 a` to `𝓝[≠] a`, use [`nhdsWithin_le_nhds`](nhdsWithin_le_nhds.md).

**Reference.** [Mathlib documentation — `nhds`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Defs/Filter.html#nhds), [`nhdsWithin`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/Defs/Filter.html#nhdsWithin)
