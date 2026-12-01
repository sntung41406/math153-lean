# Module 9 - Subset partial order example

## Statement

Prove that $\subseteq$ on sets of natural numbers is reflexive, antisymmetric, and transitive, and that $\{0\}$ and $\{1\}$ are incomparable.

## Code

```lean
import Mathlib

example : ∀ A : Set ℕ, A ⊆ A := by
  intro A x hx
  exact hx

example : ∀ A B : Set ℕ, A ⊆ B → B ⊆ A → A = B := by
  intro A B hAB hBA
  ext x
  constructor
  · intro hx
    exact hAB hx
  · intro hx
    exact hBA hx

example : ∀ A B C : Set ℕ, A ⊆ B → B ⊆ C → A ⊆ C := by
  intro A B C hAB hBC x hx
  exact hBC (hAB hx)

example : ¬ ({0} : Set ℕ) ⊆ {1} ∧ ¬ ({1} : Set ℕ) ⊆ {0} := by
  constructor
  · intro h
    have h0 : (0 : ℕ) ∈ ({1} : Set ℕ) := h (by simp)
    norm_num at h0
  · intro h
    have h1 : (1 : ℕ) ∈ ({0} : Set ℕ) := h (by simp)
    norm_num at h1
```

## Walkthrough

- The three properties are [`∀`](../../../Glossary/forall.md) statements over all `A B C :` [`Set ℕ`](../../../Glossary/Set.md), with chained arrows as in the divisibility example. Every subset of $\{0,1\}$ is a set of natural numbers, so these proofs cover the note's example on $\mathcal{P}(\{0,1\})$ too.
- **Reflexive.** `A ⊆ A` means `∀ x, x ∈ A → x ∈ A`, so [`intro`](../../../Glossary/intro.md) `A x hx` introduces the set, an element, and its membership, and `exact hx` closes the goal.
- **Antisymmetric.** This is set equality by mutual inclusion from Module 8. [`ext`](../../../Glossary/ext.md) `x` reduces `A = B` to `x ∈ A ↔ x ∈ B`. Each direction applies one inclusion to the membership: `hAB hx : x ∈ B` and `hBA hx : x ∈ A`.
- **Transitive.** After `intro A B C hAB hBC x hx`, `hAB hx : x ∈ B`, and applying `hBC` to that gives `x ∈ C`.
- **Incomparable pair.** The goal is an [`∧`](../../../Glossary/and.md) of two negations, and [`constructor`](../../../Glossary/constructor.md) splits it. For the first, assume `h : {0} ⊆ {1}`. Since `0 ∈ {0}` (proved by [`simp`](../../../Glossary/simp.md)), `h` gives `0 ∈ {1}`, that is, `0 = 1`, and [`norm_num`](../../../Glossary/norm_num.md) recognizes this as false. The second part swaps the roles of `0` and `1`. These are the same membership arguments as in the [Module 8 power set inclusion example](../../08-sets/Lean/Module%208%20-%20Power%20set%20inclusion%20example.md).
- Since $\{0\}$ and $\{1\}$ are not comparable, $\subseteq$ is a partial order but not a total order.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
