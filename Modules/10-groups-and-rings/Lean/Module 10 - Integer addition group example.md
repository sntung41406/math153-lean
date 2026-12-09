# Module 10 - Integer addition group example

## Statement

Prove that $(\mathbb{Z}, +)$ is an abelian group: addition is closed and associative, $0$ is an identity, $-a$ is an inverse of $a$, and addition is commutative.

## Code

```lean
import Mathlib

example : ℤ → ℤ → ℤ := fun a b ↦ a + b

example (a b c : ℤ) : (a + b) + c = a + (b + c) := add_assoc a b c

example (a : ℤ) : a + 0 = a := add_zero a
example (a : ℤ) : 0 + a = a := zero_add a

example (a : ℤ) : a + -a = 0 := add_neg_cancel a
example (a : ℤ) : -a + a = 0 := neg_add_cancel a

example (a b : ℤ) : a + b = b + a := add_comm a b
```

## Walkthrough

- **Closure.** In Lean, closure is part of the type. The first example builds the function `fun a b ↦ a + b` with type `ℤ → ℤ → ℤ`: it takes two integers and returns an integer. Lean accepts it only because `a + b` really is an integer, so there is nothing more to prove.
- **Associativity.** [`add_assoc`](../../../Glossary/add_assoc.md) `a b c : (a + b) + c = a + (b + c)` is the associativity law for `+`. Each example gives the law the integers it needs, as `add_assoc a b c`.
- **Identity.** [`add_zero`](../../../Glossary/add_zero-zero_add.md) `a : a + 0 = a` and `zero_add a : 0 + a = a` are the two halves of the identity law: $0$ works on the right and on the left.
- **Inverses.** [`add_neg_cancel`](../../../Glossary/add_neg_cancel-neg_add_cancel.md) `a : a + -a = 0` and `neg_add_cancel a : -a + a = 0` are the two halves of the inverse law, with `-a` as the inverse of `a`.
- **Commutativity.** [`add_comm`](../../../Glossary/add_comm.md) `a b : a + b = b + a` is the extra law that makes the group abelian.
- **Where these laws come from.** The laws are not special facts about `ℤ`. Mathlib proves that `ℤ` is an [`AddCommGroup`](../../../Glossary/Group-AddGroup-AddCommGroup.md) — an abelian group written with `+`, `0` and `-` — and each lemma above works for any `AddCommGroup`. For a group written with `*`, `1` and `⁻¹`, Mathlib uses `Group` instead, as in the inverse of a product example. The additive and multiplicative lemma names match: `add_assoc` is the additive form of `mul_assoc`, and `add_neg_cancel` is the additive form of `mul_inv_cancel`.

## Back-link

- [Module 10 – Groups and Rings](../10-Groups%20and%20Rings.md)
