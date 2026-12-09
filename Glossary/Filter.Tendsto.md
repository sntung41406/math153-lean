# `Filter.Tendsto`

**Meaning.** `Tendsto f l₁ l₂` says that as the input of `f` moves through `l₁`, the output moves through `l₂`. With [neighborhood filters](nhds-nhdsWithin.md) (`𝓝` and `𝓝[≠]`), `Tendsto f (𝓝[≠] a) (𝓝 L)` is the limit "$f(x) \to L$ as $x \to a$": for every $\varepsilon > 0$ there is $\delta > 0$ with $|f(x) - L| < \varepsilon$ whenever $0 < |x - a| < \delta$. With `𝓝 a` in place of `𝓝[≠] a`, the input $x = a$ is allowed too. Write `open Filter` to use the short name `Tendsto`.

**Example.**
```lean
import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => 3 * x) (𝓝 2) (𝓝 6) := by
  have hc : Continuous (fun x : ℝ => 3 * x) := by fun_prop
  have h := hc.tendsto 2
  norm_num at h
  exact h
```

**Use it when** you state or use a limit. For a continuous function, [`Continuous.tendsto`](Continuous.tendsto.md) gives the limit at any point directly, as in the example.

**Reference.** [Mathlib documentation — `Filter.Tendsto`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Order/Filter/Defs.html#Filter.Tendsto)
