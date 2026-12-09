# Glossary

Reusable Lean vocabulary pages. Each entry gives a plain-English meaning, a minimal example, when to use it, and one reference link. Module notes link to a glossary entry at its first meaningful use.

## Week 1

- [`def`](def.md)
- [`theorem`](theorem.md)
- [`example`](example.md)
- [`#check`](check.md)
- [`#eval`](eval.md)
- [`rfl`](rfl.md)
- [`by`](by.md)
- [`sorry`](sorry.md)
- [Infoview](Infoview.md)

## Week 2

- [`calc`](calc.md)
- [`rw`](rw.md)
- [`norm_num`](norm_num.md)
- [`ring`](ring.md)
- [`linarith`](linarith.md)
- [`nlinarith`](nlinarith.md)
- [`add_le_add_left`](add_le_add_left.md)
- [`sq_nonneg`](sq_nonneg.md)

## Week 3

Tactics and syntax:

- [`have`](have.md)
- [`apply`](apply.md)
- [`obtain`](obtain.md)
- [`·` (focusing dot)](focusing-dot.md)
- [`constructor`](constructor.md)
- [`left` and `right`](left-right.md)
- [`use`](use.md)
- [`exact`](exact.md)
- [`positivity`](positivity.md)
- [`omega`](omega.md)

Notation:

- [`∧` (and)](and.md)
- [`∨` (or)](or.md)
- [`∃` (there exists)](exists.md)
- [`≠` (not equal)](ne.md)

Named lemmas used by the Module 2 examples:

- [`ne_of_lt`](ne_of_lt.md)
- [`ne_of_gt`](ne_of_gt.md)
- [`le_antisymm`](le_antisymm.md)
- [`mul_right_cancel₀`](mul_right_cancel%E2%82%80.md)
- [`le_of_pow_le_pow_left₀`](le_of_pow_le_pow_left%E2%82%80.md)
- [`lt_or_ge`](lt_or_ge.md)
- [`eq_zero_or_eq_zero_of_mul_eq_zero`](eq_zero_or_eq_zero_of_mul_eq_zero.md)
- [`Nat.pow_le_pow_left`](Nat.pow_le_pow_left.md)

## Week 4

Definitions and notation:

- [`Even`](Even.md)
- [`Odd`](Odd.md)
- [`∣` (divides)](dvd.md)
- [`Int.ModEq` (congruence mod `n`)](Int.ModEq.md)
- [`¬` (not)](not.md)

Tactics:

- [`rintro`](rintro.md)
- [`rel`](rel.md)
- [`mod_cases`](mod_cases.md)
- [`decide`](decide.md)
- [`gcongr`](gcongr.md)
- [`simp`](simp.md)

Named lemmas used by the Module 3 examples:

- [`Int.even_or_odd`](Int.even_or_odd.md)
- [`Int.modEq_iff_dvd`](Int.modEq_iff_dvd.md)
- [`Int.ModEq.add`](Int.ModEq.add.md)
- [`Nat.one_le_iff_ne_zero`](Nat.one_le_iff_ne_zero.md)

## Week 5

Notation:

- [`∀` (for all)](forall.md)
- [`→` (implies)](implies.md)
- [`↔` (if and only if)](iff.md)
- [`∃!` (there exists a unique)](exists-unique.md)
- [`False`](False.md)

Tactics:

- [`intro`](intro.md)
- [`dsimp`](dsimp.md)
- [`contradiction`](contradiction.md)
- [`by_contra`](by_contra.md)
- [`interval_cases`](interval_cases.md)

Definitions:

- [`Nat.Prime`](Nat.Prime.md)
- [`IsCoprime`](IsCoprime.md)

Named lemmas used by the Module 4 examples:

- [`not_lt`](not_lt.md)
- [`Nat.prime_def`](Nat.prime_def.md)
- [`Nat.le_of_dvd`](Nat.le_of_dvd.md)
- [`Nat.pos_of_dvd_of_pos`](Nat.pos_of_dvd_of_pos.md)

Entries from earlier weeks that gain a new use this week: [`constructor`](constructor.md) (splitting `↔`), [`apply`](apply.md) (with a `∀ … → …` hypothesis), [`rw`](rw.md) (rewriting with `↔`), and [`obtain`](obtain.md) (taking `∃!` apart).

## Week 7

Notation:

- [`Prop`](Prop.md)
- [`Type*`](Type.md)

Tactics:

- [`by_cases`](by_cases.md)
- [`push Not`](push-not.md)
- [`contrapose!`](contrapose.md)

Named lemmas used by the Module 5 examples:

- [`Int.not_even_iff_odd`](Int.not_even_iff_odd.md)

Entries from earlier weeks that gain a new use this week: [`∧`](and.md), [`∨`](or.md), and [`¬`](not.md) (as connectives between arbitrary propositions), [`obtain`](obtain.md) and [`left`/`right`](left-right.md) (taking apart and building `∨`), [`contradiction`](contradiction.md) (closing the impossible case of a negation rule), and [`rfl`](rfl.md) (closing an `↔` whose two sides are the same).

## Week 8

Tactics:

- [`induction`](induction.md)
- [`push_cast`](push_cast.md)
- [`exact_mod_cast`](exact_mod_cast.md)

Syntax:

- [Pattern matching and recursive definitions](pattern-matching.md)

Definitions:

- [`Int.natAbs`](Int.natAbs.md)
- [`Irrational`](Irrational.md)
- [`Rat.num` and `Rat.den`](Rat.num-den.md)

Named lemmas used by the Module 6 examples:

- [`Nat.le_induction`](Nat.le_induction.md)
- [`Nat.strong_induction_on`](Nat.strong_induction_on.md)
- [`Nat.exists_dvd_of_not_prime2`](Nat.exists_dvd_of_not_prime2.md)
- [`dvd_refl`](dvd_refl.md)
- [`dvd_trans`](dvd_trans.md)
- [`Rat.den_nz`](Rat.den_nz.md)
- [`Rat.mul_den_eq_num`](Rat.mul_den_eq_num.md)
- [`Real.sq_sqrt`](Real.sq_sqrt.md)
- [`mul_pow`](mul_pow.md)

Entries from earlier weeks that gain a new use this week: [`obtain`](obtain.md) (splitting an `∨` inductive hypothesis), [`rel`](rel.md) (substituting congruences inside an inductive step), and [`gcongr`](gcongr.md) (using an inductive hypothesis from the context).

## Week 9

Tactics:

- [`cases`](cases.md)
- [`ext`](ext.md)
- [`choose`](choose.md)
- [`show`](show.md)

Definitions:

- [`Set.image` and `Set.preimage`](Set.image-preimage.md)
- [`Function.LeftInverse` and `Function.RightInverse`](Function.LeftInverse-RightInverse.md)
- [`Prod.fst` and `Prod.snd`](Prod.fst-snd.md)
- [`Function.Injective`](Function.Injective.md)
- [`Function.Surjective`](Function.Surjective.md)
- [`Function.Bijective`](Function.Bijective.md)

Named lemmas used by the Module 7 examples:

- [`congrArg`](congrArg.md)
- [`congrFun`](congrFun.md)

Entries from earlier weeks that gain a new use this week: [`use`](use.md) (supplying a surjectivity witness, and a witness for an image), [`∃!`](exists-unique.md) (each output of a bijection is hit exactly once), [`obtain`](obtain.md) (taking apart a surjectivity hypothesis and a bijectivity hypothesis), and [`dsimp`](dsimp.md) (applying a `fun` to its input inside a hypothesis).

## Week 10

Tactics:

- [`split_ifs`](split_ifs.md)

Syntax:

- [`let`](let.md)
- [`if … then … else`](if-then-else.md)

Definitions:

- [`Set`](Set.md)
- [Set operations: `∪`, `∩`, `\`, `ᶜ`](set-operations.md)
- [Finite sets `{a, b, c}` and singletons `{a}`](Set.insert-singleton.md)
- [`Set.powerset` (`𝒫`)](Set.powerset.md)
- [`Set.prod` (`×ˢ`)](Set.prod.md)

Named lemmas used by the Module 8 examples:

- [`Nat.odd_iff`](Nat.odd_iff.md)

Entries from earlier weeks that gain a new use this week: [`ext`](ext.md) (reducing a set equality to an iff), [`Set.image` and `Set.preimage`](Set.image-preimage.md) (proving how images and preimages interact with unions and intersections), [`rintro`](rintro.md) (taking apart a membership in an image, a union, or an intersection), [`Function.LeftInverse` and `Function.RightInverse`](Function.LeftInverse-RightInverse.md) (proving that a listing of the integers is a bijection), and [`Int.natAbs`](Int.natAbs.md) (inside a piecewise definition, alongside [`omega`](omega.md)).

## Week 11

Named lemmas used by the Module 9 examples:

- [`Nat.dvd_antisymm`](Nat.dvd_antisymm.md)
- [`Int.ModEq.refl`, `Int.ModEq.symm` and `Int.ModEq.trans`](Int.ModEq.refl-symm-trans.md)

Entries from earlier weeks that gain a new use this week: [`Int.ModEq`](Int.ModEq.md) (as an equivalence relation, and in the sets that form its equivalence classes), [`Int.modEq_iff_dvd`](Int.modEq_iff_dvd.md) (proving transitivity of congruence through divisibility, as on paper), and [`ext`](ext.md) (proving that two equivalence classes are equal, and antisymmetry of `⊆` by mutual inclusion).

## Week 13

Definitions:

- [`Group`, `AddGroup` and `AddCommGroup`](Group-AddGroup-AddCommGroup.md)
- [`Equiv.Perm`](Equiv.Perm.md)
- [`Equiv.swap`](Equiv.swap.md)
- [`ZMod`](ZMod.md)

Named lemmas used by the Module 10 examples:

- [`add_assoc`](add_assoc.md)
- [`add_zero` and `zero_add`](add_zero-zero_add.md)
- [`add_neg_cancel` and `neg_add_cancel`](add_neg_cancel-neg_add_cancel.md)
- [`add_comm`](add_comm.md)
- [`mul_assoc`](mul_assoc.md)
- [`mul_inv_cancel`](mul_inv_cancel.md)
- [`mul_one`](mul_one.md)
- [`inv_eq_of_mul_eq_one_right`](inv_eq_of_mul_eq_one_right.md)
- [`Int.cast_add`](Int.cast_add.md)

Entries from earlier weeks that gain a new use this week: [`congrArg`](congrArg.md) (evaluating two equal permutations at the same point), [`calc`](calc.md) (deriving the inverse of a product from the group axioms, one axiom per step), and [`decide`](decide.md) (computing with specific permutations and in `ZMod n`).

## Week 14

Tactics:

- [`refine`](refine.md)
- [`simpa`](simpa.md)

Syntax:

- [`•` (scalar multiplication)](smul.md)

Definitions:

- [`Module`](Module.md)

Named lemmas used by the Module 11 examples:

- [`smul_add` and `add_smul`](smul_add-add_smul.md)
- [`add_left_cancel`](add_left_cancel.md)
- [`Prod.ext_iff`](Prod.ext_iff.md)

Entries from earlier weeks that gain a new use this week: [`AddCommGroup`](Group-AddGroup-AddCommGroup.md) (the vector addition of a vector space, next to `Module`), [`add_zero` and `zero_add`](add_zero-zero_add.md) (for the scalar $0 + 0$ and the vector $z + 0$ in the proof that $0v = 0$), [`have`](have.md) (naming the intermediate equalities of that proof), [`rw`](rw.md) (rewriting with `add_smul` in either direction), [`exact`](exact.md) (supplying the proof that closes each goal), [`∨`](or.md) (now also `Or.inl` and `Or.inr`, the term forms of `left` and `right`), [`∃`](exists.md) (the span as the set of all linear combinations), [`Prod.fst` and `Prod.snd`](Prod.fst-snd.md) (the coordinates that `Prod.ext_iff` compares), [`∃!`](exists-unique.md) (unique coordinates, written out in full), [`intro`](intro.md), [`obtain`](obtain.md) and [`constructor`](constructor.md) (taking apart and splitting statements about coefficients), [`simp`](simp.md) and [`norm_num`](norm_num.md) (with `Prod.ext_iff`, comparing coordinates of pairs), and [`ring`](ring.md) and [`linarith`](linarith.md) (checking and solving the coordinate equations).

## Week 15

Tactics:

- [`fun_prop`](fun_prop.md)

Definitions:

- [`Filter.Tendsto`](Filter.Tendsto.md)
- [`nhds` and `nhdsWithin`](nhds-nhdsWithin.md), written `𝓝` and `𝓝[≠]`
- [`Continuous` and `ContinuousAt` (with `Continuous.continuousAt`)](Continuous-ContinuousAt.md)
- [`HasDerivAt`](HasDerivAt.md)
- [`DifferentiableAt`](DifferentiableAt.md)
- [`deriv`](deriv.md)
- [`slope`](slope.md)

Named lemmas used by the Module 12 examples:

- [`Continuous.tendsto`](Continuous.tendsto.md)
- [`Filter.Tendsto.mono_left`](Filter.Tendsto.mono_left.md)
- [`nhdsWithin_le_nhds`](nhdsWithin_le_nhds.md)
- [`hasDerivAt_pow`](hasDerivAt_pow.md)
- [`HasDerivAt.differentiableAt` and `HasDerivAt.deriv`](HasDerivAt.differentiableAt-deriv.md)
- [`hasDerivAt_iff_tendsto_slope`](hasDerivAt_iff_tendsto_slope.md)
- [`deriv_fun_add`](deriv_fun_add.md)

Entries from earlier weeks that gain a new use this week: [`have`](have.md) (naming the power rule at a point, and stating the differentiability hypotheses of the sum rule), [`norm_num`](norm_num.md) (as `norm_num at h`, computing a limit's value `2 * 3 + 1` or a derivative `↑2 * 3 ^ (2 - 1)` to a number; and computing derivatives with the power rule), [`exact`](exact.md) (closing a goal with the computed fact), [`theorem`](theorem.md) (naming one derivative proof so that three examples can reuse it), [`↔`](iff.md) (using `.mp` to turn a derivative into a limit of difference quotients), [`rw`](rw.md) (rewriting with the sum rule), and [`simp`](simp.md) (computing a derivative with the power rule).

## What gets an entry

Commands, tactics, syntax, Mathlib definitions such as `Even`, and editor features that the course teaches get an entry. A named Mathlib lemma gets an entry when students need it to read, reuse, or understand a released example — including a lemma that only supports the main idea, such as `sq_nonneg` inside an `nlinarith` call or `mul_right_cancel₀` behind a cancellation step. A lemma no released example mentions by name does not get an entry yet.
