# `Module`

**Meaning.** `Module ℝ V` is Mathlib's name for "`V` is a vector space over `ℝ`". It gives a scalar multiplication [`•`](smul.md) of vectors in `V` by real numbers, and assumes the vector space axioms, such as [`smul_add` and `add_smul`](smul_add-add_smul.md). Mathlib already knows that `ℝ × ℝ` is a `Module` over `ℝ`.

A statement about every real vector space has two assumptions: `[AddCommGroup V] [Module ℝ V]`. The first, [`AddCommGroup V`](Group-AddGroup-AddCommGroup.md), gives the vector addition, the zero vector and negatives, with the abelian group laws. The second adds the scalar multiplication and its axioms. Mathlib keeps them apart for two reasons:

- **Finding the addition.** On paper, a vector space "comes with" its addition. If Lean were told this, then whenever it needed the addition on a type `V`, it would search for a `Module K V` instance. But `V` alone does not say what the scalars `K` are, so Lean would have to search with an unknown `K`. Keeping `[AddCommGroup V]` separate lets Lean find the addition from `V` alone. See Mathematics in Lean, Section 10.1.1.
- **More general scalars.** `Module` is more general than a vector space: it allows scalars from a *semiring*, such as `ℕ`, acting on vectors that need not have negatives (an additive commutative monoid). For that reason, `Module` also lists `zero_smul : 0 • v = 0` as an axiom, although in a real vector space it can be derived.

**Example.**
```lean
import Mathlib

example {V : Type*} [AddCommGroup V] [Module ℝ V] (a b : ℝ) (u v : V) :
    (a + b) • (u + v) = a • u + a • v + (b • u + b • v) := by
  rw [add_smul, smul_add, smul_add]
```

**Use it when** you want to prove a fact for every real vector space at once. Write `{V : Type*} [AddCommGroup V] [Module ℝ V]`, and the proof can then use only the vector space axioms, not coordinates.

**Reference.** [Mathlib documentation — `Module`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Module/Defs.html#Module), [Mathematics in Lean — Section 10.1.1, Vector spaces](https://leanprover-community.github.io/mathematics_in_lean/C10_Linear_Algebra.html#vector-spaces)
