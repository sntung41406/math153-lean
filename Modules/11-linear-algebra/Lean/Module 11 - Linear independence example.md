# Module 11 - Linear independence example

## Statement

Prove $(1,0)$ and $(0,1)$ are linearly independent in $\mathbb{R}^2$, but $(1,2)$ and $(2,4)$ are not.

## Code

```lean
import Mathlib

example {a b : ℝ} (h : a • ((1, 0) : ℝ × ℝ) + b • ((0, 1) : ℝ × ℝ) = (0, 0)) :
    a = 0 ∧ b = 0 := by
  simpa [Prod.ext_iff] using h

example : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧
    a • ((1, 2) : ℝ × ℝ) + b • ((2, 4) : ℝ × ℝ) = (0, 0) := by
  refine ⟨2, -1, Or.inl (by norm_num), ?_⟩
  norm_num [Prod.ext_iff]
```

## Walkthrough

- **Independent.** The hypothesis `h` says some combination of `(1,0)` and `(0,1)` gives the zero vector. [`simpa`](../../../Glossary/simpa.md) `[Prod.ext_iff] using h` simplifies `h` and the goal, then closes the goal with the simplified `h`. [`Prod.ext_iff`](../../../Glossary/Prod.ext_iff.md) splits `h` into its coordinates — `a*1 + b*0 = 0` and `a*0 + b*1 = 0` — and the simplification reduces these to `a = 0` and `b = 0`, which is exactly the goal.
- **Dependent.** The goal starts with [`∃`](../../../Glossary/exists.md), so we must supply coefficients. `2` and `-1` are the coefficients found by inspection ($2(1,2) = (2,4)$, so $2(1,2) + (-1)(2,4) = 0$). [`refine`](../../../Glossary/refine.md) `⟨2, -1, Or.inl (by norm_num), ?_⟩` gives the witnesses `2` and `-1` and a proof of the "not both zero" part, and leaves the `?_` part as a new goal.
  - [`Or.inl`](../../../Glossary/or.md) proves `a ≠ 0 ∨ b ≠ 0` from its left side, `2 ≠ 0`, which `by norm_num` proves.
  - The remaining goal — that this combination really does hit the zero vector — is closed the same way as the combination example: split into coordinates and check the arithmetic with [`norm_num`](../../../Glossary/norm_num.md).
- The contrast is the point: swapping which vectors are involved turns "only the trivial combination works" into "a nontrivial combination works," with no change to the *method* of checking — only the numbers differ. The same pair $(1,2), (2,4)$ appears in [the span example](Module%2011%20-%20Span%20of%20a%20line%20example.md), where it spans only a line.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
