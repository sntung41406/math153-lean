# `Nat.dvd_antisymm`

**Meaning.** The lemma `Nat.dvd_antisymm : m ∣ n → n ∣ m → m = n` for natural numbers — if two natural numbers divide each other, they are equal. This says that divisibility on `ℕ` is antisymmetric.

**Example.**
```lean
import Mathlib

example {m n : ℕ} (h1 : m ∣ n) (h2 : n ∣ m) : m = n := Nat.dvd_antisymm h1 h2
```

**Use it when** you have divisibility in both directions between two natural numbers and need them to be equal. Unlike [`Nat.le_of_dvd`](Nat.le_of_dvd.md), it needs no positivity hypothesis: the case `0` is included, because `0 ∣ n` forces `n = 0`. The lemma is false for integers, where `2 ∣ -2` and `-2 ∣ 2` but `2 ≠ -2`.

**Reference.** [Lean documentation — `Nat.dvd_antisymm`](https://leanprover-community.github.io/mathlib4_docs/Init/Data/Nat/Dvd.html#Nat.dvd_antisymm)
