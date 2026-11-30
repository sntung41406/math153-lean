# Module 9 - Divisibility properties example

## Statement

Prove that divisibility on $\mathbb{N}$ is reflexive, antisymmetric, and transitive (so it is a partial order), and that it is not symmetric.

## Code

```lean
import Mathlib

example : ∀ a : ℕ, a ∣ a := by
  intro a
  exact ⟨1, by ring⟩

example : ¬ ∀ a b : ℕ, a ∣ b → b ∣ a := by
  intro h
  obtain ⟨k, hk⟩ := h 1 2 ⟨2, by ring⟩
  omega

example : ∀ a b : ℕ, a ∣ b → b ∣ a → a = b := by
  intro a b hab hba
  exact Nat.dvd_antisymm hab hba

example : ∀ a b c : ℕ, a ∣ b → b ∣ c → a ∣ c := by
  intro a b c hab hbc
  obtain ⟨k, hk⟩ := hab
  obtain ⟨l, hl⟩ := hbc
  exact ⟨k * l, by rw [hl, hk]; ring⟩
```

## Walkthrough

- **How the properties are stated.** Each property is written out as a [`∀`](../../../Glossary/forall.md) statement, exactly as in the note's table. Mathlib also has definitions named `Reflexive`, `Symmetric`, `AntiSymmetric`, and `Transitive`, but on the course toolchain they are deprecated, so using them produces warnings. The `∀` form says the same thing and needs no extra definitions.
- **Two premises.** The table groups the two premises as $P\land Q$. In Lean, `P → Q → S` takes a proof of each premise separately and gives the same conclusion. So the antisymmetry line `a ∣ b → b ∣ a → a = b` matches the table's $(a \mid b \wedge b \mid a) \to a = b$.
- **Reflexive.** [`intro`](../../../Glossary/intro.md) `a` leaves the goal `a ∣ a`. In Lean, [`a ∣ b`](../../../Glossary/dvd.md) means `∃ c, b = a * c`, so the goal is `∃ c, a = a * c`, proved by the witness `1`.
- **Not symmetric.** We assume `h : ∀ a b, a ∣ b → b ∣ a` and derive a contradiction. Applying `h` to `1 ∣ 2` (witness `2`) gives `2 ∣ 1`. [`obtain`](../../../Glossary/obtain.md) takes it apart into `hk : 1 = 2 * k`, which [`omega`](../../../Glossary/omega.md) recognizes as impossible for a natural number `k`.
- **Antisymmetric.** [`Nat.dvd_antisymm`](../../../Glossary/Nat.dvd_antisymm.md) `: m ∣ n → n ∣ m → m = n` is exactly this property. It has no "nonzero" hypothesis, so it also covers the zero case from the note: `0 ∣ b` forces `b = 0`.
- **Transitive.** This follows the paper proof. `obtain` gives `hk : b = a * k` and `hl : c = b * l`. The witness for `a ∣ c` is `k * l`: [`rw`](../../../Glossary/rw.md) `[hl, hk]` turns the goal `c = a * (k * l)` into `a * k * l = a * (k * l)`, and [`ring`](../../../Glossary/ring.md) finishes.
- **Partial order.** Reflexive, antisymmetric, and transitive are the three partial-order axioms. Failing symmetry is a separate fact and not part of the definition: equality is a partial order that is also symmetric.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
