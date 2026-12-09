# `hasDerivAt_iff_tendsto_slope`

**Meaning.** `hasDerivAt_iff_tendsto_slope : HasDerivAt f L a ↔ Tendsto (slope f a) (𝓝[≠] a) (𝓝 L)`. A function has derivative `L` at `a` exactly when its difference quotient [`slope f a t`](slope.md) tends to `L` as $t \to a$ with $t \ne a$. This is the pen-and-paper definition of the derivative, written with the [punctured neighborhood filter](nhds-nhdsWithin.md) `𝓝[≠] a` from limits.

**Example.**
```lean
import Mathlib

open Filter Topology

example (f : ℝ → ℝ) (a L : ℝ) (h : HasDerivAt f L a) :
    Tendsto (slope f a) (𝓝[≠] a) (𝓝 L) :=
  hasDerivAt_iff_tendsto_slope.mp h
```

**Use it when** you want to see a [`HasDerivAt`](HasDerivAt.md) fact as a limit of difference quotients, or prove one from such a limit. Use [`.mp`](iff.md) for the direction from the derivative to the limit, and `.mpr` for the other direction.

**Reference.** [Mathlib documentation — `hasDerivAt_iff_tendsto_slope`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Slope.html#hasDerivAt_iff_tendsto_slope)
