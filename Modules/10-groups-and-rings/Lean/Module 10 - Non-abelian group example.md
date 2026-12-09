# Module 10 - Non-abelian group example

## Statement

Prove that the group of permutations of a 3-element set is not abelian, by showing that two swaps give different composites at one point.

## Code

```lean
import Mathlib

open Equiv

example : ¬ ∀ σ τ : Perm (Fin 3), σ * τ = τ * σ := by
  intro h
  have h0 : (swap 0 1 * swap 1 2 : Perm (Fin 3)) 0 = (swap 1 2 * swap 0 1 : Perm (Fin 3)) 0 :=
    congrArg (fun σ : Perm (Fin 3) ↦ σ 0) (h (swap 0 1) (swap 1 2))
  have h1 : (swap 0 1 * swap 1 2 : Perm (Fin 3)) 0 = 1 := by decide
  have h2 : (swap 1 2 * swap 0 1 : Perm (Fin 3)) 0 = 2 := by decide
  rw [h1, h2] at h0
  exact (by decide : (1 : Fin 3) ≠ 2) h0
```

## Walkthrough

- **The group.** `Fin 3` is the type with exactly three elements, `0`, `1` and `2`. [`Perm (Fin 3)`](../../../Glossary/Equiv.Perm.md) is the type of bijections from `Fin 3` to itself — the group $S_3$ — and `*` is composition. Lean counts from `0`, so the corners $1, 2, 3$ of the paper proof are `0`, `1`, `2` here: add $1$ to each Lean label to get the paper label.
- **The swaps.** [`swap 0 1`](../../../Glossary/Equiv.swap.md) swaps `0` and `1` and fixes `2`. It is the reflection $(1\,2)$ from the paper proof. In the same way, `swap 1 2` is $(2\,3)$. `open Equiv` lets us write `swap` and `Perm` instead of `Equiv.swap` and `Equiv.Perm`.
- **Order of composition.** As on paper, the rightmost permutation acts first: `(σ * τ) x` is `σ (τ x)`.
- **Assume the opposite.** The goal starts with `¬`, so [`intro`](../../../Glossary/intro.md) `h` assumes that every two permutations commute. We must reach a contradiction.
- **Evaluate at one point.** `h (swap 0 1) (swap 1 2)` says the two composites are equal. [`congrArg`](../../../Glossary/congrArg.md) applies the function `fun σ ↦ σ 0` ("evaluate at `0`") to both sides, so `h0` says the two composites send `0` to the same place. This is the paper proof's idea: equal symmetries must agree at every corner, so we follow one corner.
- **The type annotations.** In `h0`, `h1` and `h2`, each product carries `: Perm (Fin 3)`. Without it, Lean cannot tell that `swap 0 1 * swap 1 2` is a permutation before it applies it to `0`, and it reports an error.
- **Follow the corner.** [`decide`](../../../Glossary/decide.md) computes where each composite sends `0`. `h1`: `swap 1 2` fixes `0`, then `swap 0 1` sends `0` to `1`. `h2`: `swap 0 1` sends `0` to `1`, then `swap 1 2` sends `1` to `2`. On paper, this is corner $1$ going to $2$ in one order and to $3$ in the other.
- **The contradiction.** [`rw`](../../../Glossary/rw.md) `[h1, h2] at h0` replaces both sides of `h0`, leaving `h0 : 1 = 2` in `Fin 3`. The term `(by decide : (1 : Fin 3) ≠ 2)` proves that `1` and `2` are different. A proof of `≠` is a function that turns an equation into `False`, so applying it to `h0` closes the goal.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
