# `Int.cast_add`

**Meaning.** `Int.cast_add m n : ((m + n : ℤ) : R) = (m : R) + (n : R)`. Sending an integer into another ring `R` (a *cast*) respects addition: casting a sum gives the sum of the casts. On the left, the sum is computed in `ℤ` and then cast; on the right, each integer is cast and the sum is computed in `R`.

**Example.**
```lean
import Mathlib

example (x y : ℤ) : ((x + y : ℤ) : ZMod 5) = (x : ZMod 5) + (y : ZMod 5) :=
  Int.cast_add x y
```

**Use it when** you need to move a cast past an addition, for example to show that the map from `ℤ` to [`ZMod n`](ZMod.md) preserves addition. The tactic [`push_cast`](push_cast.md) uses this lemma, together with similar ones for other operations, to move casts inward automatically.

**Reference.** [Mathlib documentation — `Int.cast_add`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Int/Cast/Basic.html#Int.cast_add)
