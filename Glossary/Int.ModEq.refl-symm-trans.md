# `Int.ModEq.refl`, `Int.ModEq.symm` and `Int.ModEq.trans`

**Meaning.** Three Mathlib lemmas saying that congruence modulo `n` ([`Int.ModEq`](Int.ModEq.md)) is an equivalence relation:

- `Int.ModEq.refl a : a ≡ a [ZMOD n]`
- `Int.ModEq.symm : a ≡ b [ZMOD n] → b ≡ a [ZMOD n]`
- `Int.ModEq.trans : a ≡ b [ZMOD n] → b ≡ c [ZMOD n] → a ≡ c [ZMOD n]`

With a hypothesis `h : a ≡ b [ZMOD n]`, dot notation lets you write `h.symm` for `Int.ModEq.symm h`, and `h.trans h'` for `Int.ModEq.trans h h'`.

**Example.**
```lean
import Mathlib

example (a b c : ℤ) (h1 : a ≡ b [ZMOD 5]) (h2 : c ≡ b [ZMOD 5]) :
    a ≡ c [ZMOD 5] :=
  h1.trans h2.symm
```

**Use it when** you want to chain congruences, or turn one around, without unfolding the definition. To change one side of a congruence inside a larger expression, use [`rel`](rel.md) instead.

**Reference.** [Mathlib documentation — `Int.ModEq.refl`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Int/ModEq.html#Int.ModEq.refl), [`Int.ModEq.symm`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Int/ModEq.html#Int.ModEq.symm), [`Int.ModEq.trans`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Int/ModEq.html#Int.ModEq.trans)
