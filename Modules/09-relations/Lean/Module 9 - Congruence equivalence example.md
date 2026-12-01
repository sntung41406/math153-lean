# Module 9 - Congruence equivalence example

## Statement

Prove congruence modulo $n$ is an equivalence relation on $\mathbb{Z}$: reflexive, symmetric, and transitive. Then prove transitivity again through divisibility, as on paper.

## Code

```lean
import Mathlib

example (n : ℤ) : ∀ x : ℤ, x ≡ x [ZMOD n] := by
  intro x
  exact Int.ModEq.refl x

example (n : ℤ) : ∀ x y : ℤ, x ≡ y [ZMOD n] → y ≡ x [ZMOD n] := by
  intro x y h
  exact h.symm

example (n : ℤ) : ∀ x y z : ℤ, x ≡ y [ZMOD n] → y ≡ z [ZMOD n] → x ≡ z [ZMOD n] := by
  intro x y z hxy hyz
  exact hxy.trans hyz

example (n : ℤ) : ∀ x y z : ℤ, x ≡ y [ZMOD n] → y ≡ z [ZMOD n] → x ≡ z [ZMOD n] := by
  intro x y z hxy hyz
  rw [Int.modEq_iff_dvd] at hxy hyz ⊢
  obtain ⟨k, hk⟩ := hxy
  obtain ⟨l, hl⟩ := hyz
  exact ⟨k + l, by linarith⟩
```

## Walkthrough

- The three properties are written as [`∀`](../../../Glossary/forall.md) statements with chained arrows, in the same way as the divisibility example.
- [`Int.ModEq.refl`](../../../Glossary/Int.ModEq.refl-symm-trans.md) `x : x ≡ x [ZMOD n]` proves reflexivity directly — every integer is congruent to itself.
- Given `h : x ≡ y [ZMOD n]`, the dot-notation call `h.symm` (that is, `Int.ModEq.symm h`) produces `y ≡ x [ZMOD n]`, proving symmetry.
- Given `hxy : x ≡ y [ZMOD n]` and `hyz : y ≡ z [ZMOD n]`, `hxy.trans hyz` chains them into `x ≡ z [ZMOD n]`, proving transitivity.
- **Connecting to the paper proof.** Mathlib defines `x ≡ y [ZMOD n]` ([`Int.ModEq`](../../../Glossary/Int.ModEq.md)) as equal remainders, `x % n = y % n`, while the note uses $n \mid x - y$. The lemma [`Int.modEq_iff_dvd`](../../../Glossary/Int.modEq_iff_dvd.md) `: a ≡ b [ZMOD n] ↔ n ∣ b - a` connects the two. The last example uses it: [`rw`](../../../Glossary/rw.md) rewrites both hypotheses and the goal, giving `hk : y - x = n * k`, `hl : z - y = n * l`, and the goal `n ∣ z - x`. Adding the two equations gives the witness `k + l`, and [`linarith`](../../../Glossary/linarith.md) checks `z - x = n * (k + l)`. The lemma writes the difference as `b - a`, the reverse of the note's $x - y$, so the witnesses here are the negatives of the paper ones.
- All three properties holding at once is exactly what makes congruence mod $n$ an **equivalence relation** — the building block for the equivalence classes in the next example.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
