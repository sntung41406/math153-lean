# `Prod.ext_iff`

**Meaning.** `Prod.ext_iff : p = q ↔ p.1 = q.1 ∧ p.2 = q.2`. Two pairs are equal exactly when their first coordinates are equal and their second coordinates are equal. Here `p.1` and `p.2` are the [coordinates](Prod.fst-snd.md) of `p`.

**Example.**
```lean
import Mathlib

example (a b c d : ℝ) (h : ((a, b) : ℝ × ℝ) = (c, d)) : a = c ∧ b = d :=
  Prod.ext_iff.mp h
```

**Use it when** you prove or use an equation between pairs, such as a linear combination in `ℝ × ℝ`. Give it to [`simp`](simp.md) or [`norm_num`](norm_num.md), as in `norm_num [Prod.ext_iff]` or `simp [Prod.ext_iff] at h`: they split the equation into two coordinate equations and simplify each one.

**Reference.** [Lean documentation — `Prod.ext_iff`](https://leanprover-community.github.io/mathlib4_docs/Init/Ext.html#Prod.ext_iff)
