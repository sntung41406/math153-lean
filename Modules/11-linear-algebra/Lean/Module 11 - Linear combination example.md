# Module 11 - Linear combination example

## Statement

Prove $(5,7)$ is a linear combination of $(1,2)$ and $(1,1)$ in $\mathbb{R}^2$, specifically $2\cdot(1,2) + 3\cdot(1,1) = (5,7)$.

## Code

```lean
import Mathlib

example : (2 : ℝ) • ((1, 2) : ℝ × ℝ) + (3 : ℝ) • ((1, 1) : ℝ × ℝ) = ((5, 7) : ℝ × ℝ) := by
  norm_num [Prod.ext_iff]
```

## Walkthrough

- The goal states the exact linear combination worked out by hand: coefficients `2` and `3` applied to `(1,2)` and `(1,1)`, with [`•`](../../../Glossary/smul.md) for scalar multiplication.
- [`Prod.ext_iff`](../../../Glossary/Prod.ext_iff.md) `: p = q ↔ p.1 = q.1 ∧ p.2 = q.2` splits the pair equality into its two coordinates. [`norm_num`](../../../Glossary/norm_num.md) then unfolds the componentwise addition and scalar multiplication on `ℝ × ℝ` and checks each coordinate numerically: `2*1 + 3*1 = 5` and `2*2 + 3*1 = 7`.
- Finding the coefficients `2` and `3` in the first place is the real content — done by solving $a+b=5$, $2a+b=7$ on paper — the Lean proof just certifies that the resulting arithmetic checks out.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
