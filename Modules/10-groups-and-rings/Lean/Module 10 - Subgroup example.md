# Module 10 - Subgroup example

## Statement

Prove the even integers form a subgroup of $(\mathbb{Z}, +)$: they contain $0$, and are closed under addition and negation.

## Code

```lean
import Mathlib

example : (0 : ℤ) ∈ {n : ℤ | Even n} := ⟨0, by ring⟩

example : ∀ a b : ℤ, a ∈ {n : ℤ | Even n} → b ∈ {n : ℤ | Even n} →
    a + b ∈ {n : ℤ | Even n} := by
  rintro a b ⟨j, hj⟩ ⟨k, hk⟩
  exact ⟨j + k, by rw [hj, hk]; ring⟩

example : ∀ a : ℤ, a ∈ {n : ℤ | Even n} → -a ∈ {n : ℤ | Even n} := by
  rintro a ⟨k, hk⟩
  exact ⟨-k, by rw [hk]; ring⟩
```

## Walkthrough

- **The subset.** `{n : ℤ | Even n}` is the [set](../../../Glossary/Set.md) of even integers, and `a ∈ {n : ℤ | Even n}` means `Even a`. Mathlib defines [`Even`](../../../Glossary/Even.md) `a` as `∃ r, a = r + r`. This is the paper definition $a = 2r$ written as $r + r$, and the witness `r` is the same.
- **Identity.** The witness `0` proves `Even (0 : ℤ)`, since `0 = 0 + 0`; [`ring`](../../../Glossary/ring.md) checks the equation.
- **Closure.** [`rintro`](../../../Glossary/rintro.md) `a b ⟨j, hj⟩ ⟨k, hk⟩` takes apart both hypotheses at once, giving `hj : a = j + j` and `hk : b = k + k`. The witness `j + k` proves `a + b` even: after [`rw`](../../../Glossary/rw.md) `[hj, hk]`, `ring` checks `(j + j) + (k + k) = (j + k) + (j + k)`. These are the paper witnesses $j$, $k$ and $j + k$.
- **Inverses.** `rintro a ⟨k, hk⟩` gives `hk : a = k + k`. The witness `-k` proves `-a` even, since `-(k + k) = (-k) + (-k)`.
- **Associativity** has no Lean example: it holds for all integers, so there is nothing new to check for even integers.
- These three facts — identity, closed under the operation, closed under inverses — are exactly the subgroup conditions, checked directly against the definition rather than through Mathlib's bundled `Subgroup` structure.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
