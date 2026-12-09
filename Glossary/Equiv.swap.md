# `Equiv.swap`

**Meaning.** `Equiv.swap a b` is the permutation ([`Equiv.Perm`](Equiv.Perm.md)) that swaps `a` and `b` and leaves every other element where it is. It is the transposition written $(a\ b)$ on paper. With `open Equiv`, you can write `swap a b`.

**Example.**
```lean
import Mathlib

open Equiv

example : (swap 0 1 : Perm (Fin 3)) 0 = 1 := by decide
example : (swap 0 1 : Perm (Fin 3)) 2 = 2 := by decide
```

**Use it when** you need a specific permutation that exchanges two elements, for example as a witness when you show that a group of permutations is not abelian.

**Reference.** [Mathlib documentation — `Equiv.swap`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Logic/Equiv/Basic.html#Equiv.swap)
