# `inv_eq_of_mul_eq_one_right`

**Meaning.** `inv_eq_of_mul_eq_one_right : a * b = 1 → a⁻¹ = b` in any [`Group`](Group-AddGroup-AddCommGroup.md). If `b` is a right inverse of `a`, then `b` is *the* inverse `a⁻¹`. So to find the inverse of an element, it is enough to find one element that multiplies with it to give `1`.

**Example.**
```lean
import Mathlib

example {G : Type*} [Group G] (a : G) : (a⁻¹)⁻¹ = a := by
  apply inv_eq_of_mul_eq_one_right
  rw [inv_mul_cancel]
```

**Use it when** you want to prove a formula for an inverse, such as `(a * b)⁻¹ = b⁻¹ * a⁻¹`. Prove that the proposed inverse multiplies with the element to give `1`, then apply this lemma. In the example, `apply` leaves the goal `a⁻¹ * a = 1`, and `inv_mul_cancel a : a⁻¹ * a = 1` closes it. That is the inverse law with the inverse on the left; see [`mul_inv_cancel`](mul_inv_cancel.md).

**Reference.** [Mathlib documentation — `inv_eq_of_mul_eq_one_right`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Defs.html#inv_eq_of_mul_eq_one_right)
