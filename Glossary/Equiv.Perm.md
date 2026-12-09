# `Equiv.Perm`

**Meaning.** For a type `α`, `Equiv.Perm α` is the type of permutations of `α`: bijections from `α` to itself. It is a [`Group`](Group-AddGroup-AddCommGroup.md), where `σ * τ` is composition with the rightmost permutation acting first, `(σ * τ) x = σ (τ x)`, and `1` is the identity permutation. A permutation `σ` can be applied to an element like a function: `σ x`.

The type `Fin n` has exactly `n` elements, `0`, `1`, …, `n - 1`. So `Equiv.Perm (Fin 3)` is the group $S_3$ of permutations of three elements. Lean counts from `0`, so the elements $1, 2, 3$ on paper are `0`, `1`, `2` in Lean.

With `open Equiv`, you can write `Perm` instead of `Equiv.Perm`.

**Example.**
```lean
import Mathlib

open Equiv

example : (swap 0 1 * swap 0 1 : Perm (Fin 3)) = 1 := by decide
```

**Use it when** you work with permutations or symmetries of a finite set. For a small type like `Fin 3`, [`decide`](decide.md) can check equations between specific permutations by computation. When you apply a product of permutations to an element, write the type, as in `(σ * τ : Perm (Fin 3)) 0`, so that Lean knows the product is a permutation.

**Reference.** [Mathlib documentation — `Equiv.Perm`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Logic/Equiv/Defs.html#Equiv.Perm)
