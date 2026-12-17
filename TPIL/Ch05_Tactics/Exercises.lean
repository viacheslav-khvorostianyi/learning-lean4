/-!
# Chapter 5 — Tactics: exercises

## Exercise 1
Redo as many exercises from Chapter 3 (`TPIL/Ch03_PropositionsAndProofs/Exercises.lean`)
and Chapter 4 (`TPIL/Ch04_QuantifiersAndEquality/Exercises.lean`) as you can, this time
with tactic proofs, using `rw` and `simp` where appropriate.
Copy the statements below and prove them with `by ...`.
-/

namespace Ch05.Ex1
variable (p q r : Prop)

-- Example to get started (copied from Chapter 3, Exercise 1):
example : p ∧ q ↔ q ∧ p := by
  sorry

-- Paste more Chapter 3 / Chapter 4 statements here.
end Ch05.Ex1

/-! ## Exercise 2
Use tactic combinators to obtain a one-line proof of the following. -/
namespace Ch05.Ex2

example (p q r : Prop) (hp : p) :
    (p ∨ q ∨ r) ∧ (q ∨ p ∨ r) ∧ (q ∨ r ∨ p) := by
  sorry
end Ch05.Ex2
