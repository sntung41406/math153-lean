# Module 9 - Equivalence class equality example

## Statement

Let $R$ be an equivalence relation on a type $\alpha$, and let $a, b \in \alpha$. Prove $[a] = [b]$ if and only if $R(a, b)$, where $[a] = \{x \mid R(a,x)\}$.

## Code

```lean
import Mathlib

example {α : Type*} (R : α → α → Prop)
    (hrefl : ∀ x, R x x)
    (hsymm : ∀ x y, R x y → R y x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (a b : α) :
    {x | R a x} = {x | R b x} ↔ R a b := by
  constructor
  · intro h
    have hb : b ∈ {x | R b x} := hrefl b
    rw [← h] at hb
    exact hb
  · intro hab
    ext x
    constructor
    · intro hax
      exact htrans b a x (hsymm a b hab) hax
    · intro hbx
      exact htrans a b x hab hbx
```

## Walkthrough

- **The relation as a parameter.** `R : α → α → Prop` is an arbitrary relation on `α`: it takes two elements and returns a proposition. The three hypotheses `hrefl`, `hsymm`, `htrans` say that `R` is an equivalence relation. They are [`∀`](../../../Glossary/forall.md) statements with chained arrows, in the same way as the divisibility example. Here [`Type*`](../../../Glossary/Type.md) lets `α` be any type.
- [`constructor`](../../../Glossary/constructor.md) splits the [`↔`](../../../Glossary/iff.md) into its two directions.
- **($\Rightarrow$) Reflexivity.** Assume `h : {x | R a x} = {x | R b x}`. By reflexivity, `hrefl b : R b b`, which is the same as `b ∈ {x | R b x}`. [`rw`](../../../Glossary/rw.md) `[← h] at hb` replaces the right-hand class by the left-hand one, so `hb : b ∈ {x | R a x}`. That membership *is* `R a b`, so `exact hb` closes the goal.
- **($\Leftarrow$) Symmetry and transitivity.** Assume `hab : R a b`. [`ext`](../../../Glossary/ext.md) `x` reduces the set equality to `R a x ↔ R b x`.
  - Given `hax : R a x`, symmetry gives `hsymm a b hab : R b a`, and transitivity through `a` gives `htrans b a x _ hax : R b x`.
  - Given `hbx : R b x`, transitivity through `b` gives `htrans a b x hab hbx : R a x`.
- This matches the note: reflexivity is used only in the first direction, to put `b` in its own class, and symmetry and transitivity are used only in the second, to change representatives.

## Back-link

- [Module 9 – Relations](../09-Relations.md)
