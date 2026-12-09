# Module 11 - Nonstandard basis example

## Statement

Prove that every $(x,y)\in\mathbb{R}^2$ can be written as $a(1,2)+b(1,1)$ with $a = y-x$ and $b = 2x-y$, and that any coefficients $a', b'$ that also work are equal to these.

## Code

```lean
import Mathlib

example (x y : ℝ) :
    ∃ a b : ℝ, ((x, y) : ℝ × ℝ) = a • ((1, 2) : ℝ × ℝ) + b • ((1, 1) : ℝ × ℝ) ∧
      ∀ a' b' : ℝ, ((x, y) : ℝ × ℝ) = a' • ((1, 2) : ℝ × ℝ) + b' • ((1, 1) : ℝ × ℝ) →
        a' = a ∧ b' = b := by
  refine ⟨y - x, 2 * x - y, ?_, ?_⟩
  · simp [Prod.ext_iff]
    constructor <;> ring
  · intro a' b' h
    simp [Prod.ext_iff] at h
    obtain ⟨h1, h2⟩ := h
    constructor <;> linarith
```

## Walkthrough

- **The statement.** It has two parts, joined by `∧`. The first part says that the coefficients `a`, `b` work (existence). The second part, `∀ a' b', … → a' = a ∧ b' = b`, says that any other coefficients that work are the same (uniqueness). This is what the [`∃!`](../../../Glossary/exists-unique.md) notation means, written out in full for a pair of coefficients.
- [`refine`](../../../Glossary/refine.md) `⟨y - x, 2 * x - y, ?_, ?_⟩` supplies the coefficients found on paper, $a = y-x$ and $b = 2x-y$, and leaves two goals: existence and uniqueness. Lean replaces `a` and `b` by these values in both goals.
- **Existence.** [`simp`](../../../Glossary/simp.md) `[Prod.ext_iff]` splits the pair equation into its two coordinates ([`Prod.ext_iff`](../../../Glossary/Prod.ext_iff.md)) and simplifies them. Two equations remain, `x = 2 * x - x` and `y = (y - x) * 2 + (2 * x - y)`. These are the "checking that they work" step of the hand proof. [`constructor`](../../../Glossary/constructor.md) splits the `∧` into the two equations, and `<;>` runs [`ring`](../../../Glossary/ring.md) on both of them.
- **Uniqueness.** [`intro`](../../../Glossary/intro.md) `a' b' h` takes any coefficients `a'`, `b'` and the hypothesis `h` that they also give `(x, y)`. `simp [Prod.ext_iff] at h` turns `h` into the two coordinate equations `x = a' + b'` and `y = a' * 2 + b'`. These are the equations $a+b=x$ and $2a+b=y$ from the hand proof. [`obtain`](../../../Glossary/obtain.md) `⟨h1, h2⟩ := h` names them.
- **Solving the equations.** The goal is `a' = y - x ∧ b' = 2 * x - y`. `constructor` splits it, and [`linarith`](../../../Glossary/linarith.md) proves each half from `h1` and `h2`. This is the "subtract the first equation from the second" step of the hand proof.
- **Connection to independence.** Take $(x,y) = (0,0)$. The coefficients are then $a = b = 0$, and uniqueness says that any `a'`, `b'` with `a' • (1, 2) + b' • (1, 1) = (0, 0)` are both zero. That is exactly the statement that $(1,2)$ and $(1,1)$ are linearly independent. Existence for every `(x, y)` is spanning, so the pair is a basis.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
