# Module 10 - Inverse of a product example

## Statement

Prove that in any group $G$, $(ab)^{-1} = b^{-1}a^{-1}$.

## Code

```lean
import Mathlib

example {G : Type*} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  have h : (a * b) * (b⁻¹ * a⁻¹) = 1 := by
    calc (a * b) * (b⁻¹ * a⁻¹) = a * (b * b⁻¹) * a⁻¹ := by simp only [mul_assoc]
      _ = a * 1 * a⁻¹ := by rw [mul_inv_cancel]
      _ = a * a⁻¹ := by rw [mul_one]
      _ = 1 := mul_inv_cancel a
  exact inv_eq_of_mul_eq_one_right h
```

## Walkthrough

- **Any group.** `[Group G]` says that `G` is a [`Group`](../../../Glossary/Group-AddGroup-AddCommGroup.md), written with `*`, `1` and `⁻¹`. It is the only assumption, so the proof works for *any* group: `a` and `b` could be permutations, nonzero rationals, or anything else that satisfies the group axioms. The identity $e$ of the paper proof is `1` here.
- **The key equation.** [`have`](../../../Glossary/have.md) `h` proves $(ab)(b^{-1}a^{-1}) = e$ with a [`calc`](../../../Glossary/calc.md) chain. Each line is one line of the paper proof, and each step uses one axiom:
  - **Associativity.** [`mul_assoc`](../../../Glossary/mul_assoc.md) `: a * b * c = a * (b * c)` moves brackets. [`simp only`](../../../Glossary/simp.md) `[mul_assoc]` uses it to move every bracket of both sides to the right, so both sides become the same expression. This is "regroup the brackets" on paper.
  - **Inverses.** [`mul_inv_cancel`](../../../Glossary/mul_inv_cancel.md) `a : a * a⁻¹ = 1`. [`rw`](../../../Glossary/rw.md) `[mul_inv_cancel]` replaces `b * b⁻¹` with `1`.
  - **Identity.** [`mul_one`](../../../Glossary/mul_one.md) `a : a * 1 = a`. `rw [mul_one]` replaces `a * 1` with `a`.
  - **Inverses again.** `mul_inv_cancel a` is exactly the last step, `a * a⁻¹ = 1`.
- **From the equation to the inverse.** [`inv_eq_of_mul_eq_one_right`](../../../Glossary/inv_eq_of_mul_eq_one_right.md) `: a * b = 1 → a⁻¹ = b` is the theorem proved by hand in the note: a right inverse is the inverse. Here it is applied to the element `a * b` with right inverse `b⁻¹ * a⁻¹`, so it turns `h` into the goal `(a * b)⁻¹ = b⁻¹ * a⁻¹`.
- This is the "socks and shoes" principle: to undo putting on socks then shoes, take off shoes first, then socks — the order of undoing reverses.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
