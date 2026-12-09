# Module 12 - Limit example

## Statement

Prove $2x+1 \to 7$ as $x \to 3$, where $x$ approaches $3$ without being equal to $3$.

## Code

```lean
import Mathlib

open Filter Topology

example : Tendsto (fun x : ℝ => 2 * x + 1) (𝓝[≠] 3) (𝓝 7) := by
  have hcont : Continuous (fun x : ℝ => 2 * x + 1) := by fun_prop
  have h := hcont.tendsto 3
  norm_num at h
  exact h.mono_left nhdsWithin_le_nhds
```

## Walkthrough

- `open Filter Topology` lets us write `Tendsto` instead of `Filter.Tendsto`, and turns on the notation `𝓝` and `𝓝[≠]`.
- The goal [`Tendsto`](../../../Glossary/Filter.Tendsto.md) `f (𝓝[≠] 3) (𝓝 7)` is Lean's form of "$f(x) \to 7$ as $x \to 3$". The input [neighborhood filter](../../../Glossary/nhds-nhdsWithin.md) `𝓝[≠] 3` means "$x$ close to $3$, with $x \ne 3$", the punctured interval $0 < |x-3| < \delta$ from the definition. The output filter `𝓝 7` means "close to $7$".
- The hand proof constructs $\delta = \varepsilon/2$. The Lean proof instead uses continuity, which the main note introduces in the next subsection. `hcont` states that $f(x) = 2x+1$ is [`Continuous`](../../../Glossary/Continuous-ContinuousAt.md) (continuous at every point), and [`fun_prop`](../../../Glossary/fun_prop.md) proves it: $f$ is built from the identity, constants, multiplication and addition, which all preserve continuity. The continuity example explains `fun_prop` in more detail.
- [`hcont.tendsto 3`](../../../Glossary/Continuous.tendsto.md) is the fact that a continuous function approaches its value at the point: `h : Tendsto f (𝓝 3) (𝓝 (f 3))`. Here [`norm_num`](../../../Glossary/norm_num.md), used as `norm_num at h`, computes `f 3 = 2 * 3 + 1` to `7`. Now `h` says $f(x) \to 7$ as $x \to 3$, but over *all* $x$ near $3$, including $x = 3$ itself.
- The goal asks about fewer inputs: only $x \ne 3$. A statement about all $x$ near $3$ is in particular true for the $x \ne 3$ near $3$. In Lean, [`nhdsWithin_le_nhds`](../../../Glossary/nhdsWithin_le_nhds.md) records that `𝓝[≠] 3` is a restriction of `𝓝 3`, and [`h.mono_left`](../../../Glossary/Filter.Tendsto.mono_left.md) uses it to restrict the inputs of `h`. [`exact`](../../../Glossary/exact.md) closes the goal with the result.

## Back-link

- [Module 12 – Differential Calculus](../12-Differential%20Calculus.md)
