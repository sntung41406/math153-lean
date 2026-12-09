# Module 11 - Vector space axiom example

## Statement

Prove both distributive laws in $\mathbb{R}^2$, $a(u+v) = au+av$ and $(a+b)u = au+bu$. Then derive $0v = 0$ in every real vector space $V$.

## Code

```lean
import Mathlib

example (a : ℝ) (u v : ℝ × ℝ) : a • (u + v) = a • u + a • v :=
  smul_add a u v

example (a b : ℝ) (u : ℝ × ℝ) : (a + b) • u = a • u + b • u :=
  add_smul a b u

example {V : Type*} [AddCommGroup V] [Module ℝ V] (v : V) : (0 : ℝ) • v = 0 := by
  have h : (0 : ℝ) • v = (0 : ℝ) • v + (0 : ℝ) • v := by
    rw [← add_smul, zero_add]
  have h' : (0 : ℝ) • v + 0 = (0 : ℝ) • v + (0 : ℝ) • v := by
    rw [add_zero]
    exact h
  exact (add_left_cancel h').symm
```

## Walkthrough

- **Pairs of reals.** `ℝ × ℝ` (ordered pairs of reals) is Mathlib's stand-in for $\mathbb{R}^2$. [`•`](../../../Glossary/smul.md) is scalar multiplication, so `a • u` is $au$. Addition and scalar multiplication both act on each coordinate, and Mathlib already knows that this makes `ℝ × ℝ` a vector space over `ℝ`.
- **The distributive laws.** [`smul_add`](../../../Glossary/smul_add-add_smul.md) `a u v : a • (u + v) = a • u + a • v` and `add_smul a b u : (a + b) • u = a • u + b • u` are two of the vector space axioms. Mathlib proves them once, for every vector space. The first two examples apply these general lemmas to pairs. So, unlike the hand proof in the note, they do not check the coordinates of `u` and `v`.
- **Any real vector space.** In the third example, `{V : Type*} [AddCommGroup V] [Module ℝ V]` says: `V` is any type of vectors, with an addition that makes it an abelian group ([`AddCommGroup`](../../../Glossary/Group-AddGroup-AddCommGroup.md)), and a scalar multiplication by reals that satisfies the vector space axioms ([`Module ℝ V`](../../../Glossary/Module.md)). The proof may use only these assumptions, so it holds in every real vector space, not just in `ℝ × ℝ`.
- **Why derive `0 • v = 0`?** Mathlib in fact includes `zero_smul` (that is, $0v = 0$) as a `Module` axiom, because it also supports semirings acting on additive commutative monoids. There, vectors may have no negatives, so this argument is not available. In a real vector space, vectors have additive inverses, so we can derive the same identity from `add_smul` and additive cancellation, as in the note. Write $z$ for `(0 : ℝ) • v`.
- **Step 1: $z = z + z$.** [`have`](../../../Glossary/have.md) `h` names this intermediate equality. To prove it, [`rw`](../../../Glossary/rw.md) `[← add_smul]` rewrites the right side `0 • v + 0 • v` back into `(0 + 0) • v`. Then [`zero_add`](../../../Glossary/add_zero-zero_add.md) simplifies the *scalar* `0 + 0` to `0`, and both sides are the same.
- **Step 2: $z + 0 = z + z$.** `have h'` names the equality in the shape that cancellation needs: the same $z$ on the left of both sides. `rw [add_zero]` turns the vector `z + 0` back into `z`, so the goal becomes `h`, and [`exact`](../../../Glossary/exact.md) `h` closes it.
- **Step 3: cancel.** [`add_left_cancel`](../../../Glossary/add_left_cancel.md) `: a + b = a + c → b = c` removes the common `z` from `h'` and gives `0 = z`. `.symm` reverses it to `z = 0`, which is the goal, and `exact` supplies this proof.

## Back-link

- [Module 11 – Linear Algebra](../11-Linear%20Algebra.md)
