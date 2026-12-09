# Module 11 - Span of a line example

## Statement

Prove that the span of $(1,2)$ and $(2,4)$ in $\mathbb{R}^2$ is the line $\{(x,2x) : x\in\mathbb{R}\}$: a vector $(x,y)$ is a linear combination of $(1,2)$ and $(2,4)$ exactly when $y = 2x$.

## Code

```lean
import Mathlib

example (x y : ℝ) :
    (∃ a b : ℝ, ((x, y) : ℝ × ℝ) = a • ((1, 2) : ℝ × ℝ) + b • ((2, 4) : ℝ × ℝ)) ↔ y = 2 * x := by
  constructor
  · intro h
    obtain ⟨a, b, hab⟩ := h
    simp [Prod.ext_iff] at hab
    obtain ⟨hx, hy⟩ := hab
    linarith
  · intro hy
    refine ⟨x, 0, ?_⟩
    simp [Prod.ext_iff]
    linarith
```

## Walkthrough

- **The statement.** The span is the set of all linear combinations, so "$(x,y)$ is in the span" is written as an [`∃`](../../../Glossary/exists.md): there are coefficients `a` and `b` with `(x, y) = a • (1, 2) + b • (2, 4)`. The `↔` says that this holds exactly when `y = 2 * x`, so the span and the line contain the same vectors.
- **Why not Mathlib's span?** Mathlib defines the span as `Submodule.span`, the smallest subspace that contains the vectors. Mathematics in Lean, Section 10.2.3, notes that this subspace is made of all linear combinations — the description used here. This course works with the linear combinations directly, so the proof can follow the hand proof.
- [`constructor`](../../../Glossary/constructor.md) splits the `↔` into its two directions, one for each half of the hand proof.
- **Every combination lies on the line.** [`intro`](../../../Glossary/intro.md) `h` assumes that some combination equals `(x, y)`, and [`obtain`](../../../Glossary/obtain.md) `⟨a, b, hab⟩ := h` names its coefficients. [`simp`](../../../Glossary/simp.md) `[Prod.ext_iff] at hab` compares coordinates: [`Prod.ext_iff`](../../../Glossary/Prod.ext_iff.md) splits the pair equation `hab` into two coordinate equations, and `simp` tidies them into `x = a + b * 2 ∧ y = a * 2 + b * 4`. A second `obtain` splits this into `hx` and `hy`, and [`linarith`](../../../Glossary/linarith.md) combines them: $y = 2a + 4b = 2(a+2b) = 2x$.
- **Every point of the line is a combination.** `intro hy` assumes `y = 2 * x`. [`refine`](../../../Glossary/refine.md) `⟨x, 0, ?_⟩` supplies the witnesses $a = x$, $b = 0$ from the hand proof, and leaves the equation as the `?_` goal. `simp [Prod.ext_iff]` compares coordinates. The first coordinate, $x\cdot 1 + 0\cdot 2 = x$, is closed by `simp`, which leaves only `y = x * 2`, and `linarith` proves it from `hy`.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
