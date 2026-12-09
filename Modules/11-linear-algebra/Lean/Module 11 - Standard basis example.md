# Module 11 - Standard basis example

## Statement

Prove $(1,0)$ and $(0,1)$ span $\mathbb{R}^2$: every vector $(x,y)$ is a linear combination of them. This code proves only spanning. Independence is proved in [the linear independence example](Module%2011%20-%20Linear%20independence%20example.md), and the two together make the pair a basis.

## Code

```lean
import Mathlib

example (v : ℝ × ℝ) : ∃ a b : ℝ, v = a • ((1, 0) : ℝ × ℝ) + b • ((0, 1) : ℝ × ℝ) := by
  obtain ⟨x, y⟩ := v
  refine ⟨x, y, ?_⟩
  norm_num [Prod.ext_iff]
```

## Walkthrough

- [`obtain`](../../../Glossary/obtain.md) `⟨x, y⟩ := v` breaks an arbitrary vector `v : ℝ × ℝ` into its two coordinates `x` and `y`.
- [`refine`](../../../Glossary/refine.md) `⟨x, y, ?_⟩` supplies the witnesses for the [`∃`](../../../Glossary/exists.md) — exactly the coordinates of `v` themselves, matching the pen-and-paper claim $(x,y) = x(1,0)+y(0,1)$. The `?_` is left as the remaining goal.
- [`norm_num`](../../../Glossary/norm_num.md) `[Prod.ext_iff]` checks this holds coordinatewise. [`Prod.ext_iff`](../../../Glossary/Prod.ext_iff.md) splits the pair equality into two coordinate equations, `x*1 + y*0 = x` and `x*0 + y*1 = y`, and `norm_num` checks both.
- **Why this is a basis.** This code proves only that every vector has *some* coefficients (spanning, or existence). The independence of `(1,0)` and `(0,1)` is a separate Lean proof, in [the linear independence example](Module%2011%20-%20Linear%20independence%20example.md). Together, they show that every vector in $\mathbb{R}^2$ is a linear combination of these two vectors in *exactly one* way: spanning gives existence, and independence gives uniqueness. [The nonstandard basis example](Module%2011%20-%20Nonstandard%20basis%20example.md) proves existence and uniqueness together, in one statement.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
